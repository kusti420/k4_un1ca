"""Keep native AV1 available for Stagefright image decoding on the A52s."""
import hashlib
from pathlib import Path
import re
import sys


def fingerprint(text):
    # Pin every edited method, the layout of the native-indexed list and its consumer.
    parts = re.findall(
        r'^\.field .*s(?:All|Discovery)CodecInfos:.*$|'
        r'^\.method [^\n]* (?:<init>\(I\)V|initCodecList\(\)V|getInfoFor\(.*?\).*?)\n[\s\S]*?^\.end method$',
        text, re.M)
    return hashlib.sha256('\n\n'.join(parts).encode()).hexdigest()


before = '37a6c5c139f8765ad2ac45ddeb401a82f9b1d95a547375386052b5b8d3de2aa3'
after = 'b6ed81603d389dd3ff547f5205270efa11be666218c02e2a0d90270ab5e0a8a4'
path, = Path(sys.argv[1]).glob('smali*/android/media/MediaCodecList.smali')
src = path.read_text()
if fingerprint(src) == after:
    sys.exit(0)
if fingerprint(src) != before:
    sys.exit('Unexpected MediaCodecList methods or registers')


def edit(old, new):
    global src
    if src.count(old) != 1:
        sys.exit(f'Expected exactly one MediaCodecList anchor {old!r}')
    src = src.replace(old, new)


array = '[Landroid/media/MediaCodecInfo;'
owner = 'Landroid/media/MediaCodecList;->'
field = '.field private static greylist-max-o sAllCodecInfos:' + array
edit(field, field + '\n\n.field private static blacklist sDiscoveryCodecInfos:' + array)
read = 'sget-object p1, ' + owner
edit(read + 'sAllCodecInfos:', read + 'sDiscoveryCodecInfos:')
edit('initCodecList()V\n    .locals 8', 'initCodecList()V\n    .locals 9')
alloc = '    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V'
edit(alloc, alloc + """

    new-instance v8, Ljava/util/ArrayList;

    invoke-direct {v8}, Ljava/util/ArrayList;-><init>()V""")

# v3 must keep native ordering for getInfoFor(findCodecByName(name)).
# Skip both discovery lists for these components, including their aliases.
add = '    invoke-virtual {v3, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z'
edit(add, add + """

    invoke-virtual {v5}, Landroid/media/MediaCodecInfo;->getCanonicalName()Ljava/lang/String;

    move-result-object v6

    const-string/jumbo v7, "c2.android.av1-dav1d.decoder"

    invoke-virtual {v7, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-nez v7, :goto_1

    const-string/jumbo v7, "c2.android.av1.decoder"

    invoke-virtual {v7, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-nez v7, :goto_1

    invoke-virtual {v8, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z""")

# Publish once under sInitLock. No filtering work on subsequent list reads.
write = '    sput-object v1, ' + owner + 'sAllCodecInfos:' + array
edit(write, write + """

    invoke-virtual {v8}, Ljava/util/ArrayList;->size()I

    move-result v1

    new-array v1, v1, [Landroid/media/MediaCodecInfo;

    invoke-virtual {v8, v1}, Ljava/util/ArrayList;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [Landroid/media/MediaCodecInfo;

    sput-object v1, Landroid/media/MediaCodecList;->sDiscoveryCodecInfos:[Landroid/media/MediaCodecInfo;""")
if fingerprint(src) != after:
    sys.exit('Unexpected MediaCodecList result ' + fingerprint(src))
path.write_text(src)
