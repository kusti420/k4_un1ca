# Makes apktool store the dex files of an APK instead of deflating them: dex_stored.py <apktool.yml>
# The Store build deflates its dex; ART cannot map that, so every odex would carry a full copy (27 MB) in its vdex.
import sys
path = sys.argv[1]
lines = open(path).read().split("\n")
if lines.count("doNotCompress:") != 1:
    sys.exit("dex_stored: %d doNotCompress lists in %s" % (lines.count("doNotCompress:"), path))
i = lines.index("doNotCompress:") + 1
end = i
while end < len(lines) and lines[end].startswith("- "):
    end += 1
if "- dex" not in lines[i:end]:
    lines.insert(i, "- dex")
    open(path, "w").write("\n".join(lines))
