package com.android.systemupdater;

import android.content.Context;
import android.graphics.Paint;
import android.util.AttributeSet;
import android.util.TypedValue;
import android.view.View;
import android.view.ViewGroup;
import android.widget.Button;
import android.widget.LinearLayout;

/**
 * The bottom buttons: two share the row in equal halves, and are stacked when a label does not fit one line of its
 * half (large font, narrow screen, long language). A single button is centred, at least button_single_min_width wide.
 * A single word too long even for the full width gets smaller text instead of being split.
 * Decided at measure time, so it follows the labels, the font size and the rotation.
 */
public class ButtonRow extends LinearLayout {
    public ButtonRow(Context context, AttributeSet attrs) {
        super(context, attrs);
    }

    @Override
    protected void onMeasure(int widthSpec, int heightSpec) {
        View medium = getChildAt(0);
        ViewGroup frame = (ViewGroup) getChildAt(1);
        Button high = (Button) frame.getChildAt(0);
        boolean two = medium.getVisibility() != GONE && frame.getVisibility() != GONE;
        int gap = dimen("spacing_horizontal_small");
        int half = (MeasureSpec.getSize(widthSpec) - getPaddingLeft() - getPaddingRight() - gap) / 2;
        // A busy button has no text; its label is still its content description.
        boolean stack = two && !(fits((Button) medium, ((Button) medium).getText(), half)
                && fits(high, high.getContentDescription(), half));
        int room = stack || !two ? 2 * half + gap : half;
        keepWordsWhole((Button) medium, ((Button) medium).getText(), room);
        keepWordsWhole(high, high.getContentDescription(), room);
        int minW = two ? 0 : dimen("button_single_min_width");
        int width = stack ? LayoutParams.MATCH_PARENT : two ? 0 : LayoutParams.WRAP_CONTENT;
        for (View child : new View[]{medium, frame}) {
            LayoutParams lp = (LayoutParams) child.getLayoutParams();
            lp.width = width;
            lp.weight = two && !stack ? 1 : 0;
            child.setMinimumWidth(minW);
        }
        LayoutParams first = (LayoutParams) medium.getLayoutParams();
        first.setMarginEnd(two && !stack ? gap : 0);
        first.bottomMargin = stack ? gap : 0;
        ((Button) medium).setMinWidth(minW);
        high.setMinWidth(minW);
        setOrientation(stack ? VERTICAL : HORIZONTAL);
        super.onMeasure(widthSpec, heightSpec);
    }

    private boolean fits(Button button, CharSequence label, int width) {
        return label == null || textPaint(button).measureText(label.toString())
                + button.getPaddingLeft() + button.getPaddingRight() <= width;
    }

    /** A word wider than the whole button would be broken in two: make the text just small enough for it. */
    private void keepWordsWhole(Button button, CharSequence label, int width) {
        Paint paint = textPaint(button);
        float longest = 0;
        if (label != null)
            for (String word : label.toString().split("\\s+")) longest = Math.max(longest, paint.measureText(word));
        int room = width - button.getPaddingLeft() - button.getPaddingRight();
        float size = longest > room && room > 0 ? paint.getTextSize() * room / longest : paint.getTextSize();
        if (button.getTextSize() != size) button.setTextSize(TypedValue.COMPLEX_UNIT_PX, size);
    }

    /** The button's paint at the style's size, whatever an earlier measure pass chose. */
    private Paint textPaint(Button button) {
        Paint paint = new Paint(button.getPaint());
        paint.setTextSize(getResources().getDimension(
                getResources().getIdentifier("button_textsize", "dimen", getContext().getPackageName())));
        return paint;
    }

    private int dimen(String name) {
        return getResources().getDimensionPixelSize(
                getResources().getIdentifier(name, "dimen", getContext().getPackageName()));
    }
}
