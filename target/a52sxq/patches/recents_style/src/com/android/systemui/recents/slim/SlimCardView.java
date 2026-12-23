package com.android.systemui.recents.slim;

import android.animation.Animator;
import android.animation.AnimatorListenerAdapter;
import android.content.Context;
import android.graphics.Bitmap;
import android.graphics.Canvas;
import android.graphics.Paint;
import android.graphics.Rect;
import android.graphics.Typeface;
import android.graphics.drawable.Drawable;
import android.graphics.drawable.GradientDrawable;
import android.os.Bundle;
import android.text.TextUtils;
import android.transition.Fade;
import android.transition.TransitionManager;
import android.view.Gravity;
import android.view.MotionEvent;
import android.view.VelocityTracker;
import android.view.View;
import android.view.ViewConfiguration;
import android.view.ViewGroup;
import android.view.accessibility.AccessibilityNodeInfo;
import android.view.animation.AccelerateInterpolator;
import android.view.animation.AlphaAnimation;
import android.view.animation.Animation;
import android.view.animation.DecelerateInterpolator;
import android.widget.FrameLayout;
import android.widget.ImageView;
import android.widget.LinearLayout;
import android.widget.TextView;

/**
 * One task card (res/layout/card.xml + ExpandableCardAdapter + RecentPanelView.RecentCard on IchthysOS): icon with the
 * favourite star, name, header button (expand arrow / pin / options); the task's screenshot under it when expanded;
 * the options row in place of the header after a long press: app info, split screen (dockable tasks; tap = with the
 * newest other app, drag onto another card = with that one), force stop, done. Tap opens the task, a sideways swipe
 * (or the accessibility dismiss action) removes it (ItemTouchHelper), a long press on the icon makes it a favourite or not.
 */
final class SlimCardView extends LinearLayout {
    interface Host {
        void open(SlimCardView card);
        void dismissed(SlimCardView card);
        void info(SlimCardView card);
        void kill(SlimCardView card);
        void split(SlimCardView card);
        void splitDrop(SlimCardView card, float rawY);
        void pin(SlimCardView card);
        void favorite(SlimCardView card);
        void expandChanged(SlimCardView card, boolean expanded);
        void optionsShown(SlimCardView card);
        /** The user expanded a card that has no preview yet. */
        void wantsThumbnail(SlimCardView card);
        void fail(Throwable t);
    }

    final SlimTasks.Item item;
    private final Host mHost;
    private final int mMode;
    private final boolean mPinning;
    private int mContentColor;
    private final LinearLayout mHeader;
    private final LinearLayout mOptions;
    private final ImageView mIcon;
    private final ImageView mStar;
    private final TextView mName;
    private final ImageView mButton;
    private final Thumb mThumb;
    private boolean mExpanded;
    private int mButtonKind = SlimLogic.BUTTON_NONE;

    private final int mSlop;
    private final int mMinFling;
    private float mDownX, mDownY;
    private boolean mDragging;
    private boolean mLeaving;
    private VelocityTracker mVelocity;

