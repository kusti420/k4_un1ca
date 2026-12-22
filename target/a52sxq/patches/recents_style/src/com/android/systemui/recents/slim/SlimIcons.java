package com.android.systemui.recents.slim;

import android.content.ComponentName;
import android.content.Context;
import android.content.Intent;
import android.content.pm.PackageManager;
import android.content.res.Resources;
import android.graphics.Bitmap;
import android.graphics.Canvas;
import android.graphics.Paint;
import android.graphics.drawable.BitmapDrawable;
import android.graphics.drawable.Drawable;
import android.util.Log;

import org.xmlpull.v1.XmlPullParser;

import java.util.ArrayList;
import java.util.HashMap;
import java.util.List;
import java.util.Map;
import java.util.Random;

/**
 * Icon packs for the cards and the app sidebar (icons/IconsHandler.java: slim_recents_icon_pack = the pack's package).
 * The pack's res/xml/appfilter.xml maps "ComponentInfo{pkg/cls}" to a drawable; an app it does not map is drawn on one
 * of the pack's iconback images, scaled by its scale factor (0.7 when the back is opaque, as the original), with the
 * iconupon image over it. The original's iconmask step drew the mask with PorterDuff DST, which changes nothing, so
 * the mask is read and not applied here either. No pack (the default): the app's own One UI icon.
 */
final class SlimIcons {
    private static final String TAG = "SlimRecents";

    private final String mPack;
    private final Map<String, String> mFilter = new HashMap<>();
    private final List<Bitmap> mBacks = new ArrayList<>();
    private Bitmap mUpon;
    private float mFactor = 1f;
    private Resources mRes;
    private final Random mRandom = new Random();

    private SlimIcons(String pack) {
        mPack = pack;
    }

    /** Both panel and sidebar use the single loader thread. Parsing stays outside the cache lock. */
    static SlimIcons load(Context c, String pack, long version) {
        if (pack == null || pack.trim().isEmpty()) return null;
        SlimIcons known = SlimTasks.labels.pack(version);
        if (known == null) {
            known = read(c, pack);
            SlimTasks.labels.savePack(version, known);
        }
        return known;
    }

    private static SlimIcons read(Context c, String pack) {
        SlimIcons icons = new SlimIcons(pack.trim());
        try {
            icons.mRes = c.getPackageManager().getResourcesForApplication(icons.mPack);
            int id = icons.mRes.getIdentifier("appfilter", "xml", icons.mPack);
            if (id == 0) {
                Log.w(TAG, "icon pack " + icons.mPack + " has no res/xml/appfilter.xml");
                return null;
            }
            XmlPullParser xpp = icons.mRes.getXml(id);
            for (int e = xpp.getEventType(); e != XmlPullParser.END_DOCUMENT; e = xpp.next()) {
                if (e != XmlPullParser.START_TAG) continue;
                String tag = xpp.getName();
                if ("iconback".equals(tag)) {
                    for (int i = 0; i < xpp.getAttributeCount(); i++) {
                        if (xpp.getAttributeName(i).startsWith("img")) {
                            Bitmap b = icons.bitmap(xpp.getAttributeValue(i));
                            if (b != null) icons.mBacks.add(b);
                        }
                    }
                } else if ("iconupon".equals(tag) && xpp.getAttributeCount() > 0) {
                    icons.mUpon = icons.bitmap(xpp.getAttributeValue(0));
                } else if ("scale".equals(tag) && xpp.getAttributeCount() > 0) {
                    try {
                        icons.mFactor = Float.parseFloat(xpp.getAttributeValue(0));
                    } catch (NumberFormatException ignored) {
                        // keep 1
                    }
                } else if ("item".equals(tag)) {
                    String component = null, drawable = null;
                    for (int i = 0; i < xpp.getAttributeCount(); i++) {
                        if ("component".equals(xpp.getAttributeName(i))) component = xpp.getAttributeValue(i);
                        else if ("drawable".equals(xpp.getAttributeName(i))) drawable = xpp.getAttributeValue(i);
                    }
                    if (component != null && drawable != null && !icons.mFilter.containsKey(component)) {
                        icons.mFilter.put(component, drawable);
                    }
                }
            }
            Log.d(TAG, "icon pack " + icons.mPack + ": " + icons.mFilter.size() + " icons, " + icons.mBacks.size()
                    + " backs");
            return icons;
        } catch (Throwable t) {
            Log.w(TAG, "icon pack " + pack, t);
            return null;
        }
    }

    private Drawable drawable(String name) {
        if (name == null) return null;
        int id = mRes.getIdentifier(name, "drawable", mPack);
        return id != 0 ? mRes.getDrawable(id, null) : null;
    }

    private Bitmap bitmap(String name) {
        Drawable d = drawable(name);
        return d instanceof BitmapDrawable ? ((BitmapDrawable) d).getBitmap() : null;
    }

    /** IconsHandler.getIconFromHandler: the pack's icon for the activity (or the app's launcher activity). */
    Drawable icon(Context c, ComponentName activity, Drawable own) {
        try {
            PackageManager pm = c.getPackageManager();
            String name = mFilter.get(SlimLogic.appfilterKey(activity.getPackageName(), activity.getClassName()));
            if (name == null) {
                Intent launch = pm.getLaunchIntentForPackage(activity.getPackageName());
                ComponentName def = launch != null ? launch.getComponent() : null;
                if (def != null) name = mFilter.get(SlimLogic.appfilterKey(def.getPackageName(), def.getClassName()));
            }
            Drawable mapped = drawable(name);
            if (mapped != null) return mapped;
            if (mBacks.isEmpty() || own == null) return own;
            return new BitmapDrawable(c.getResources(), compose(own));
        } catch (Throwable t) {
            Log.w(TAG, "icon pack icon for " + activity, t);
            return own;
        }
    }

    /** IconsHandler.generateBitmap: back, the app's icon scaled into it, upon. */
    private Bitmap compose(Drawable own) {
        Bitmap back = mBacks.get(mRandom.nextInt(mBacks.size()));
        int w = back.getWidth(), h = back.getHeight();
        Bitmap out = Bitmap.createBitmap(w, h, Bitmap.Config.ARGB_8888);
        Canvas canvas = new Canvas(out);
        canvas.drawBitmap(back, 0, 0, null);
        float factor = SlimLogic.iconPackFactor(mFactor, opaque(back));
        int iw = Math.round(w * factor), ih = Math.round(h * factor);
        own.setBounds((w - iw) / 2, (h - ih) / 2, (w - iw) / 2 + iw, (h - ih) / 2 + ih);
        own.draw(canvas);
        if (mUpon != null) canvas.drawBitmap(mUpon, null, new android.graphics.Rect(0, 0, w, h), new Paint(Paint.FILTER_BITMAP_FLAG));
        return out;
    }

    /** IconNormalizer.isTransparentBitmap negated: any opaque pixel on the back's diagonal. */
    private static boolean opaque(Bitmap b) {
        try {
            int n = Math.min(b.getWidth(), b.getHeight());
            for (int i = 0; i < n; i += Math.max(1, n / 16)) {
                if ((b.getPixel(i, i) >>> 24) > 0x10) return true;
            }
        } catch (Throwable ignored) {
            // hardware bitmap: count it as opaque
            return true;
        }
        return false;
    }
}
