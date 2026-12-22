# App info asks "which apps request ACCESS_COMPUTER_CONTROL" 6-7 times per launch,
# on the main thread. Samsung does one getPackageInfo per installed app each time
# (431 on .212). One getInstalledPackages(GET_PERMISSIONS) instead (.219-.223) takes
# 1 s per scan: 6.9 s to open App info on the lab phone, 2.2 s with this cache.
# A manifest cannot change without a new APK path, so remember the answer per
# ApplicationInfo.sourceDir for the life of the process. Consents stay live.
DECODE_APK "system" "system/priv-app/SecSettings/SecSettings.apk"
python3 - "$APKTOOL_DIR/system/priv-app/SecSettings/SecSettings.apk" <<'PYEOF' || ABORT "Unexpected Settings screen control lookup"
from pathlib import Path
import re, sys

owner = 'com/samsung/android/settings/applications/appinfo/ScreenPermissionAppUtils'
path, = Path(sys.argv[1]).glob('smali*/' + owner + '.smali')
src = path.read_text()
method, = re.finditer(r'^\.method public static getAgentsWithConsentForTarget\(Landroid/content/Context;Landroid/content/pm/ApplicationInfo;\)Ljava/util/Map;\n.*?^\.end method$', src, re.M | re.S)
body = method.group()
call = '    invoke-static {v0, v4}, L' + owner + ';->%s(Landroid/content/Context;Landroid/content/pm/ApplicationInfo;)Z'
old, new = call % 'hasRequestedPermission', call % 'k4RequestsScreenControl'
lookup = '    invoke-virtual {v3, v1}, Landroid/content/pm/PackageManager;->getInstalledApplications(I)Ljava/util/List;'
field = '.field public static final k4ScreenControlByApk:Ljava/util/concurrent/ConcurrentHashMap;'
# Failed lookups (app removed or hidden meanwhile) are never remembered.
helper = """.method static constructor <clinit>()V
    .locals 1

    new-instance v0, Ljava/util/concurrent/ConcurrentHashMap;

    invoke-direct {v0}, Ljava/util/concurrent/ConcurrentHashMap;-><init>()V

    sput-object v0, L@;->k4ScreenControlByApk:Ljava/util/concurrent/ConcurrentHashMap;

    return-void
.end method

.method public static k4RequestsScreenControl(Landroid/content/Context;Landroid/content/pm/ApplicationInfo;)Z
    .locals 5

    iget-object v0, p1, Landroid/content/pm/ApplicationInfo;->sourceDir:Ljava/lang/String;

    if-nez v0, :known_path

    invoke-static {p0, p1}, L@;->hasRequestedPermission(Landroid/content/Context;Landroid/content/pm/ApplicationInfo;)Z

    move-result v0

    return v0

    :known_path
    sget-object v1, L@;->k4ScreenControlByApk:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {v1, v0}, Ljava/util/concurrent/ConcurrentHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    if-eqz v2, :query

    check-cast v2, Ljava/lang/Boolean;

    invoke-virtual {v2}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    return v0

    :query
    :try_start_0
    invoke-virtual {p0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v2

    iget-object v3, p1, Landroid/content/pm/ApplicationInfo;->packageName:Ljava/lang/String;

    const/16 v4, 0x1000

    invoke-virtual {v2, v3, v4}, Landroid/content/pm/PackageManager;->getPackageInfo(Ljava/lang/String;I)Landroid/content/pm/PackageInfo;

    move-result-object v2
    :try_end_0
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start_0 .. :try_end_0} :gone

    iget-object v2, v2, Landroid/content/pm/PackageInfo;->requestedPermissions:[Ljava/lang/String;

    const/4 v3, 0x0

    if-eqz v2, :store

    invoke-static {v2}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v2

    const-string v4, "android.permission.ACCESS_COMPUTER_CONTROL"

    invoke-interface {v2, v4}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v3

    :store
    invoke-static {v3}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v2

    invoke-virtual {v1, v0, v2}, Ljava/util/concurrent/ConcurrentHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return v3

    :gone
    move-exception v0

    const/4 v0, 0x0

    return v0
.end method

""".replace('@', owner)
if (body.count(lookup) != 1 or '->createContextAsUser(' not in body or '->getUserConsents(' not in body
        or not re.search(r'^\.method public static hasRequestedPermission\(Landroid/content/Context;Landroid/content/pm/ApplicationInfo;\)Z$', src, re.M)):
    raise SystemExit('Unexpected per-user scan')