    SlimCardView(Context c, SlimTasks.Item item, SlimTheme theme, boolean ownColor, int radiusDp, int mode,
            boolean pinning, Host host) {
        super(c);
        this.item = item;
        mHost = host;
        mMode = mode;
        mPinning = pinning;
        ViewConfiguration vc = ViewConfiguration.get(c);
        mSlop = vc.getScaledTouchSlop();
        mMinFling = vc.getScaledMinimumFlingVelocity();
        setOrientation(VERTICAL);

        // The original paints the card in the task's primary colour as it is (ExpandableCardAdapter.java:92-108,
        // RecentPanelView.getCardBackgroundColor). One UI apps all report the same system colour there, which made
        // the panel a wall of blue: a colour that is the system's (SlimLogic.ownColors) gives a One UI surface card,
        // an app's own brand colour (and the now-playing app's album-art colour) is used raw as on IchthysOS.
        int background = SlimLogic.cardColor(theme.card, item.color, ownColor);
        mContentColor = SlimLogic.contentColor(background, theme.title);
        GradientDrawable shape = new GradientDrawable();
        shape.setColor(background);
        shape.setCornerRadius(dp(radiusDp));
        setBackground(shape);
        setClipToOutline(true);
        // card.xml: the CardView's android:padding is dropped by CardView itself (it re-applies its content padding,
        // 0), so the header is recent_card_height high and the card has no inner padding. Elevation: CardView's 2 dp.
        setElevation(dp(SlimLogic.CARD_ELEVATION_DP));

        FrameLayout top = new FrameLayout(c);
        addView(top, new LayoutParams(LayoutParams.MATCH_PARENT, dp(SlimLogic.CARD_HEIGHT_DP)));

        mHeader = new LinearLayout(c);
        mHeader.setOrientation(HORIZONTAL);
        mHeader.setGravity(Gravity.CENTER_VERTICAL);
        top.addView(mHeader, new FrameLayout.LayoutParams(FrameLayout.LayoutParams.MATCH_PARENT,
                FrameLayout.LayoutParams.MATCH_PARENT));
        // card.xml @id/thumbnail: the icon and the favourite star at its top end
        FrameLayout iconFrame = new FrameLayout(c);
        mHeader.addView(iconFrame, new LayoutParams(dp(48), dp(48)));
        mIcon = new ImageView(c);
        // recent_app_icon_padding 3 dp, and IconNormalizer draws the icon at ~0.81 of what is left: 34 dp visible
        int ip = dp((SlimLogic.CARD_HEIGHT_DP - SlimLogic.ICON_VISIBLE_DP) / 2f);
        mIcon.setPadding(ip, ip, ip, ip);
        mIcon.setScaleType(ImageView.ScaleType.FIT_CENTER);
        iconFrame.addView(mIcon, new FrameLayout.LayoutParams(dp(48), dp(48)));
        mStar = new ImageView(c);
        mStar.setImageDrawable(SlimRes.drawable(c, SlimRes.FAVORITE));
        FrameLayout.LayoutParams sp = new FrameLayout.LayoutParams(dp(18), dp(18), Gravity.END | Gravity.TOP);
        sp.setMargins(dp(-2), dp(-2), dp(-2), dp(-2));
        iconFrame.addView(mStar, sp);
        mStar.setVisibility(item.favorite ? VISIBLE : GONE);
        mIcon.setOnLongClickListener(new OnLongClickListener() {
            @Override
            public boolean onLongClick(View v) {
                try {
                    mHost.favorite(SlimCardView.this);
                } catch (Throwable t) {
                    mHost.fail(t);
                }
                return true;
            }
        });

        mName = new TextView(c);
        bindHeader();
        mName.setTextColor(mContentColor);    // card.xml @id/app_name sets no size: the theme's
        mName.setTypeface(Typeface.create(mName.getTypeface(), Typeface.BOLD));    // ExpandableCardAdapter.java:181
        mName.setEllipsize(TextUtils.TruncateAt.END);
        mName.setGravity(Gravity.CENTER_VERTICAL);
        mName.setPadding(dp(3), dp(3), dp(3), dp(3));
        mName.setIncludeFontPadding(false);    // n lines are then n line heights
        mName.setMaxLines(SlimLogic.titleLines(dp(SlimLogic.CARD_HEIGHT_DP),
                mName.getPaddingTop() + mName.getPaddingBottom(), mName.getLineHeight()));
        mHeader.addView(mName, new LayoutParams(0, LayoutParams.MATCH_PARENT, 1f));
        mButton = new ImageView(c);
        mButton.setAccessibilityDelegate(new ButtonRole());
        mButton.setPadding(dp(5), dp(5), dp(5), dp(5));
        mButton.setScaleType(ImageView.ScaleType.FIT_CENTER);
        mHeader.addView(mButton, new LayoutParams(dp(34), dp(34)));
        mButton.setOnClickListener(new OnClickListener() {
            @Override
            public void onClick(View v) {
                try {
                    buttonClicked();
                } catch (Throwable t) {
                    mHost.fail(t);
                }
            }
        });

        mOptions = new LinearLayout(c);
        mOptions.setOrientation(HORIZONTAL);
        mOptions.setGravity(Gravity.CENTER);
        mOptions.setBackgroundColor(background);
        mOptions.setVisibility(GONE);
        top.addView(mOptions, new FrameLayout.LayoutParams(FrameLayout.LayoutParams.MATCH_PARENT,
                FrameLayout.LayoutParams.MATCH_PARENT));

        mThumb = new Thumb(c);
        LayoutParams tp = new LayoutParams(LayoutParams.MATCH_PARENT, LayoutParams.WRAP_CONTENT);
        tp.setMargins(dp(4), dp(4), dp(4), dp(4));
        addView(mThumb, tp);

        mExpanded = SlimLogic.isExpanded(item.state, mode);
        updateButton();
        mThumb.setVisibility(GONE);

        setOnClickListener(new OnClickListener() {
            @Override
            public void onClick(View v) {
                try {
                    mHost.open(SlimCardView.this);
                } catch (Throwable t) {
                    mHost.fail(t);
                }
            }
        });
        setOnLongClickListener(new OnLongClickListener() {
            @Override
            public boolean onLongClick(View v) {
                try {
                    showOptions();
                } catch (Throwable t) {
                    mHost.fail(t);
                }
                return true;
            }
        });
    }

