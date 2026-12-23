"""A row of segments must not cut off a label that takes two lines ("Wi-Fi, then mobile")."""
from pathlib import Path

page = (Path(__file__).resolve().parents[2] / "app/src/org/ichthys/abyss/Page.java").read_text()
start = page.index("LinearLayout choice(int title, int summary, Choice c)")
choice = page[start:page.index("LinearLayout toggle(", start)]
# A horizontal LinearLayout aligns text baselines unless told not to: the two-line segment then moves down
# while the row keeps the height it measured, and the bottom of the pill and its text are clipped.
assert "seg.setBaselineAligned(false);" in choice, "segments are aligned by baseline: a two-line one is cut off"
assert "ViewGroup.LayoutParams.MATCH_PARENT, 1f)" in choice, "segments of one row do not share its height"
# A label that needs a third line, or whose word is wider than its share, has no room side by side.
assert "new Segments(a, mTextMedium)" in choice and "setMaxLines" not in choice, "a long label is cut off side by side"
segments = page[page.index("class Segments extends LinearLayout"):page.index("/** Segment: outlined pill")]
assert "setOrientation(stack ? VERTICAL : HORIZONTAL);" in segments, "segments never stack"
# The margin set while measuring reaches leftMargin only when the params are resolved again: without that the
# row's gap stays as an indent on the second segment once they stack (and in Arabic it is on the other side).
margin = segments.index("l.setMarginStart(")
assert "l.resolveLayoutDirection(getLayoutDirection());" in segments[margin:segments.index("super.onMeasure", margin)], \
    "stacked segments keep the row's gap as an indent"
print("OK   two-line segments stay inside their row, longer labels stack")
