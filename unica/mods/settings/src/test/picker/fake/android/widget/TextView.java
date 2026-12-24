package android.widget;
public class TextView extends android.view.View {
    public boolean singleLine = true;
    public int maxLines = 1;
    public android.text.TextUtils.TruncateAt ellipsize;
    public TextView(int id) { super(id); }
    public void setSingleLine(boolean v) { singleLine = v; maxLines = v ? 1 : Integer.MAX_VALUE; }
    public void setMaxLines(int v) { maxLines = v; }
    public void setEllipsize(android.text.TextUtils.TruncateAt v) { ellipsize = v; }
}
