from pathlib import Path
import sys

def patch(source):
    marker = '    const-string p1, "Observer Setting : blue_light_filter_on_time/off_time"'
    if source.count(marker) != 1:
        raise ValueError("Unexpected manual time observer")
    before, body = source.split(marker)
    read = "    invoke-static {p1, %s, v11, v0}, Landroid/provider/Settings$System;->getIntForUser(Landroid/content/ContentResolver;Ljava/lang/String;II)I"
    block = body.split("    return-void", 1)[0]
    for anchor in ('const-string v7, "blue_light_filter_type"', 'const-string v6, "blue_light_filter_scheduled"',
                   'const/4 v9, 0x2', 'const/4 v10, 0x1'):
        if before.count(anchor) != 1:
            raise ValueError(anchor)
    if ("move-result p1" in block.split(read % "v6", 1)[0] or block.count(read % "v7") != 1 or read % "v6" not in block
            or block.index(read % "v7") > block.index(read % "v6")
            or 'invoke-static {p0, v10}, Ld/a;->d(Landroid/content/Context;I)V' not in block
            or '    :cond_1f\n    :goto_6\n    return-void' not in body):
        raise ValueError("Unexpected dispatch")
    check = "\n\n    move-result p1\n\n    if-eqz p1, :cond_1f\n\n    if-eq p1, v9, :cond_1f"
    return before + marker + body.replace(read % "v7", read % "v7" + check, 1)

if __name__ == "__main__":
    path = Path(sys.argv[1])
    path.write_text(patch(path.read_text()))
