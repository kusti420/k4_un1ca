"""PermissionDataController.write(int, int, String, int): return at once. Fails when the class no longer looks as read."""
import re
import sys

path = sys.argv[1]
s = open(path).read()
C = 'Lcom/samsung/android/kmxservice/ai/privacy/PermissionDataController;'
found = re.findall(r'^\.method public (?:blacklist )?write\(IILjava/lang/String;I\)V\n.*?^\.end method', s, re.S | re.M)
if len(found) != 1:
    sys.exit('PermissionDataController.write(int, int, String, int) not found once')
old = found[0]
head = old.split('\n', 1)[0]
new = head + '\n    .locals 0\n\n    return-void\n.end method'
if old != new:
    if f'{C}->flushAsync()V' not in old or 'content://com.samsung.android.kmxservice.ai.privacy/' not in s:
        sys.exit('PermissionDataController.write no longer hands its records to KmxService: read it again')
    s = s.replace(old, new)
    open(path, 'w').write(s)