    private void bindHeader() {
        setContentDescription(item.label);
        mIcon.setImageDrawable(item.icon);
        mIcon.setContentDescription(SlimText.get(getContext(), "%s. Touch and hold to add to or remove from favorites").replace("%s", String.valueOf(item.label)));
        mName.setText(item.label);
        speakFavorite();
    }

    /** The star is a picture only: TalkBack hears it as the icon's state. */
    private void speakFavorite() {
        mIcon.setStateDescription(item.favorite ? SlimText.get(getContext(), "Favorite") : null);
    }

    /** The lock can arrive with the options showing or a preview already expanded. */
    void redact(SlimTheme theme) {
        bindHeader();
        hideOptions(true);
        int background = SlimLogic.cardColor(theme.card, 0, false);
        ((GradientDrawable) getBackground()).setColor(background);
        mOptions.setBackgroundColor(background);
        mContentColor = SlimLogic.contentColor(background, theme.title);
        mName.setTextColor(mContentColor);
        setThumbnail(null);
        updateButton();
    }

    private int dp(float v) {
        return Math.round(v * getResources().getDisplayMetrics().density);
    }

    // --- header button ----------------------------------------------------------------------------------------------

    /** ExpandableCardAdapter.onBindViewHolder: which button, and only once there is something for it to do. */
    private void updateButton() {
        mButtonKind = SlimLogic.button(item.top, mPinning, mMode, hasThumbnail());
        Drawable d = null;
        String what = null;
        switch (mButtonKind) {
            case SlimLogic.BUTTON_PIN:
                d = SlimRes.drawable(getContext(), SlimRes.PIN, mContentColor);
                what = SlimText.get(getContext(), "Pin this app");
                break;
            case SlimLogic.BUTTON_OPTIONS:
                d = SlimRes.drawable(getContext(), SlimRes.OPTIONS, mContentColor);
                what = SlimText.get(getContext(), "Options");
                break;
            case SlimLogic.BUTTON_EXPAND:
                d = SlimRes.drawable(getContext(), SlimRes.EXPAND, mContentColor);
                what = SlimText.get(getContext(), "Show or hide the preview");
                break;
            default:
                break;
        }
        mButton.setImageDrawable(d);
        mButton.setContentDescription(what);
        mButton.setRotation(mButtonKind == SlimLogic.BUTTON_EXPAND && mExpanded ? -180 : 0);
        mButton.setVisibility(mButtonKind != SlimLogic.BUTTON_NONE && mOptions.getVisibility() != VISIBLE
                ? VISIBLE : GONE);
    }

    /** TalkBack: the icons are buttons, and the preview button says whether the preview is open. */
    private final class ButtonRole extends AccessibilityDelegate {
        @Override
        public void onInitializeAccessibilityNodeInfo(View host, AccessibilityNodeInfo info) {
            super.onInitializeAccessibilityNodeInfo(host, info);
            info.setClassName("android.widget.Button");
            if (previewButton(host)) info.addAction(previewAction());
        }

        @Override
        public boolean performAccessibilityAction(View host, int action, Bundle arguments) {
            if (!previewButton(host) || action != previewAction().getId()) {
                return super.performAccessibilityAction(host, action, arguments);
            }
            try {
                buttonClicked();
            } catch (Throwable t) {
                mHost.fail(t);
            }
            return true;
        }
    }

    private boolean previewButton(View v) {
        return v == mButton && mButtonKind == SlimLogic.BUTTON_EXPAND;
    }

    private AccessibilityNodeInfo.AccessibilityAction previewAction() {
        return mExpanded ? AccessibilityNodeInfo.AccessibilityAction.ACTION_COLLAPSE
                : AccessibilityNodeInfo.AccessibilityAction.ACTION_EXPAND;
    }

