package com.android.systemui.volume.oneui;

import android.content.Context;
import android.graphics.drawable.GradientDrawable;
import android.util.TypedValue;
import android.view.Gravity;
import android.view.View;
import android.view.ViewGroup;
import android.widget.FrameLayout;
import android.widget.LinearLayout;

/**
 * IchthysOS res/layout/volume_dialog.xml (+ volume_dialog_slider.xml, volume_dialog_slider_floating.xml) as the views
 * its One UI style uses, built in code with the same sizes (SystemUI's res/values/dimens.xml of IchthysOS).
 *
 * The root is a ConstraintLayout in IchthysOS; this ViewGroup lays out exactly the constraints of the One UI style
 * (top and bottom sections GONE there, see VolumeDialogSlidersViewBinder):
 * - main slider container: right_toRightOf parent (+ marginEnd), top/bottom to the parent (padding = insets),
 *   height = match constraint capped by matchConstraintMaxHeight, vertical bias (ConstraintLayout:
 *   (int) (0.5 + begin + (end - begin - size) * bias));
 * - background (60 dp, INVISIBLE): start/end to the main container (centred on it, bias 0.5), top/bottom to it;
 * - floating sliders container: right_toLeftOf background, top/bottom to the main container with
 *   volume_dialog_floating_sliders_vertical_padding_negative margins, height = match constraint, width wrap;
 * - wrap_content width with minWidth volume_dialog_window_width: as wide as the widgets need, at least 176 dp.
 * Resource dimensions convert as Resources.getDimensionPixelSize does; values the Kotlin code sets convert as its
 * `(dp * density).toInt()`.
 */
final class VolumeDialogLayout extends ViewGroup {
    // IchthysOS res/values/dimens.xml
    static final float VOLUME_DIALOG_WINDOW_WIDTH_DP = 176f;
    static final float VOLUME_DIALOG_WIDTH_DP = 60f;
    static final float VOLUME_DIALOG_FLOATING_SLIDERS_SPACING_DP = 8f;
    static final float VOLUME_DIALOG_FLOATING_SLIDERS_VERTICAL_PADDING_NEGATIVE_DP = -6f;
    static final float VOLUME_DIALOG_FLOATING_SLIDERS_HORIZONTAL_PADDING_DP = 4f;
    static final float VOLUME_DIALOG_FLOATING_SLIDERS_VERTICAL_PADDING_DP = 10f;
    static final float VOLUME_DIALOG_SLIDER_WIDTH_DP = 52f;
    static final float VOLUME_DIALOG_SLIDER_HEIGHT_DP = 254f;
    static final float VOLUME_DIALOG_WINDOW_MARGIN_DP = 12f;
    static final float VOLUME_DIALOG_SLIDER_MAX_DEVIATION_DP = 56f;

    final View background;
    final FrameLayout mainSliderContainer;
    final OneUiVolumeSlider mainSlider;
    final LinearLayout floatingSlidersContainer;

    // ConstraintLayout.LayoutParams of the main slider container that VolumeDialogSlidersViewBinder sets
    int mainMatchConstraintMaxHeight;
    float mainVerticalBias = 0.5f;
    int mainMarginEnd;
    int mainMarginStart;

    private int minWidth;
    private int backgroundWidth;
    private int floatingVerticalMarginNegative;

    VolumeDialogLayout(Context context) {
        super(context);
        setClipChildren(false);
        setAlpha(0f);
        refreshDimensions(context);
        mainMatchConstraintMaxHeight = dimen(context, VOLUME_DIALOG_SLIDER_HEIGHT_DP);
        mainMarginEnd = dimen(context, VOLUME_DIALOG_WINDOW_MARGIN_DP);

        background = new View(context);
        addView(background, new LayoutParams(backgroundWidth, 0));

        mainSliderContainer = new FrameLayout(context);
        mainSlider = new OneUiVolumeSlider(context);
        mainSliderContainer.addView(mainSlider, new FrameLayout.LayoutParams(
                LayoutParams.MATCH_PARENT, LayoutParams.MATCH_PARENT, Gravity.CENTER));
        addView(mainSliderContainer, new LayoutParams(dimen(context, VOLUME_DIALOG_SLIDER_WIDTH_DP), 0));

        floatingSlidersContainer = new LinearLayout(context);
        floatingSlidersContainer.setOrientation(LinearLayout.HORIZONTAL);
        floatingSlidersContainer.setClipChildren(false);
        floatingSlidersContainer.setClipToOutline(false);
        floatingSlidersContainer.setClipToPadding(false);
        setRowDivider(dimen(context, VOLUME_DIALOG_FLOATING_SLIDERS_SPACING_DP));
        floatingSlidersContainer.setGravity(Gravity.BOTTOM);
        floatingSlidersContainer.setShowDividers(LinearLayout.SHOW_DIVIDER_MIDDLE
                | LinearLayout.SHOW_DIVIDER_BEGINNING | LinearLayout.SHOW_DIVIDER_END);
        addView(floatingSlidersContainer, new LayoutParams(LayoutParams.WRAP_CONTENT, 0));
    }

