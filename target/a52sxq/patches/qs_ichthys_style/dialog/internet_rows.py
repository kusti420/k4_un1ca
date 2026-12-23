#!/usr/bin/env python3
"""The Internet dialog's Wi-Fi rows grow with their text (decoded SystemUI res/ as argument).

Stock gives the Wi-Fi switch row, the connected network and each listed network a fixed 72dp, though the name's style
has no line limit and the summary's allows two lines: at large text the lines below were cut off. 72dp becomes the
minimum, as the same dialog's mobile data row already has it. Every element must be found exactly once.
"""
import re
import sys

HEIGHT = "@dimen/internet_dialog_wifi_network_height"
PAD = "8.0dp"   # only shows once the text is taller than the minimum: keeps it off the rounded background's edge


def tags(xml, ident):
    return list(re.finditer(r'<LinearLayout\b[^<>]*\bandroid:id="@id/%s"[^<>]*>' % ident, xml))


def grow(tag, olds, pad):
    """tag with a wrap_content height and the row's minimum; unchanged if it already is that."""
    height = re.findall(r'\bandroid:layout_height="([^"]*)"', tag)
    assert len(height) == 1, "layout_height %d times in %s" % (len(height), tag)
    want = 'android:layout_height="wrap_content" android:minHeight="%s"' % HEIGHT
    if pad:
        want += ' android:paddingTop="%s" android:paddingBottom="%s"' % (PAD, PAD)
    if want in tag:
        return tag
    assert height[0] in olds, "unexpected height %r in %s" % (height[0], tag)
    for name in ("minHeight", "paddingTop", "paddingBottom"):
        assert "android:%s=" % name not in tag, "%s already set in %s" % (name, tag)
    return tag.replace('android:layout_height="%s"' % height[0], want)


def row(xml, ident, column_olds):
    """The row with this id and the text column in it (its first vertical LinearLayout)."""
    found = tags(xml, ident)
    assert len(found) == 1, "%s: found %d times" % (ident, len(found))
    m = found[0]
    column = re.compile(r'<LinearLayout\b[^<>]*\bandroid:orientation="vertical"[^<>]*>').search(xml, m.end())
    assert column, "%s: no text column" % ident
    between = xml[m.end():column.start()]
    assert "<LinearLayout" not in between and "</LinearLayout>" not in between, "%s: text column is not its child" % ident
    return (xml[:m.start()] + grow(m.group(0), (HEIGHT,), False) + between
            + grow(column.group(0), column_olds, True) + xml[column.end():])


FILES = {
    "layout/internet_list_item.xml": [("wifi_list", (HEIGHT,))],
    "layout/internet_connectivity_dialog.xml": [("turn_on_wifi_layout", ("match_parent",)),
                                                 ("wifi_connected_layout", (HEIGHT,))],
}


def main(res):
    out = {}
    for name, rows in FILES.items():
        with open(res + "/" + name, encoding="utf-8") as f:
            xml = f.read()
        for ident, olds in rows:
            xml = row(xml, ident, olds)
        out[res + "/" + name] = xml
    for path, xml in out.items():      # all matched: only now write
        with open(path, "w", encoding="utf-8") as f:
            f.write(xml)
    print("  - Internet dialog: the Wi-Fi rows grow with their text")


if __name__ == "__main__":
    main(sys.argv[1])