    private void buttonClicked() {
        if (mButtonKind == SlimLogic.BUTTON_PIN) {
            mHost.pin(this);
        } else if (mButtonKind == SlimLogic.BUTTON_OPTIONS) {
            showOptions();
        } else if (mButtonKind == SlimLogic.BUTTON_EXPAND) {
            // ExpandableCardAdapter: a 150 ms fade, the arrow turning over. Scoped to this card: a transition over
            // the whole list captured and animated every card on each tap.
            Fade fade = new Fade();
            fade.setDuration(150);
            TransitionManager.beginDelayedTransition(this, fade);
            mExpanded = !mExpanded;
            mHost.expandChanged(this, mExpanded);
            if (mExpanded && !hasThumbnail()) mHost.wantsThumbnail(this);
            mButton.animate().rotation(mExpanded ? -180 : 0).start();
            mThumb.setVisibility(mExpanded && hasThumbnail() ? VISIBLE : GONE);
        }
    }

    boolean isExpanded() {
        return mExpanded;
    }

    boolean hasThumbnail() {
        return mThumb.mBitmap != null;
    }

    /**
     * The task's screenshot arrived. Until then (and for a task that has none) the card is its header alone, without
     * the arrow: ExpandableCardAdapter shows both only when canDisplayScreenshot().
     */
    void setThumbnail(Bitmap b) {
        if (b == mThumb.mBitmap) return;
        mThumb.mBitmap = b;
        mThumb.setVisibility(b != null && mExpanded && SlimLogic.expandVisible(item.state, mMode) ? VISIBLE : GONE);
        mThumb.invalidate();
        updateButton();
    }

    void setFavorite(boolean favorite) {
        item.favorite = favorite;
        mStar.setVisibility(favorite && mOptions.getVisibility() != VISIBLE ? VISIBLE : GONE);
        speakFavorite();
    }

    // --- options row (ExpandableCardAdapter.ViewHolder.showOptions / hideOptions) -------------------------------------

    private void showOptions() {
        mHost.optionsShown(this);
        mOptions.removeAllViews();
        addOption(SlimRes.INFO, SlimText.get(getContext(), "App info"), new Runnable() {
            @Override
            public void run() {
                mHost.info(SlimCardView.this);
            }
        });
        if (item.dockable) addSplitOption();
        addOption(SlimRes.KILL, SlimText.get(getContext(), "Force stop"), new Runnable() {
            @Override
            public void run() {
                mHost.kill(SlimCardView.this);
            }
        });
        addOption(SlimRes.DONE, SlimText.get(getContext(), "Done"), null);
        mOptions.setVisibility(VISIBLE);
        AlphaAnimation in = new AlphaAnimation(0f, 1f);
        in.setInterpolator(new DecelerateInterpolator());
        in.setDuration(350);
        mOptions.startAnimation(in);
        headerVisible(false);
    }

    boolean optionsVisible() {
        return mOptions.getVisibility() == VISIBLE;
    }

    /** force = at once (an option was used, another card opened its options); else the 300 ms fade of "done". */
    void hideOptions(boolean force) {
        if (mOptions.getVisibility() != VISIBLE) return;
        headerVisible(true);
        if (force) {
            mOptions.clearAnimation();
            mOptions.setVisibility(GONE);
            return;
        }
        AlphaAnimation out = new AlphaAnimation(1f, 0f);
        out.setInterpolator(new AccelerateInterpolator());
        out.setDuration(300);
        out.setAnimationListener(new Animation.AnimationListener() {
            @Override
            public void onAnimationStart(Animation animation) {}

            @Override
            public void onAnimationRepeat(Animation animation) {}

            @Override
            public void onAnimationEnd(Animation animation) {
                mOptions.setVisibility(GONE);
            }
        });
        mOptions.startAnimation(out);
    }

    /** cardContentVisibility */
    private void headerVisible(boolean show) {
        mIcon.setVisibility(show ? VISIBLE : GONE);
        mName.setVisibility(show ? VISIBLE : GONE);
        mStar.setVisibility(show && item.favorite ? VISIBLE : GONE);
        mButton.setVisibility(show && mButtonKind != SlimLogic.BUTTON_NONE ? VISIBLE : GONE);
    }

    private ImageView option(String drawable, String description) {
        ImageView b = new ImageView(getContext());
        b.setImageDrawable(SlimRes.drawable(getContext(), drawable, mContentColor));
        b.setScaleType(ImageView.ScaleType.CENTER);
        b.setContentDescription(description);
        b.setAccessibilityDelegate(new ButtonRole());
        mOptions.addView(b, new LayoutParams(0, LayoutParams.MATCH_PARENT, 1f));
        return b;
    }