    private void refreshDimensions(Context context) {
        minWidth = dimen(context, VOLUME_DIALOG_WINDOW_WIDTH_DP);
        backgroundWidth = dimen(context, VOLUME_DIALOG_WIDTH_DP);
        floatingVerticalMarginNegative = dimen(context, VOLUME_DIALOG_FLOATING_SLIDERS_VERTICAL_PADDING_NEGATIVE_DP);
    }

    @Override
    protected void onConfigurationChanged(android.content.res.Configuration config) {
        super.onConfigurationChanged(config);
        // Keep the bound streams, expanded state and gesture owners. Only their pixel
        // geometry changes. measureInternal recomputes row widths and horizontal gaps.
        OneUiVolume.safe(() -> {
            refreshDimensions(getContext());
            background.getLayoutParams().width = backgroundWidth;
            int pad = dimen(getContext(), VOLUME_DIALOG_FLOATING_SLIDERS_VERTICAL_PADDING_DP);
            for (int i = 0; i < floatingSlidersContainer.getChildCount(); i++) {
                View row = floatingSlidersContainer.getChildAt(i);
                row.setPadding(row.getPaddingLeft(), pad, row.getPaddingRight(), pad);
            }
            VolumeDialogSlidersViewBinder.resize(this);
            requestLayout();
        });
    }

    /** One floating row: layout/volume_dialog_slider_floating.xml (a FrameLayout around volume_dialog_slider). */
    static FrameLayout inflateFloatingRow(Context context) {
        FrameLayout row = new FrameLayout(context);
        int h = dimen(context, VOLUME_DIALOG_FLOATING_SLIDERS_HORIZONTAL_PADDING_DP);
        int v = dimen(context, VOLUME_DIALOG_FLOATING_SLIDERS_VERTICAL_PADDING_DP);
        row.setPadding(h, v, h, v);
        FrameLayout sliderRoot = new FrameLayout(context);   // volume_dialog_slider.xml root
        sliderRoot.addView(new OneUiVolumeSlider(context), new FrameLayout.LayoutParams(
                LayoutParams.MATCH_PARENT, LayoutParams.MATCH_PARENT, Gravity.CENTER));
        row.addView(sliderRoot, new FrameLayout.LayoutParams(dimen(context, VOLUME_DIALOG_SLIDER_WIDTH_DP),
                LayoutParams.MATCH_PARENT));
        return row;
    }

    /** Resources.getDimensionPixelSize of a dp value (TypedValue.complexToDimensionPixelSize rounding). */
    static int dimen(Context context, float dp) {
        float f = TypedValue.applyDimension(TypedValue.COMPLEX_UNIT_DIP, dp, context.getResources().getDisplayMetrics());
        return dimensionPixelSize(f, dp);
    }

    static int dimensionPixelSize(float f, float value) {
        int res = (int) (f >= 0 ? f + 0.5f : f - 0.5f);
        if (res != 0) return res;
        if (value == 0) return 0;
        return value > 0 ? 1 : -1;
    }

    /** ConstraintLayout's biased centring: (int) (0.5 + begin + (end - begin - size) * bias). */
    static int biased(int begin, int end, int size, float bias) {
        return (int) (0.5f + begin + (end - begin - size) * bias);
    }

    @Override
    protected void onMeasure(int widthMeasureSpec, int heightMeasureSpec) {
        OneUiVolume.safe(() -> measureInternal(widthMeasureSpec, heightMeasureSpec));
        if (getMeasuredWidth() == 0 && getMeasuredHeight() == 0) {
            setMeasuredDimension(minWidth, MeasureSpec.getSize(heightMeasureSpec));
        }
    }

    private void setRowDivider(int spacing) {
        if (floatingSlidersContainer.getDividerDrawable() != null
                && floatingSlidersContainer.getDividerDrawable().getIntrinsicWidth() == spacing) return;
        GradientDrawable spacer = new GradientDrawable();
        spacer.setSize(spacing, spacing);
        spacer.setColor(0x00000000);
        floatingSlidersContainer.setDividerDrawable(spacer);
    }

    // Accessibility and two Bluetooth devices can add three rows during a call.
    // Reclaim gaps first. Only compress the pills when even minimal gaps won't fit.
    static int rowDivider(int room, int rows, int pill, int preferred) {
        if (rows == 0) return preferred;
        return Math.min(preferred, Math.max(Math.max(1, preferred / 4), (room - rows * pill) / (rows + 1)));
    }

    static int rowWidth(int room, int rows, int pill, int divider) {
        if (rows == 0) return pill;
        return Math.max(1, Math.min(pill, (room - (rows + 1) * divider) / rows));
    }

    // Each row has two equal pads, with
    // a divider between rows and one at each edge, also in RTL.
    static int rowPadding(int available, int rows, int pill, int divider, int preferred) {
        if (rows == 0) return preferred;
        int spare = available - rows * pill - (rows + 1) * divider;
        return Math.max(0, Math.min(preferred, spare / (2 * rows)));
    }

