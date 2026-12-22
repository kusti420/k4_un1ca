package com.android.systemui.recents.slim;

import java.awt.Graphics2D;
import java.awt.RenderingHints;
import java.awt.image.BufferedImage;
import java.util.Arrays;

public final class ThumbFixture {
    // The full-size destination rectangle is identical on each path, as in SlimThumbs.scaled().
    static BufferedImage render(BufferedImage source, int outW, int outH, int scaledH) {
        BufferedImage out = new BufferedImage(outW, outH, BufferedImage.TYPE_INT_ARGB);
        Graphics2D g = out.createGraphics();
        g.setRenderingHint(RenderingHints.KEY_INTERPOLATION, RenderingHints.VALUE_INTERPOLATION_BILINEAR);
        g.drawImage(source, 0, 0, outW, scaledH, null);
        g.dispose();
        return out;
    }

    static int[] shown(BufferedImage img, int vw) {
        int vh = SlimLogic.thumbHeight(vw);
        int[] clip = SlimLogic.thumbSource(img.getWidth(), img.getHeight(), vw, vh);
        BufferedImage out = render(img.getSubimage(0, 0, clip[0], clip[1]), vw, vh, vh);
        return out.getRGB(0, 0, vw, vh, null, 0, vw);
    }

    public static void main(String[] args) {
        int geometries = 0, rasters = 0;
        for (int w = 1; w <= 1080; w++) {
            for (int h : new int[]{w / 2 + 1, w, w + 1, w + 2, 2 * w, 2400}) {
                int smaller = Math.min(h, w + 1);
                for (int vw = 1; vw <= 1080; vw++) {
                    int vh = SlimLogic.thumbHeight(vw);
                    if (!Arrays.equals(SlimLogic.thumbSource(w,h,vw,vh), SlimLogic.thumbSource(w,smaller,vw,vh)))
                        throw new AssertionError(w + "/" + h + "/" + vw);
                    geometries++;
                }
            }
        }
        for (int[] shape : new int[][]{{1080,2400},{720,1600},{2400,1080},{900,900},{401,1800}}) {
            BufferedImage src = new BufferedImage(shape[0], shape[1], BufferedImage.TYPE_INT_ARGB);
            for (int y=0;y<shape[1];y++) for(int x=0;x<shape[0];x++)
                src.setRGB(x,y,0xff000000|((x*313+y*797) & 0x00ffffff));
            for (int desired : new int[]{225,317,481,637,820}) {
                int w = SlimLogic.thumbScaledWidth(shape[0], desired);
                if (w == 0) continue;
                int h = SlimLogic.thumbScaledHeight(shape[0],shape[1],w);
                BufferedImage old = render(src,w,h,h), next = render(src,w,Math.min(h,w+1),h);
                for (int vw : new int[]{1,2,75,223,450,637,781}) {
                    if (!Arrays.equals(shown(old,vw),shown(next,vw))) throw new AssertionError("pixels");
                    rasters++;
                }
                if(shape[0]==1080 && desired==637) System.out.printf("1080x2400 at width 637: %dx%d -> %dx%d, ARGB bytes %,d -> %,d%n",w,h,w,next.getHeight(),4*w*h,4*w*next.getHeight());
            }
        }
        System.out.printf("%,d geometry comparisons, %d rendered comparisons matched%n",geometries,rasters);
    }
}