if body.count(new) == 1 and old not in body and src.count(field) == src.count(helper) == 1:
    print('  - App info permission answers already remembered')
elif body.count(old) == 1 and new not in body and 'k4' not in src and '<clinit>' not in src and src.count('# direct methods\n') == 1:
    updated = src[:method.start()] + body.replace(old, new) + src[method.end():]
    path.write_text(updated.replace('# direct methods\n', '# static fields\n' + field + '\n\n\n# direct methods\n' + helper))
    print('  - Remembering App info permission answers per APK')
else:
    raise SystemExit('Unexpected App info package lookup')

# updateState reads the same map for the summary and enabled flag. Keep the
# first isEmpty result only for this invocation. isAvailable still runs first.
controller = owner.replace('AppUtils', 'TargetAppPreferenceController')
file, = Path(sys.argv[1]).glob('smali*/' + controller + '.smali')
text = file.read_text()
update, = re.finditer(r'^\.method public updateState\(Landroidx/preference/Preference;\)V\n.*?^\.end method$', text, re.M | re.S)
block = update.group()
query = 'L' + owner + ';->getAgentsWithConsentForTarget(Landroid/content/Context;Landroid/content/pm/ApplicationInfo;)Ljava/util/Map;'
summary = '    invoke-virtual {p1, v0}, Landroidx/preference/Preference;->setSummary(Ljava/lang/CharSequence;)V'
enabled = '    invoke-virtual {p1, p0}, Landroidx/preference/Preference;->setEnabled(Z)V'
head = '    invoke-static {v2, v0}, ' + query + """

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Map;->isEmpty()Z

    move-result v3"""
second = """    iget-object v0, p0, Lcom/android/settingslib/core/AbstractPreferenceController;->mContext:Landroid/content/Context;

    iget-object p0, p0, Lcom/android/settings/applications/appinfo/AppInfoPreferenceControllerBase;->mAppEntry:Lcom/android/settingslib/applications/ApplicationsState$AppEntry;

    iget-object p0, p0, Lcom/android/settingslib/applications/ApplicationsState$AppEntry;->info:Landroid/content/pm/ApplicationInfo;

    invoke-static {v0, p0}, """ + query + """

    move-result-object p0

    invoke-interface {p0}, Ljava/util/Map;->isEmpty()Z

    move-result p0

    xor-int/2addr p0, v1"""
save = '    xor-int p0, v3, v1'
if any(block.count(key) != 1 for key in (head, summary, enabled, 'const/4 v1, 0x1', '->isAvailable()Z')):
    raise SystemExit('Unexpected screen control update')
middle = block.split(head)[1].split(summary)[0]
if block.count(query) == 1 and middle.startswith('\n\n'+save+'\n') and summary+'\n\n'+enabled in block:
    print('  - App info summary already shares one lookup')
elif (block.count(query) == 2 and middle.startswith('\n\n    if-nez v3, ')
      and 'p0' not in middle and 'v1' not in middle
      and summary+'\n\n'+second+'\n\n'+enabled in block):
    block = block.replace(head, head+'\n\n'+save).replace(second+'\n\n', '')
    file.write_text(text[:update.start()] + block + text[update.end():])
    print('  - Reusing App info summary lookup for enabled state')
else:
    raise SystemExit('Unexpected screen control summary path')
PYEOF
