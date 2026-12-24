package androidx.appcompat.graphics.drawable;

/** Stand-in for the shelf button's background: like a ripple, its layers' paddings stack on one another. */
public class SeslRecoilDrawable extends android.graphics.drawable.LayerDrawable {
    public SeslRecoilDrawable() {
        super(new android.graphics.drawable.Drawable[0]);
        setPaddingMode(PADDING_MODE_STACK);
    }
}
