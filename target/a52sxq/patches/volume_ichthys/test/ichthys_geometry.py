"""Host Ichthys bounds replay. Run from any directory, optional module path."""
from pathlib import Path
import re
import sys

module = Path(sys.argv[1]) if len(sys.argv) > 1 else Path(__file__).resolve().parents[1]
src = module / 'src/com/android/systemui/volume/oneui'
layout = (src / 'VolumeDialogLayout.java').read_text()
binder = (src / 'VolumeDialogSlidersViewBinder.java').read_text()
slider = (src / 'OneUiVolumeSlider.java').read_text()


def value(name):
    result, = re.findall(r'float ' + name + r' = (-?[0-9.]+)f;', layout + binder + slider)
    return float(result)


def require(source, *markers):
    for marker in markers:
        if marker not in source:
            raise SystemExit('unmodeled geometry: ' + marker)


require(layout, 'mainTop = biased(top, bottom, mainH, mainVerticalBias)',
        'mainH = Math.min(mainMatchConstraintMaxHeight, available)',
        'mainRight = width - getPaddingRight() - mainMarginEnd',
        'mainW = mainSliderContainer.getLayoutParams().width')
require(binder, 'mainMatchConstraintMaxHeight = (int) (OneUiVolumeSlider.Specs.TRACK_HEIGHT * density)',
        'getLayoutParams().width = (int) (OneUiVolumeSlider.Specs.TRACK_WIDTH * density)',
        'edgeMargin = (int) (ONEUI_EDGE_MARGIN_DP * density)', 'mainVerticalBias = ONEUI_VERTICAL_BIAS')
refresh = 'protected void onConfigurationChanged(' in layout
if refresh:
    require(layout.split('protected void onConfigurationChanged(')[1].split('\n    }')[0],
            'refreshDimensions(getContext());', 'VolumeDialogSlidersViewBinder.resize(this);',
            'row.setPadding(', 'requestLayout();')
    require(binder, 'resize(view);', 'static void resize(VolumeDialogLayout view)',
            'applyOneUiPill(view.mainSliderContainer,')
    require(layout, 'backgroundWidth = dimen(context, VOLUME_DIALOG_WIDTH_DP)',
            'floatingVerticalMarginNegative = dimen(context, VOLUME_DIALOG_FLOATING_SLIDERS_VERTICAL_PADDING_NEGATIVE_DP)')


def bounds(width, dpi):
    density = dpi / 160
    w = int(value('TRACK_WIDTH') * density)
    h = int(value('TRACK_HEIGHT') * density)
    right = width - int(value('ONEUI_EDGE_MARGIN_DP') * density)
    top = int(.5 + (width * 20 / 9 - h) * value('ONEUI_VERTICAL_BIAS'))
    bg = round(value('VOLUME_DIALOG_WIDTH_DP') * density)
    row = top + round(value('VOLUME_DIALOG_FLOATING_SLIDERS_VERTICAL_PADDING_NEGATIVE_DP') * density)
    pad = round(value('VOLUME_DIALOG_FLOATING_SLIDERS_VERTICAL_PADDING_DP') * density)
    return right - w, top, right, top + h, bg, row, row + pad


cases = [(width, round(dpi * width / 1080)) for dpi in (400, 450, 480) for width in (540, 720, 1080)]
failures = []
for old_width, old_dpi in cases:
    for width, dpi in cases:
        live = bounds(width, dpi if refresh else old_dpi)
        fresh = bounds(width, dpi)
        if live != fresh:
            failures.append((old_width, old_dpi, width, dpi, live, fresh))
        if old_dpi * width == dpi * old_width:
            reference = bounds(old_width, old_dpi)
            if any(abs(x * old_width - y * width) > 2 * max(width, old_width)
                   for x, y in zip(fresh, reference)):
                raise SystemExit('physical bounds differ beyond integer rounding')
if failures:
    raise SystemExit(f'Ichthys stale live/restart bounds {len(failures)}/81, first {failures[0]}')
print('Ichthys model 81/81 live/restart bounds matched, 540/720/1080')
for w in (1080,720,540):
    print('geometry Ichthys', w, *bounds(w, w*450//1080))
