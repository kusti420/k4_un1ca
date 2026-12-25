#!/usr/bin/env python3
"""The setup wizard's "Samsung services" page does not offer Auto Blocker.

Usage: hide_auto_blocker.py DECODED_SETUP_WIZARD

The page lists every app that answers ACTION_ALTERNATIVE_PERMISSION_VIEW. Auto Blocker used to take itself off that list
because it was not supported; now that it is, its row (rampart_suw_main_on) would let somebody switch it on without
having seen what it blocks. Without the row the setting stays absent, which Auto Blocker reads as off.
"""
import glob
import re
import sys

LITERAL = '"addToAlternativePermissionList : ["'
SITE = re.compile(r'(    iget-object (v\d+), \2, Landroid/content/pm/ResolveInfo;->activityInfo:Landroid/content/pm/ActivityInfo;\n\n'
                  r'    if-eqz \2, (:cond_\w+)\n)(\n(?:    \.line \d+\n)?    const-string (v\d+), "[^"\n]*"\n\n'
                  r'(?:    \.line \d+\n)?    const-string (v\d+), ' + re.escape(LITERAL) + r'\n)')


def patch(text):
    if "com.samsung.android.rampart" in text or len(SITE.findall(text)) != 1:
        sys.exit("hide_auto_blocker: the list of the Samsung services page has changed")
    return SITE.sub(lambda m: m[1] + """
    iget-object %s, %s, Landroid/content/pm/ActivityInfo;->packageName:Ljava/lang/String;

    const-string %s, "com.samsung.android.rampart"

    invoke-virtual {%s, %s}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result %s

    if-nez %s, %s
""" % (m[5], m[2], m[6], m[6], m[5], m[5], m[5], m[3]) + m[4], text)


if __name__ == "__main__":
    files = [f for f in glob.glob(sys.argv[1] + "/smali*/**/*.smali", recursive=True) if LITERAL in open(f).read()]
    if len(files) != 1:
        sys.exit("hide_auto_blocker: %d classes build the list" % len(files))
    new = patch(open(files[0]).read())
    open(files[0], "w").write(new)
