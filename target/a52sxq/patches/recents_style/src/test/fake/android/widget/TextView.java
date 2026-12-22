package android.widget;
public class TextView extends android.view.View {
    public boolean singleLine;
    public android.text.TextUtils.TruncateAt ellipsize;
    public float textSize;
    public TextView(android.content.Context c) { super(c); }
    public void setText(CharSequence s) {}
    public void setTextColor(int c) {}
    public void setTextSize(int unit, float size) { textSize = size; }
    public android.graphics.Typeface getTypeface() { return null; }
    public void setTypeface(android.graphics.Typeface t) {}
    public int maxLines = Integer.MAX_VALUE;
    public void setMaxLines(int n) { maxLines = n; }
    public void setIncludeFontPadding(boolean b) {}
    /** A line of the theme's 14 sp text (the line spacing of the wrapped name on the phone, at 1.7). */
    public int getLineHeight() { return Math.round(14 * 1.172f * context.density * context.fontScale); }
    public void setSingleLine(boolean b) { singleLine = b; }
    public void setEllipsize(android.text.TextUtils.TruncateAt at) { ellipsize = at; }
    public void setGravity(int g) {}
    public void setCompoundDrawables(android.graphics.drawable.Drawable l, android.graphics.drawable.Drawable t,
            android.graphics.drawable.Drawable r, android.graphics.drawable.Drawable b) {}
}
