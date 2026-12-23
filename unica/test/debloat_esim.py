#!/usr/bin/env python3
"""A target without an embedded SIM ships no eSIM manager, Samsung's or Google's; a target with one keeps them.

Google's LPA (EuiccGoogle, from the S26 Ultra source) is started by its own boot and SIM broadcasts even though the
framework never binds it without android.hardware.telephony.euicc.
"""
import os
import subprocess
import tempfile

ROOT = os.path.dirname(os.path.dirname(os.path.dirname(os.path.abspath(__file__))))
EUICC = {
    "system/priv-app/EuiccGoogle",
    "system/etc/permissions/privapp-permissions-google-euicc.xml",
    "system/etc/default-permissions/default-permissions-com.google.android.euicc.xml",
    "system/etc/autoinstalls/autoinstalls-com.google.android.euicc.xml",
    "system/priv-app/EuiccService",
    "system/priv-app/EsimClient",
    "product/app/GoogleLpaOverlay",
}


def debloat(esim):
    with tempfile.TemporaryDirectory() as work:
        os.makedirs(os.path.join(work, "system/system/etc"))
        script = ('GET_PROP() { echo test; }; source "$1" >/dev/null; '
                  'printf "%s\\n" $SYSTEM_DEBLOAT; printf "product/%s\\n" $PRODUCT_DEBLOAT')
        env = dict(os.environ, WORK_DIR=work, TARGET_COMMON_SUPPORT_EMBEDDED_SIM=esim,
                   TARGET_LCD_CONFIG_HFR_MODE="3")
        out = subprocess.run(["bash", "-c", script, "bash", os.path.join(ROOT, "unica/debloat.sh")],
                             env=env, check=True, capture_output=True, text=True).stdout
    return set(out.split())


without, with_esim = debloat("false"), debloat("true")
assert EUICC <= without, "no embedded SIM, but kept: %s" % sorted(EUICC - without)
assert not EUICC & with_esim, "embedded SIM target loses: %s" % sorted(EUICC & with_esim)
print("ok")