    private void measureInternal(int widthMeasureSpec, int heightMeasureSpec) {
        int height = MeasureSpec.getSize(heightMeasureSpec);
        int available = Math.max(0, height - getPaddingTop() - getPaddingBottom());
        int mainW = mainSliderContainer.getLayoutParams().width;
        int mainH = Math.min(mainMatchConstraintMaxHeight, available);
        mainSliderContainer.measure(MeasureSpec.makeMeasureSpec(mainW, MeasureSpec.EXACTLY),
                MeasureSpec.makeMeasureSpec(mainH, MeasureSpec.EXACTLY));
        background.measure(MeasureSpec.makeMeasureSpec(backgroundWidth, MeasureSpec.EXACTLY),
                MeasureSpec.makeMeasureSpec(mainH, MeasureSpec.EXACTLY));
        int floatingH = Math.max(0, mainH - 2 * floatingVerticalMarginNegative);
        int wMode = MeasureSpec.getMode(widthMeasureSpec);
        int wSize = MeasureSpec.getSize(widthMeasureSpec);
        // the background (centred on the main container, wider than it) starts this far left of the container
        int overhang = Math.max(0, (backgroundWidth - mainW + 1) / 2);
        // A call adds a fifth floating control. Fit the group left of the background,
        // recalculating from the original spacing on each resize or stream change.
        int rows = floatingSlidersContainer.getChildCount();
        int preferred = (int) (VolumeDialogSlidersViewBinder.ONEUI_EXPANDED_ROW_GAP_DP / 2f
                * getResources().getDisplayMetrics().density);
        int room = wSize - getPaddingLeft() - getPaddingRight() - mainMarginStart - mainMarginEnd - mainW - overhang;
        int spacing = dimen(getContext(), VOLUME_DIALOG_FLOATING_SLIDERS_SPACING_DP);
        boolean unconstrained = wMode == MeasureSpec.UNSPECIFIED;
        int divider = unconstrained ? spacing : rowDivider(room, rows, mainW, spacing);
        setRowDivider(divider);
        int widthPerPill = unconstrained ? mainW : rowWidth(room, rows, mainW, divider);
        int pad = unconstrained ? preferred : rowPadding(room, rows, widthPerPill, divider, preferred);
        for (int i = 0; i < rows; i++) {
            ViewGroup row = (ViewGroup) floatingSlidersContainer.getChildAt(i);
            View pill = row.getChildAt(0);
            if (pill.getLayoutParams().width != widthPerPill) {
                pill.getLayoutParams().width = widthPerPill;
                pill.forceLayout();
                row.forceLayout();
                floatingSlidersContainer.forceLayout();
            }
            if (row.getPaddingLeft() != pad || row.getPaddingRight() != pad) {
                row.setPadding(pad, row.getPaddingTop(), pad, row.getPaddingBottom());
            }
        }
        floatingSlidersContainer.measure(
                wMode == MeasureSpec.UNSPECIFIED ? MeasureSpec.makeMeasureSpec(0, MeasureSpec.UNSPECIFIED)
                        : MeasureSpec.makeMeasureSpec(wSize, MeasureSpec.AT_MOST),
                MeasureSpec.makeMeasureSpec(floatingH, MeasureSpec.EXACTLY));
        int floatingW = floatingSlidersContainer.getMeasuredWidth();
        int need = getPaddingLeft() + getPaddingRight() + mainMarginStart + mainMarginEnd + mainW + overhang
                + floatingW;
        int width = Math.max(minWidth, need);
        if (wMode == MeasureSpec.EXACTLY) width = wSize;
        else if (wMode == MeasureSpec.AT_MOST) width = Math.min(width, wSize);
        setMeasuredDimension(width, height);
    }

    @Override
    protected void onLayout(boolean changed, int l, int t, int r, int b) {
        OneUiVolume.safe(() -> {
            int width = r - l;
            int height = b - t;
            int mainW = mainSliderContainer.getMeasuredWidth();
            int mainH = mainSliderContainer.getMeasuredHeight();
            int mainRight = width - getPaddingRight() - mainMarginEnd;
            int mainLeft = mainRight - mainW;
            int top = getPaddingTop();
            int bottom = height - getPaddingBottom();
            int mainTop = biased(top, bottom, mainH, mainVerticalBias);
            mainSliderContainer.layout(mainLeft, mainTop, mainRight, mainTop + mainH);
            int bgLeft = biased(mainLeft, mainRight, backgroundWidth, 0.5f);
            background.layout(bgLeft, mainTop, bgLeft + backgroundWidth, mainTop + mainH);
            int fRight = bgLeft;
            int fW = floatingSlidersContainer.getMeasuredWidth();
            int fTop = mainTop + floatingVerticalMarginNegative;
            floatingSlidersContainer.layout(fRight - fW, fTop, fRight, fTop + floatingSlidersContainer.getMeasuredHeight());
        });
    }
}
