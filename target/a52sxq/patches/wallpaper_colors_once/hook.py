"""Puts K4WallpaperColors around the decode and the analysis of SemCallback.calcSemWallpaperColors. Runs again on the same tree."""
import glob, os, re, shutil, sys

root = sys.argv[1]
K4 = "Lcom/samsung/android/server/wallpaper/K4WallpaperColors;"
HELPER = "com/samsung/android/server/wallpaper/K4WallpaperColors.smali"
SERVICE = "Lcom/android/server/wallpaper/WallpaperManagerService;"
CALLBACK = "Lcom/android/server/wallpaper/WallpaperManagerService$SemCallback;"

hits = glob.glob(root + "/smali*/com/android/server/wallpaper/WallpaperManagerService$SemCallback.smali")
assert len(hits) == 1, "SemCallback: %s" % hits
text = open(hits[0]).read()
found = re.findall(r"^\.method public final calcSemWallpaperColors\(II\)Landroid/app/SemWallpaperColors;\n.*?^\.end method", text, re.M | re.S)
assert len(found) == 1, "calcSemWallpaperColors: %d" % len(found)
old = body = found[0]


def after(pattern, add, what):
    """add goes behind the only match of pattern"""
    global body
    m = list(re.finditer(pattern, body, re.M))
    assert len(m) == 1, "%s: %d matches" % (what, len(m))
    body = body[:m[0].end()] + add + body[m[0].end():]


if K4 not in body:
    # the registers the hooks read: this in v1, rotation in v4, the checked which in v3, the user in v8
    assert re.search(r"\A[^\n]*\n    \.locals 17\n", body), "locals"
    assert "    move-object/from16 v1, p0\n" in body and "    move/from16 v4, p2\n" in body, "arguments"
    assert re.search(r"getModeEnsuredWhich\(I\)I\n\n    move-result v3\n", body), "which"
    assert re.search(r"getCurrentUserId\(\)I\n\n    move-result v8\n", body), "user"
    after(r"\A[^\n]*\n    \.locals 17\n", "\n    invoke-static {}, %s->begin()V\n" % K4, "start")
    # v0 = the descriptor; v7 is written on both ways out of this try block before it is read
    m = list(re.finditer(r"^    invoke-static \{v0\}, Landroid/graphics/BitmapFactory;->decodeFileDescriptor\(Ljava/io/FileDescriptor;\)Landroid/graphics/Bitmap;\n\n"
                         r"    move-result-object v0\n    :try_end_\w+\n    \.catchall \{[^}]*\} :(\w+)\n\n    move-object v7, v0\n", body, re.M))
    assert len(m) == 1, "decode: %d" % len(m)
    assert re.search(r"^    :%s\n    move-exception v0\n\n    move-object v7, v0\n" % m[0].group(1), body, re.M), "decode handler"
    call = "    invoke-static {v0}, Landroid/graphics/BitmapFactory;->decodeFileDescriptor(Ljava/io/FileDescriptor;)Landroid/graphics/Bitmap;\n"
    body = body.replace(call, (
        "    iget-object v7, v1, %s->this$0:%s\n\n    iget-object v7, v7, %s->mContext:Landroid/content/Context;\n\n"
        "    invoke-static {v0, v7, v8, v3, v4}, %s->decode(Ljava/io/FileDescriptor;Landroid/content/Context;III)Landroid/graphics/Bitmap;\n"
    ) % (CALLBACK, SERVICE, SERVICE, K4))
    # all ways with or without a picture meet here; v0 is written before it is read on every way from here
    m = list(re.finditer(r"^    :goto_\w+\n(?=    if-nez v13, :cond_\w+\n\n    const/4 v0, 0x7\n\n    if-ne v14, v0, )", body, re.M))
    assert len(m) == 1, "meeting point: %d" % len(m)
    body = body[:m[0].end()] + (
        "    invoke-static {}, %s->hit()Landroid/app/SemWallpaperColors;\n\n    move-result-object v0\n\n"
        "    if-eqz v0, :k4_analyse\n\n    return-object v0\n\n    :k4_analyse\n") % K4 + body[m[0].end():]
    after(r"^    invoke-static/range \{v0 \.\. v5\}, Landroid/app/SemWallpaperColors;->fromBitmap\([^)]*\)Landroid/app/SemWallpaperColors;\n\n    move-result-object v0\n",
          "\n    invoke-static {v0}, %s->keep(Landroid/app/SemWallpaperColors;)V\n" % K4, "analysis")
for name, n in (("begin()", 1), ("decode(", 1), ("hit()", 1), ("keep(", 1)):
    assert body.count(K4 + "->" + name) == n, "%s: %d" % (name, body.count(K4 + "->" + name))
assert text.count(old) == 1
open(hits[0], "w").write(text.replace(old, body))

for stale in glob.glob(root + "/smali*/" + HELPER):
    os.remove(stale)
last = max(glob.glob(root + "/smali_classes*"), key=lambda d: int(d.rsplit("smali_classes", 1)[1]), default=root + "/smali")
dst = os.path.join(last, HELPER)
os.makedirs(os.path.dirname(dst), exist_ok=True)
shutil.copyfile(os.path.join(os.path.dirname(os.path.abspath(__file__)), "smali", HELPER), dst)