    private void addOption(String drawable, String description, final Runnable action) {
        option(drawable, description).setOnClickListener(new OnClickListener() {
            @Override
            public void onClick(View v) {
                try {
                    if (action != null) {
                        hideOptions(true);
                        action.run();
                    } else {
                        hideOptions(false);
                    }
                } catch (Throwable t) {
                    mHost.fail(t);
                }
            }
        });
    }

    /**
     * OPTION_MULTIWINDOW with its touch listener: a tap splits with the newest other app; the button is also a drag
     * handle (ItemTouchHelper.startDrag), and dropping the card onto another card splits with that one.
     */
    private void addSplitOption() {
        final ImageView b = option(SlimRes.SPLIT, SlimText.get(getContext(), "Split screen. Tap, or drag onto another app"));
        // TalkBack, Switch Access and the keyboard click; a finger's tap arrives here through performClick().
        b.setOnClickListener(new OnClickListener() {
            @Override
            public void onClick(View v) {
                try {
                    hideOptions(true);
                    mHost.split(SlimCardView.this);
                } catch (Throwable t) {
                    mHost.fail(t);
                }
            }
        });
        b.setOnTouchListener(new OnTouchListener() {
            private float mStartY;

            @Override
            public boolean onTouch(View v, MotionEvent ev) {
                try {
                    switch (ev.getActionMasked()) {
                        case MotionEvent.ACTION_DOWN:
                            mStartY = ev.getRawY();
                            if (getParent() != null) getParent().requestDisallowInterceptTouchEvent(true);
                            setElevation(dp(SlimLogic.CARD_ELEVATION_DP * 4));
                            return true;
                        case MotionEvent.ACTION_MOVE:
                            setTranslationY(ev.getRawY() - mStartY);
                            return true;
                        case MotionEvent.ACTION_UP: {
                            float dy = ev.getRawY() - mStartY;
                            settle();
                            if (SlimLogic.splitDragIsTap(dy, getHeight())) {
                                v.performClick();
                            } else {
                                hideOptions(true);
                                mHost.splitDrop(SlimCardView.this, ev.getRawY());
                            }
                            return true;
                        }
                        case MotionEvent.ACTION_CANCEL:
                            settle();
                            return true;
                        default:
                            return true;
                    }
                } catch (Throwable t) {
                    mHost.fail(t);
                    return false;
                }
            }

            private void settle() {
                setElevation(dp(SlimLogic.CARD_ELEVATION_DP));
                animate().translationY(0).setDuration(150).setListener(null).start();
            }
        });
    }

    // --- swipe to remove -----------------------------------------------------------------------------------------------

    private void track(MotionEvent ev) {
        if (mVelocity == null) mVelocity = VelocityTracker.obtain();
        // raw offsets: the card moves under the finger, the view's own coordinates would jitter
        MotionEvent raw = MotionEvent.obtain(ev);
        raw.setLocation(ev.getRawX(), ev.getRawY());
        mVelocity.addMovement(raw);
        raw.recycle();
    }

    private void beginDrag() {
        mDragging = true;
        cancelLongPress();
        mIcon.cancelLongPress();
        setPressed(false);
        if (getParent() != null) getParent().requestDisallowInterceptTouchEvent(true);
    }

    @Override
    public boolean onInterceptTouchEvent(MotionEvent ev) {
        try {
            if (mLeaving) return true;
            switch (ev.getActionMasked()) {
                case MotionEvent.ACTION_DOWN:
                    mDownX = ev.getRawX();
                    mDownY = ev.getRawY();
                    mDragging = false;
                    track(ev);
                    break;
                case MotionEvent.ACTION_MOVE:
                    track(ev);
                    if (!mDragging && startsDragRaw(ev)) beginDrag();
                    break;
                default:
                    break;
            }
            return mDragging;
        } catch (Throwable t) {
            mHost.fail(t);
            return false;
        }
    }

    private boolean startsDragRaw(MotionEvent ev) {
        float dx = ev.getRawX() - mDownX, dy = ev.getRawY() - mDownY;
        return Math.abs(dx) > mSlop && Math.abs(dx) > Math.abs(dy);
    }

