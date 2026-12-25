"""nfc_conf.py STOCK_CONF ROM_CONF NFC_CAPEX VENDOR_CONF: rewrite ROM_CONF (the S26's) for the A52s' S.LSI chip.

One UI 9 reads /etc/libnfc-nci.conf in libnfc_nci_jni.so (NFC apex) and libnfc_vendor_extn.so. The chip's own HAL
(nfc_nci_sec.so) reads only /vendor/etc/libnfc-sec-vendor.conf and hands routes, presence check and ISO-DEP size over.
"default" below is what libnfc_nci_jni.so of the apex uses when the key is absent, read from its code.
"""
import io, re, sys, zipfile

# stock key -> read by One UI 9's library? Unread ones stay so that the file remains the stock one; they do nothing.
STOCK = dict(NFC_DEBUG_ENABLED=1, NFA_STORAGE=1, PRESERVE_STORAGE=1, SCREEN_OFF_POWER_STATE=0, NFA_DM_DISC_DURATION_POLL=1,
             POLLING_TECH_MASK=1, P2P_LISTEN_TECH_MASK=0, AID_MATCHING_MODE=1, PARTIAL_AID=0, UICC_LISTEN_TECH_MASK=0,
             NFA_HCI_USE_FORCE_SETTING=0, NFA_HCI_ESE_CHIP_TYPE=0, NFA_HCI_DEFAULT_STATIC_PIPE_TYPE=0, ESE_POWER_STABLE_TIME=0,
             NFA_PROPRIETARY_CFG_CLT=0, ACTIVE_SE=0, NFA_AID_BLOCK_ROUTE=1, NCI_RESET_TYPE=1, LEGACY_MIFARE_READER=0)
# S26 keys the stock file lacks and the ROM keeps: key -> (value, reason)
KEEP = dict(
    OFFHOST_AID_ROUTE_PWR_STATE=("0x3B", "default 1 = screen on and unlocked only: the library ANDs it into every SIM route"),
    PRESENCE_CHECK_RETRY_COUNT=("0", "default 3; One UI 6 did not retry, so a removed tag is noticed as fast as on stock"),
    NFA_EE_ROUTE_DEBOUNCE_TIMER=("0x00", "default 1 delays routing table updates; One UI 6 had no such delay"))
# S26 keys dropped: key -> reason
DROP = dict(
    NFA_MAX_EE_SUPPORTED="default 7 is not less than the S26's 6",
    NXP_WM_MAX_WTX_COUNT="NXP only, no reader in this ROM", NXP_NCI_CREDIT_NTF_TIMEOUT="NXP only, no reader in this ROM",
    DEFAULT_SYS_CODE="stock leaves it out",
    T4T_NDEF_NFCEE_AID="tag emulation inside the S26's chip", DEFAULT_NDEF_NFCEE_ROUTE="same, and equal to the default 0x10",
    OPTIMIZE_ROUTING_TABLE_UPDATE="default off", NFCEE_EVENT_RF_DISCOVERY_OPTION="default off",
    KOVIO_PRESENCE_CHECK_TYPE="default 0", ISO15693_SKIP_GET_SYS_INFO_CMD="0 is the default",
    MUTE_TECH_ROUTE_OPTION="default off", HOST_LISTEN_TECH_MASK="default 5 (A and F), as on stock",
    ALWAYS_ON_SET_EE_POWER_AND_LINK_CONF="default 0, as on stock", DISABLE_ALWAYS_ON_SET_EE_POWER_AND_LINK_CONF="default 0",
    EUICC_MEP_MODE="default 0; the A52s has no eSIM chip")
ADDED = "\n\n# K4: keys One UI 9 reads and this file did not have (see patches/nfc_slsi_config/nfc_conf.py)\n"


def keys(text, name):
    found = {}
    for line in text.split("\n"):
        line = line.strip()
        if not line or line.startswith("#"):
            continue
        m = re.fullmatch(r'([A-Z][A-Z0-9_]*)\s*=\s*("[^"]*"|\{[0-9A-Fa-f]{1,2}([:,]\s*[0-9A-Fa-f]{1,2})*\}|0[xX][0-9A-Fa-f]+|[0-9]+)', line)
        assert m, f"{name}: line the NFC library cannot read: {line!r}"
        assert m[1] not in found, f"{name}: {m[1]} twice"
        found[m[1]] = m[2]
    return found


def named(library, key):
    # a C string of its own: the apex also holds a template conf file with "KEY=value" lines, which nothing opens
    return b"\0" + key.encode() + b"\0" in library


def merge(stock_text, rom_text, library, vendor_text):
    out = stock_text.rstrip("\n") + ADDED + "".join(f"# {why}\n{k}={v}\n" for k, (v, why) in KEEP.items())
    stock, rom = keys(stock_text, "stock"), keys(rom_text, "S26")
    assert set(stock) == set(STOCK), f"stock file changed, review: {sorted(set(stock) ^ set(STOCK))}"
    extra = set(rom) - set(stock)
    assert rom_text == out or extra == set(KEEP) | set(DROP), f"S26 file changed, review: {sorted(extra ^ (set(KEEP) | set(DROP)))}"
    for key, (value, _) in KEEP.items():
        assert rom[key] == value, f"S26 value of {key} is {rom[key]}, reviewed was {value}"
        assert named(library, key), f"the NFC library no longer reads {key}"
    for key, read in STOCK.items():
        assert named(library, key) == bool(read), f"{key}: read by the NFC library has changed, review"
    # the HAL hands these over as well; the library takes a key only once
    twice = set(keys(out, "result")) & set(re.findall(r"(?m)^([A-Z][A-Z0-9_]*)\s*=", vendor_text))
    assert not twice, f"also in the vendor file: {sorted(twice)}"
    return out


def library_of(capex):
    apex = zipfile.ZipFile(io.BytesIO(zipfile.ZipFile(capex).read("original_apex")))
    image = apex.read("apex_payload.img")
    assert b"libnfc-nci.conf" in image, "no reader of libnfc-nci.conf in the NFC apex"
    return image


if __name__ == "__main__":
    stock, rom, capex, vendor = sys.argv[1:]
    read = lambda p: open(p, encoding="utf-8").read()
    try:
        text = merge(read(stock), read(rom), library_of(capex), read(vendor))
    except (AssertionError, OSError, KeyError, zipfile.BadZipFile) as e:
        sys.exit(f"nfc_conf: {e}")
    open(rom, "w", encoding="utf-8").write(text)
    print(f"nfc_conf: A52s file with {len(KEEP)} added keys, {len(DROP)} S26 keys dropped")