    @Override
    public boolean onTouchEvent(MotionEvent ev) {
        try {
            if (mLeaving) return true;
            int action = ev.getActionMasked();
            if (action == MotionEvent.ACTION_DOWN) {
                mDownX = ev.getRawX();
                mDownY = ev.getRawY();
                mDragging = false;
            }
            track(ev);
            if (!mDragging && action == MotionEvent.ACTION_MOVE && startsDragRaw(ev)) beginDrag();
            if (!mDragging) {
                boolean r = super.onTouchEvent(ev);
                if (action == MotionEvent.ACTION_UP || action == MotionEvent.ACTION_CANCEL) releaseTracker();
                return r;
            }
            float dx = ev.getRawX() - mDownX;
            if (action == MotionEvent.ACTION_MOVE) {
                setTranslationX(dx);
                setAlpha(SlimLogic.swipeAlpha(dx, getWidth()));
            } else if (action == MotionEvent.ACTION_UP) {
                mVelocity.computeCurrentVelocity(1000);
                float vx = mVelocity.getXVelocity();
                mDragging = false;
                releaseTracker();
                if (SlimLogic.dismiss(dx, getWidth(), vx, mMinFling)) leave(dx >= 0 ? getWidth() : -getWidth());
                else animate().translationX(0).alpha(1f).setDuration(150).setListener(null).start();
            } else if (action == MotionEvent.ACTION_CANCEL) {
                mDragging = false;
                releaseTracker();
                animate().translationX(0).alpha(1f).setDuration(150).setListener(null).start();
            }
            return true;
        } catch (Throwable t) {
            mHost.fail(t);
            return false;
        }
    }

    // --- the swipe for TalkBack and Switch Access ----------------------------------------------------------------------

    @Override
    public void onInitializeAccessibilityNodeInfo(AccessibilityNodeInfo info) {
        super.onInitializeAccessibilityNodeInfo(info);
        if (mLeaving) return;
        info.addAction(AccessibilityNodeInfo.AccessibilityAction.ACTION_DISMISS);
        info.setDismissable(true);
    }

    @Override
    public boolean performAccessibilityAction(int action, Bundle arguments) {
        if (action != AccessibilityNodeInfo.ACTION_DISMISS) return super.performAccessibilityAction(action, arguments);
        if (mLeaving) return false;
        try {
            leave(getWidth());    // the same way out as a swipe: Host.dismissed() owns the removal
            return true;
        } catch (Throwable t) {
            mHost.fail(t);
            return false;
        }
    }

    private void releaseTracker() {
        if (mVelocity != null) {
            mVelocity.recycle();
            mVelocity = null;
        }
    }

    /** Slides the card out and reports it dismissed. */
    void leave(float toX) {
        if (mLeaving) return;
        mLeaving = true;
        animate().translationX(toX).alpha(0f).setDuration(150).setListener(new AnimatorListenerAdapter() {
            @Override
            public void onAnimationEnd(Animator animation) {
                try {
                    mHost.dismissed(SlimCardView.this);
                } catch (Throwable t) {
                    mHost.fail(t);
                }
            }
        }).start();
    }

    /**
     * RecentThumbView: the task's screenshot as wide as the card and 75 % as high, cropped from its top left corner
     * at the screenshot's own aspect.
     */
    private static final class Thumb extends View {
        Bitmap mBitmap;
        private final Paint mPaint = new Paint(Paint.FILTER_BITMAP_FLAG);
        private final Rect mSrc = new Rect(), mDst = new Rect();

        Thumb(Context c) {
            super(c);
        }

        @Override
        protected void onMeasure(int widthSpec, int heightSpec) {
            int w = MeasureSpec.getSize(widthSpec);
            setMeasuredDimension(w, SlimLogic.thumbHeight(w));
        }

        @Override
        protected void onDraw(Canvas canvas) {
            try {
                Bitmap b = mBitmap;
                if (b == null || b.isRecycled() || b.getWidth() <= 0 || getWidth() <= 0 || getHeight() <= 0) return;
                // task snapshots are hardware bitmaps; a software canvas cannot draw them
                if (b.getConfig() == Bitmap.Config.HARDWARE && !canvas.isHardwareAccelerated()) return;
                int[] src = SlimLogic.thumbSource(b.getWidth(), b.getHeight(), getWidth(), getHeight());
                mSrc.set(0, 0, src[0], src[1]);
                mDst.set(0, 0, getWidth(), getHeight());
                canvas.drawBitmap(b, mSrc, mDst, mPaint);
            } catch (Throwable t) {
                mBitmap = null;
            }
        }
    }
}
