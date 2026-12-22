.class final Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelLabels;
.super Ljava/lang/Object;
.source "ShoalPanelLabels.java"


# direct methods
.method private constructor <init>()V
    .registers 1

    .line 6
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static choose(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .registers 9

    .line 215
    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/Locale;->getLanguage()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->hashCode()I

    move-result v1

    sparse-switch v1, :sswitch_data_58

    :cond_f
    goto :goto_4c

    :sswitch_10
    const-string v1, "tr"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_f

    const/4 v0, 0x0

    goto :goto_4d

    :sswitch_1a
    const-string v1, "ru"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_f

    const/4 v0, 0x5

    goto :goto_4d

    :sswitch_24
    const-string v1, "ja"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_f

    const/4 v0, 0x1

    goto :goto_4d

    :sswitch_2e
    const-string v1, "es"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_f

    const/4 v0, 0x4

    goto :goto_4d

    :sswitch_38
    const-string v1, "de"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_f

    const/4 v0, 0x3

    goto :goto_4d

    :sswitch_42
    const-string v1, "ar"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_f

    const/4 v0, 0x2

    goto :goto_4d

    :goto_4c
    const/4 v0, -0x1

    :goto_4d
    packed-switch v0, :pswitch_data_72

    .line 222
    return-object p0

    .line 221
    :pswitch_51
    return-object p6

    .line 220
    :pswitch_52
    return-object p5

    .line 219
    :pswitch_53
    return-object p4

    .line 218
    :pswitch_54
    return-object p3

    .line 217
    :pswitch_55
    return-object p2

    .line 216
    :pswitch_56
    return-object p1

    nop

    :sswitch_data_58
    .sparse-switch
        0xc31 -> :sswitch_42
        0xc81 -> :sswitch_38
        0xcae -> :sswitch_2e
        0xd37 -> :sswitch_24
        0xe43 -> :sswitch_1a
        0xe7e -> :sswitch_10
    .end sparse-switch

    :pswitch_data_72
    .packed-switch 0x0
        :pswitch_56
        :pswitch_55
        :pswitch_54
        :pswitch_53
        :pswitch_52
        :pswitch_51
    .end packed-switch
.end method

.method static varargs format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;
    .registers 3

    .line 9
    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v0

    invoke-static {p0}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelLabels;->text(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-static {v0, p0, p1}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static text(Ljava/lang/String;)Ljava/lang/String;
    .registers 9

    .line 13
    invoke-virtual {p0}, Ljava/lang/String;->hashCode()I

    move-result v0

    sparse-switch v0, :sswitch_data_b02

    :cond_7
    goto/16 :goto_460

    :sswitch_9
    const-string v0, "All Quick Settings tiles will reset to the device\u2019s original settings"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_7

    const/16 v0, 0x51

    goto/16 :goto_461

    :sswitch_15
    const-string v0, "Connectivity"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_7

    const/16 v0, 0x54

    goto/16 :goto_461

    :sswitch_21
    const-string v0, "no free place in the panel"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_7

    const/16 v0, 0x2e

    goto/16 :goto_461

    :sswitch_2d
    const-string v0, "Delete"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_7

    const/16 v0, 0xe

    goto/16 :goto_461

    :sswitch_39
    const-string v0, "Copied"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_7

    const/4 v0, 0x6

    goto/16 :goto_461

    :sswitch_44
    const-string v0, "Colour"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_7

    const/16 v0, 0x17

    goto/16 :goto_461

    :sswitch_50
    const-string v0, "Pinned \u00b7 unlock to read"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_7

    const/4 v0, 0x3

    goto/16 :goto_461

    :sswitch_5b
    const-string v0, "Notes page"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_7

    const/16 v0, 0x1f

    goto/16 :goto_461

    :sswitch_67
    const-string v0, "Checklist item"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_7

    const/16 v0, 0x15

    goto/16 :goto_461

    :sswitch_73
    const-string v0, "Unlock to read"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_7

    const/16 v0, 0x13

    goto/16 :goto_461

    :sswitch_7f
    const-string v0, "Colour %1$s"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_7

    const/16 v0, 0x1e

    goto/16 :goto_461

    :sswitch_8b
    const-string v0, "Page right"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_7

    const/16 v0, 0x23

    goto/16 :goto_461

    :sswitch_97
    const-string v0, "circle, row %1$d"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_7

    const/16 v0, 0x49

    goto/16 :goto_461

    :sswitch_a3
    const-string v0, "Could not save. Try again."

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_7

    const/16 v0, 0x1a

    goto/16 :goto_461

    :sswitch_af
    const-string v0, "Notes you pin here stay one swipe away, on every screen."

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_7

    const/4 v0, 0x1

    goto/16 :goto_461

    :sswitch_ba
    const-string v0, "for junction %1$d"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_7

    const/16 v0, 0x40

    goto/16 :goto_461

    :sswitch_c6
    const-string v0, "Fewer tiles per row"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_7

    const/16 v0, 0x31

    goto/16 :goto_461

    :sswitch_d2
    const-string v0, "Removed \u201c%1$s\u201d"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_7

    const/16 v0, 0x1c

    goto/16 :goto_461

    :sswitch_de
    const-string v0, "Add %1$s to the last position"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_7

    const/16 v0, 0x52

    goto/16 :goto_461

    :sswitch_ea
    const-string v0, "tap to add or drag up"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_7

    const/16 v0, 0x44

    goto/16 :goto_461

    :sswitch_f6
    const-string v0, "Big tiles"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_7

    const/16 v0, 0x37

    goto/16 :goto_461

    :sswitch_102
    const-string v0, "Open player"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_7

    const/16 v0, 0x5c

    goto/16 :goto_461

    :sswitch_10e
    const-string v0, "Hide locked"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_7

    const/16 v0, 0xc

    goto/16 :goto_461

    :sswitch_11a
    const-string v0, "Unknown"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_7

    const/16 v0, 0x5b

    goto/16 :goto_461

    :sswitch_126
    const-string v0, "Privacy"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_7

    const/16 v0, 0x57

    goto/16 :goto_461

    :sswitch_132
    const-string v0, "Note, unlock to read"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_7

    const/16 v0, 0xf

    goto/16 :goto_461

    :sswitch_13e
    const-string v0, "Available"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_7

    const/16 v0, 0x43

    goto/16 :goto_461

    :sswitch_14a
    const-string v0, "Stop editing"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_7

    const/16 v0, 0x16

    goto/16 :goto_461

    :sswitch_156
    const-string v0, "Collapsed panel, free place"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_7

    const/16 v0, 0x36

    goto/16 :goto_461

    :sswitch_162
    const-string v0, "%1$s is selected. The marked junctions can take it."

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_7

    const/16 v0, 0x3e

    goto/16 :goto_461

    :sswitch_16e
    const-string v0, "To junction"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_7

    const/16 v0, 0x42

    goto/16 :goto_461

    :sswitch_17a
    const-string v0, "Deselect"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_7

    const/16 v0, 0x4d

    goto/16 :goto_461

    :sswitch_186
    const-string v0, "Pin something\u2026"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_7

    const/16 v0, 0x14

    goto/16 :goto_461

    :sswitch_192
    const-string v0, "Per row"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_7

    const/16 v0, 0x2f

    goto/16 :goto_461

    :sswitch_19e
    const-string v0, "\u2713  Done"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_7

    const/16 v0, 0x19

    goto/16 :goto_461

    :sswitch_1aa
    const-string v0, "Fewer rows"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_7

    const/16 v0, 0x33

    goto/16 :goto_461

    :sswitch_1b6
    const-string v0, "junction %1$d"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_7

    const/16 v0, 0x41

    goto/16 :goto_461

    :sswitch_1c2
    const-string v0, "Make small"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_7

    const/16 v0, 0x4b

    goto/16 :goto_461

    :sswitch_1ce
    const-string v0, "Junction %1$s, empty"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_7

    const/16 v0, 0x26

    goto/16 :goto_461

    :sswitch_1da
    const-string v0, "Readable on the lock screen"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_7

    const/4 v0, 0x4

    goto/16 :goto_461

    :sswitch_1e5
    const-string v0, "Accessibility"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_7

    const/16 v0, 0x58

    goto/16 :goto_461

    :sswitch_1f1
    const-string v0, "Follow expanded panel"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_7

    const/16 v0, 0x2c

    goto/16 :goto_461

    :sswitch_1fd
    const-string v0, "Clipboard"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_7

    const/16 v0, 0x10

    goto/16 :goto_461

    :sswitch_209
    const-string v0, "More tiles per row"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_7

    const/16 v0, 0x32

    goto/16 :goto_461

    :sswitch_215
    const-string v0, "Hold a tile to move it. Tap one for its options."

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_7

    const/16 v0, 0x3c

    goto/16 :goto_461

    :sswitch_221
    const-string v0, "On lock"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_7

    const/16 v0, 0xd

    goto/16 :goto_461

    :sswitch_22d
    const-string v0, "big tile, row %1$d right"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_7

    const/16 v0, 0x48

    goto/16 :goto_461

    :sswitch_239
    const-string v0, "Drop a tile here to make it big"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_7

    const/16 v0, 0x3a

    goto/16 :goto_461

    :sswitch_245
    const-string v0, "Make big"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_7

    const/16 v0, 0x4c

    goto/16 :goto_461

    :sswitch_251
    const-string v0, "Unpin"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_7

    const/16 v0, 0x8

    goto/16 :goto_461

    :sswitch_25d
    const-string v0, "Tiles"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_7

    const/16 v0, 0x2b

    goto/16 :goto_461

    :sswitch_269
    const-string v0, "Share"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_7

    const/16 v0, 0xb

    goto/16 :goto_461

    :sswitch_275
    const-string v0, "Reset"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_7

    const/16 v0, 0x4f

    goto/16 :goto_461

    :sswitch_281
    const-string v0, "Notes"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_7

    const/4 v0, 0x0

    goto/16 :goto_461

    :sswitch_28c
    const-string v0, "Undo"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_7

    const/16 v0, 0x12

    goto/16 :goto_461

    :sswitch_298
    const-string v0, "Tick"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_7

    const/4 v0, 0x7

    goto/16 :goto_461

    :sswitch_2a3
    const-string v0, "Rows"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_7

    const/16 v0, 0x30

    goto/16 :goto_461

    :sswitch_2af
    const-string v0, "Done"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_7

    const/16 v0, 0x28

    goto/16 :goto_461

    :sswitch_2bb
    const-string v0, "Copy"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_7

    const/16 v0, 0xa

    goto/16 :goto_461

    :sswitch_2c7
    const-string v0, "Tab"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_7

    const/16 v0, 0x24

    goto/16 :goto_461

    :sswitch_2d3
    const-string v0, "Pin"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_7

    const/16 v0, 0x9

    goto/16 :goto_461

    :sswitch_2df
    const-string v0, "All"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_7

    const/16 v0, 0x46

    goto/16 :goto_461

    :sswitch_2eb
    const-string v0, "drag to reorder"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_7

    const/16 v0, 0x39

    goto/16 :goto_461

    :sswitch_2f7
    const-string v0, "drop here to remove"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_7

    const/16 v0, 0x45

    goto/16 :goto_461

    :sswitch_303
    const-string v0, "collapsed panel, row %1$d"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_7

    const/16 v0, 0x4a

    goto/16 :goto_461

    :sswitch_30f
    const-string v0, "Page %1$s of %2$s"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_7

    const/16 v0, 0x21

    goto/16 :goto_461

    :sswitch_31b
    const-string v0, "Quick settings tiles, page %1$s of %2$s"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_7

    const/16 v0, 0x20

    goto/16 :goto_461

    :sswitch_327
    const-string v0, "Pick a tile below for junction %1$d."

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_7

    const/16 v0, 0x3f

    goto/16 :goto_461

    :sswitch_333
    const-string v0, "Keep at the top"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_7

    const/16 v0, 0x18

    goto/16 :goto_461

    :sswitch_33f
    const-string v0, "%1$s is selected."

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_7

    const/16 v0, 0x3d

    goto/16 :goto_461

    :sswitch_34b
    const-string v0, "Collapsed"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_7

    const/16 v0, 0x2a

    goto/16 :goto_461

    :sswitch_357
    const-string v0, "%1$s, junction %2$s"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_7

    const/16 v0, 0x25

    goto/16 :goto_461

    :sswitch_363
    const-string v0, "More rows"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_7

    const/16 v0, 0x34

    goto/16 :goto_461

    :sswitch_36f
    const-string v0, "big tile, row %1$d left"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_7

    const/16 v0, 0x47

    goto/16 :goto_461

    :sswitch_37b
    const-string v0, "Limit of %1$s notes reached."

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_7

    const/16 v0, 0x1d

    goto/16 :goto_461

    :sswitch_387
    const-string v0, "Display"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_7

    const/16 v0, 0x56

    goto/16 :goto_461

    :sswitch_393
    const-string v0, "Dismiss"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_7

    const/16 v0, 0x11

    goto/16 :goto_461

    :sswitch_39f
    const-string v0, "From system apps"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_7

    const/16 v0, 0x59

    goto/16 :goto_461

    :sswitch_3ab
    const-string v0, "These are the first tiles of the expanded panel. Add, move or remove one to give this panel tiles of its own."

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_7

    const/16 v0, 0x2d

    goto/16 :goto_461

    :sswitch_3b7
    const-string v0, "Utilities"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_7

    const/16 v0, 0x55

    goto/16 :goto_461

    :sswitch_3c3
    const-string v0, "Older notes stay separate if we can\u2019t verify who owns them."

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_7

    const/4 v0, 0x2

    goto/16 :goto_461

    :sswitch_3ce
    const-string v0, "Close player"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_7

    const/16 v0, 0x5d

    goto/16 :goto_461

    :sswitch_3da
    const-string v0, "Reset all tiles?"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_7

    const/16 v0, 0x50

    goto/16 :goto_461

    :sswitch_3e6
    const-string v0, "From apps you installed"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_7

    const/16 v0, 0x5a

    goto/16 :goto_461

    :sswitch_3f2
    const-string v0, "Drop a tile here to make it a circle"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_7

    const/16 v0, 0x3b

    goto/16 :goto_461

    :sswitch_3fe
    const-string v0, "Page left"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_7

    const/16 v0, 0x22

    goto :goto_461

    :sswitch_409
    const-string v0, "%1$s, collapsed panel, place %2$d"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_7

    const/16 v0, 0x35

    goto :goto_461

    :sswitch_414
    const-string v0, "Tap to edit tiles"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_7

    const/16 v0, 0x27

    goto :goto_461

    :sswitch_41f
    const-string v0, "Edit tiles"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_7

    const/16 v0, 0x4e

    goto :goto_461

    :sswitch_42a
    const-string v0, "Circles"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_7

    const/16 v0, 0x38

    goto :goto_461

    :sswitch_435
    const-string v0, "Remove"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_7

    const/16 v0, 0x53

    goto :goto_461

    :sswitch_440
    const-string v0, "Expanded"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_7

    const/16 v0, 0x29

    goto :goto_461

    :sswitch_44b
    const-string v0, "Pinned"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_7

    const/4 v0, 0x5

    goto :goto_461

    :sswitch_455
    const-string v0, "No colour"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_7

    const/16 v0, 0x1b

    goto :goto_461

    :goto_460
    const/4 v0, -0x1

    :goto_461
    packed-switch v0, :pswitch_data_c7c

    .line 209
    move-object v0, p0

    return-object v0

    .line 207
    :pswitch_466
    const-string v6, "Cerrar reproductor"

    const-string v7, "\u0417\u0430\u043a\u0440\u044b\u0442\u044c \u043f\u0440\u043e\u0438\u0433\u0440\u044b\u0432\u0430\u0442\u0435\u043b\u044c"

    const-string v2, "Oynat\u0131c\u0131y\u0131 kapat"

    const-string v3, "\u30d7\u30ec\u30fc\u30e4\u30fc\u3092\u9589\u3058\u308b"

    const-string v4, "\u0625\u063a\u0644\u0627\u0642 \u0627\u0644\u0645\u0634\u063a\u0651\u0644"

    const-string v5, "Player schlie\u00dfen"

    move-object v1, p0

    invoke-static/range {v1 .. v7}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelLabels;->choose(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 204
    :pswitch_478
    move-object v0, p0

    const-string v5, "Abrir reproductor"

    const-string v6, "\u041e\u0442\u043a\u0440\u044b\u0442\u044c \u043f\u0440\u043e\u0438\u0433\u0440\u044b\u0432\u0430\u0442\u0435\u043b\u044c"

    const-string v1, "Oynat\u0131c\u0131y\u0131 a\u00e7"

    const-string v2, "\u30d7\u30ec\u30fc\u30e4\u30fc\u3092\u958b\u304f"

    const-string v3, "\u0641\u062a\u062d \u0627\u0644\u0645\u0634\u063a\u0651\u0644"

    const-string v4, "Player \u00f6ffnen"

    invoke-static/range {v0 .. v6}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelLabels;->choose(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 202
    :pswitch_48a
    move-object v0, p0

    const-string v5, "Desconocido"

    const-string v6, "\u041d\u0435\u0438\u0437\u0432\u0435\u0441\u0442\u043d\u043e"

    const-string v1, "Bilinmiyor"

    const-string v2, "\u4e0d\u660e"

    const-string v3, "\u063a\u064a\u0631 \u0645\u0639\u0631\u0648\u0641"

    const-string v4, "Unbekannt"

    invoke-static/range {v0 .. v6}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelLabels;->choose(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 200
    :pswitch_49c
    move-object v0, p0

    const-string v5, "De apps instaladas"

    const-string v6, "\u0418\u0437 \u0443\u0441\u0442\u0430\u043d\u043e\u0432\u043b\u0435\u043d\u043d\u044b\u0445 \u043f\u0440\u0438\u043b\u043e\u0436\u0435\u043d\u0438\u0439"

    const-string v1, "Y\u00fckledi\u011finiz uygulamalardan"

    const-string v2, "\u30a4\u30f3\u30b9\u30c8\u30fc\u30eb\u6e08\u307f\u30a2\u30d7\u30ea"

    const-string v3, "\u0645\u0646 \u0627\u0644\u062a\u0637\u0628\u064a\u0642\u0627\u062a \u0627\u0644\u0645\u062b\u0628\u062a\u0629"

    const-string v4, "Aus installierten Apps"

    invoke-static/range {v0 .. v6}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelLabels;->choose(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 198
    :pswitch_4ae
    move-object v0, p0

    const-string v5, "De apps del sistema"

    const-string v6, "\u0418\u0437 \u0441\u0438\u0441\u0442\u0435\u043c\u043d\u044b\u0445 \u043f\u0440\u0438\u043b\u043e\u0436\u0435\u043d\u0438\u0439"

    const-string v1, "Sistem uygulamalar\u0131ndan"

    const-string v2, "\u30b7\u30b9\u30c6\u30e0\u30a2\u30d7\u30ea"

    const-string v3, "\u0645\u0646 \u062a\u0637\u0628\u064a\u0642\u0627\u062a \u0627\u0644\u0646\u0638\u0627\u0645"

    const-string v4, "Aus System-Apps"

    invoke-static/range {v0 .. v6}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelLabels;->choose(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 196
    :pswitch_4c0
    move-object v0, p0

    const-string v5, "Accesibilidad"

    const-string v6, "\u0421\u043f\u0435\u0446\u0438\u0430\u043b\u044c\u043d\u044b\u0435 \u0432\u043e\u0437\u043c\u043e\u0436\u043d\u043e\u0441\u0442\u0438"

    const-string v1, "Eri\u015filebilirlik"

    const-string v2, "\u30e6\u30fc\u30b6\u30fc\u88dc\u52a9"

    const-string v3, "\u0625\u0645\u0643\u0627\u0646\u064a\u0629 \u0627\u0644\u0648\u0635\u0648\u0644"

    const-string v4, "Bedienungshilfen"

    invoke-static/range {v0 .. v6}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelLabels;->choose(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 194
    :pswitch_4d2
    move-object v0, p0

    const-string v5, "Privacidad"

    const-string v6, "\u041a\u043e\u043d\u0444\u0438\u0434\u0435\u043d\u0446\u0438\u0430\u043b\u044c\u043d\u043e\u0441\u0442\u044c"

    const-string v1, "Gizlilik"

    const-string v2, "\u30d7\u30e9\u30a4\u30d0\u30b7\u30fc"

    const-string v3, "\u0627\u0644\u062e\u0635\u0648\u0635\u064a\u0629"

    const-string v4, "Datenschutz"

    invoke-static/range {v0 .. v6}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelLabels;->choose(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 192
    :pswitch_4e4
    move-object v0, p0

    const-string v5, "Pantalla"

    const-string v6, "\u042d\u043a\u0440\u0430\u043d"

    const-string v1, "Ekran"

    const-string v2, "\u753b\u9762"

    const-string v3, "\u0627\u0644\u0634\u0627\u0634\u0629"

    const-string v4, "Anzeige"

    invoke-static/range {v0 .. v6}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelLabels;->choose(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 190
    :pswitch_4f6
    move-object v0, p0

    const-string v5, "Utilidades"

    const-string v6, "\u0418\u043d\u0441\u0442\u0440\u0443\u043c\u0435\u043d\u0442\u044b"

    const-string v1, "Ara\u00e7lar"

    const-string v2, "\u30c4\u30fc\u30eb"

    const-string v3, "\u0627\u0644\u0623\u062f\u0648\u0627\u062a"

    const-string v4, "Werkzeuge"

    invoke-static/range {v0 .. v6}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelLabels;->choose(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 188
    :pswitch_508
    move-object v0, p0

    const-string v5, "Conexiones"

    const-string v6, "\u041f\u043e\u0434\u043a\u043b\u044e\u0447\u0435\u043d\u0438\u044f"

    const-string v1, "Ba\u011flant\u0131lar"

    const-string v2, "\u63a5\u7d9a"

    const-string v3, "\u0627\u0644\u0627\u062a\u0635\u0627\u0644"

    const-string v4, "Verbindungen"

    invoke-static/range {v0 .. v6}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelLabels;->choose(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 186
    :pswitch_51a
    move-object v0, p0

    const-string v5, "Quitar"

    const-string v6, "\u0423\u0434\u0430\u043b\u0438\u0442\u044c"

    const-string v1, "Kald\u0131r"

    const-string v2, "\u524a\u9664"

    const-string v3, "\u0625\u0632\u0627\u0644\u0629"

    const-string v4, "Entfernen"

    invoke-static/range {v0 .. v6}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelLabels;->choose(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 184
    :pswitch_52c
    move-object v0, p0

    const-string v5, "A\u00f1adir %1$s al final"

    const-string v6, "\u0414\u043e\u0431\u0430\u0432\u0438\u0442\u044c %1$s \u0432 \u043a\u043e\u043d\u0435\u0446"

    const-string v1, "%1$s \u00f6\u011fesini sona ekle"

    const-string v2, "%1$s\u3092\u6700\u5f8c\u306b\u8ffd\u52a0"

    const-string v3, "\u0625\u0636\u0627\u0641\u0629 %1$s \u0625\u0644\u0649 \u0622\u062e\u0631 \u0645\u0648\u0636\u0639"

    const-string v4, "%1$s am Ende hinzuf\u00fcgen"

    invoke-static/range {v0 .. v6}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelLabels;->choose(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 182
    :pswitch_53e
    move-object v0, p0

    const-string v5, "Se restaurar\u00e1n los ajustes originales de todos los botones de ajustes r\u00e1pidos"

    const-string v6, "\u0412\u0441\u0435 \u043f\u043b\u0438\u0442\u043a\u0438 \u0431\u044b\u0441\u0442\u0440\u044b\u0445 \u043d\u0430\u0441\u0442\u0440\u043e\u0435\u043a \u0432\u0435\u0440\u043d\u0443\u0442\u0441\u044f \u043a \u0438\u0441\u0445\u043e\u0434\u043d\u044b\u043c \u043d\u0430\u0441\u0442\u0440\u043e\u0439\u043a\u0430\u043c \u0443\u0441\u0442\u0440\u043e\u0439\u0441\u0442\u0432\u0430"

    const-string v1, "T\u00fcm H\u0131zl\u0131 Ayarlar kutucuklar\u0131 cihaz\u0131n ilk ayarlar\u0131na d\u00f6necek"

    const-string v2, "\u3059\u3079\u3066\u306e\u30af\u30a4\u30c3\u30af\u8a2d\u5b9a\u30bf\u30a4\u30eb\u304c\u7aef\u672b\u306e\u521d\u671f\u8a2d\u5b9a\u306b\u623b\u308a\u307e\u3059"

    const-string v3, "\u0633\u062a\u062a\u0645 \u0627\u0633\u062a\u0639\u0627\u062f\u0629 \u0625\u0639\u062f\u0627\u062f\u0627\u062a \u0627\u0644\u062c\u0647\u0627\u0632 \u0627\u0644\u0623\u0635\u0644\u064a\u0629 \u0644\u0643\u0644 \u0645\u0631\u0628\u0639\u0627\u062a \u0627\u0644\u0625\u0639\u062f\u0627\u062f\u0627\u062a \u0627\u0644\u0633\u0631\u064a\u0639\u0629"

    const-string v4, "Alle Kacheln der Schnelleinstellungen werden auf die Ger\u00e4testandards zur\u00fcckgesetzt"

    invoke-static/range {v0 .. v6}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelLabels;->choose(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 180
    :pswitch_550
    move-object v0, p0

    const-string v5, "\u00bfRestablecer todos los botones?"

    const-string v6, "\u0421\u0431\u0440\u043e\u0441\u0438\u0442\u044c \u0432\u0441\u0435 \u043f\u043b\u0438\u0442\u043a\u0438?"

    const-string v1, "T\u00fcm kutucuklar s\u0131f\u0131rlans\u0131n m\u0131?"

    const-string v2, "\u3059\u3079\u3066\u306e\u30bf\u30a4\u30eb\u3092\u30ea\u30bb\u30c3\u30c8\u3057\u307e\u3059\u304b\uff1f"

    const-string v3, "\u0647\u0644 \u062a\u0631\u064a\u062f \u0625\u0639\u0627\u062f\u0629 \u0636\u0628\u0637 \u0643\u0644 \u0627\u0644\u0645\u0631\u0628\u0639\u0627\u062a\u061f"

    const-string v4, "Alle Kacheln zur\u00fccksetzen?"

    invoke-static/range {v0 .. v6}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelLabels;->choose(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 178
    :pswitch_562
    move-object v0, p0

    const-string v5, "Restablecer"

    const-string v6, "\u0421\u0431\u0440\u043e\u0441"

    const-string v1, "S\u0131f\u0131rla"

    const-string v2, "\u30ea\u30bb\u30c3\u30c8"

    const-string v3, "\u0625\u0639\u0627\u062f\u0629 \u0636\u0628\u0637"

    const-string v4, "Zur\u00fccksetzen"

    invoke-static/range {v0 .. v6}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelLabels;->choose(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 176
    :pswitch_574
    move-object v0, p0

    const-string v5, "Editar botones"

    const-string v6, "\u0418\u0437\u043c\u0435\u043d\u0438\u0442\u044c \u043f\u043b\u0438\u0442\u043a\u0438"

    const-string v1, "Kutucuklar\u0131 d\u00fczenle"

    const-string v2, "\u30bf\u30a4\u30eb\u3092\u7de8\u96c6"

    const-string v3, "\u062a\u0639\u062f\u064a\u0644 \u0627\u0644\u0645\u0631\u0628\u0639\u0627\u062a"

    const-string v4, "Kacheln bearbeiten"

    invoke-static/range {v0 .. v6}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelLabels;->choose(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 174
    :pswitch_586
    move-object v0, p0

    const-string v5, "Deseleccionar"

    const-string v6, "\u0421\u043d\u044f\u0442\u044c \u0432\u044b\u0434\u0435\u043b\u0435\u043d\u0438\u0435"

    const-string v1, "Se\u00e7imi kald\u0131r"

    const-string v2, "\u9078\u629e\u89e3\u9664"

    const-string v3, "\u0625\u0644\u063a\u0627\u0621 \u0627\u0644\u062a\u062d\u062f\u064a\u062f"

    const-string v4, "Abw\u00e4hlen"

    invoke-static/range {v0 .. v6}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelLabels;->choose(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 172
    :pswitch_598
    move-object v0, p0

    const-string v5, "Ampliar"

    const-string v6, "\u0423\u0432\u0435\u043b\u0438\u0447\u0438\u0442\u044c"

    const-string v1, "B\u00fcy\u00fct"

    const-string v2, "\u62e1\u5927"

    const-string v3, "\u062a\u0643\u0628\u064a\u0631"

    const-string v4, "Gr\u00f6\u00dfer"

    invoke-static/range {v0 .. v6}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelLabels;->choose(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 170
    :pswitch_5aa
    move-object v0, p0

    const-string v5, "Reducir"

    const-string v6, "\u0423\u043c\u0435\u043d\u044c\u0448\u0438\u0442\u044c"

    const-string v1, "K\u00fc\u00e7\u00fclt"

    const-string v2, "\u7e2e\u5c0f"

    const-string v3, "\u062a\u0635\u063a\u064a\u0631"

    const-string v4, "Kleiner"

    invoke-static/range {v0 .. v6}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelLabels;->choose(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 168
    :pswitch_5bc
    move-object v0, p0

    const-string v5, "panel compacto, fila %1$d"

    const-string v6, "\u043a\u0440\u0430\u0442\u043a\u0430\u044f \u043f\u0430\u043d\u0435\u043b\u044c, \u0440\u044f\u0434 %1$d"

    const-string v1, "dar panel, %1$d. sat\u0131r"

    const-string v2, "\u6298\u308a\u305f\u305f\u307f\u6642\u3001%1$d\u884c\u76ee"

    const-string v3, "\u0627\u0644\u0644\u0648\u062d\u0629 \u0627\u0644\u0645\u0635\u063a\u0651\u0631\u0629\u060c \u0627\u0644\u0635\u0641 %1$d"

    const-string v4, "kompakte Ansicht, Zeile %1$d"

    invoke-static/range {v0 .. v6}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelLabels;->choose(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 166
    :pswitch_5ce
    move-object v0, p0

    const-string v5, "c\u00edrculo, fila %1$d"

    const-string v6, "\u043a\u0440\u0443\u0433, \u0440\u044f\u0434 %1$d"

    const-string v1, "daire, %1$d. sat\u0131r"

    const-string v2, "\u5186\u5f62\u3001%1$d\u884c\u76ee"

    const-string v3, "\u062f\u0627\u0626\u0631\u0629\u060c \u0627\u0644\u0635\u0641 %1$d"

    const-string v4, "Kreis, Zeile %1$d"

    invoke-static/range {v0 .. v6}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelLabels;->choose(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 164
    :pswitch_5e0
    move-object v0, p0

    const-string v5, "bot\u00f3n grande, fila %1$d derecha"

    const-string v6, "\u043a\u0440\u0443\u043f\u043d\u0430\u044f \u043f\u043b\u0438\u0442\u043a\u0430, \u0440\u044f\u0434 %1$d \u0441\u043f\u0440\u0430\u0432\u0430"

    const-string v1, "b\u00fcy\u00fck kutucuk, %1$d. sat\u0131r sa\u011f"

    const-string v2, "\u5927\u304d\u3044\u30bf\u30a4\u30eb\u3001%1$d\u884c\u76ee\u53f3"

    const-string v3, "\u0645\u0631\u0628\u0639 \u0643\u0628\u064a\u0631\u060c \u0627\u0644\u0635\u0641 %1$d \u064a\u0645\u064a\u0646\u064b\u0627"

    const-string v4, "gro\u00dfe Kachel, Zeile %1$d rechts"

    invoke-static/range {v0 .. v6}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelLabels;->choose(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 162
    :pswitch_5f2
    move-object v0, p0

    const-string v5, "bot\u00f3n grande, fila %1$d izquierda"

    const-string v6, "\u043a\u0440\u0443\u043f\u043d\u0430\u044f \u043f\u043b\u0438\u0442\u043a\u0430, \u0440\u044f\u0434 %1$d \u0441\u043b\u0435\u0432\u0430"

    const-string v1, "b\u00fcy\u00fck kutucuk, %1$d. sat\u0131r sol"

    const-string v2, "\u5927\u304d\u3044\u30bf\u30a4\u30eb\u3001%1$d\u884c\u76ee\u5de6"

    const-string v3, "\u0645\u0631\u0628\u0639 \u0643\u0628\u064a\u0631\u060c \u0627\u0644\u0635\u0641 %1$d \u064a\u0633\u0627\u0631\u064b\u0627"

    const-string v4, "gro\u00dfe Kachel, Zeile %1$d links"

    invoke-static/range {v0 .. v6}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelLabels;->choose(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 160
    :pswitch_604
    move-object v0, p0

    const-string v5, "Todos"

    const-string v6, "\u0412\u0441\u0435"

    const-string v1, "T\u00fcm\u00fc"

    const-string v2, "\u3059\u3079\u3066"

    const-string v3, "\u0627\u0644\u0643\u0644"

    const-string v4, "Alle"

    invoke-static/range {v0 .. v6}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelLabels;->choose(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 158
    :pswitch_616
    move-object v0, p0

    const-string v5, "suelta aqu\u00ed para quitar"

    const-string v6, "\u0441\u044e\u0434\u0430 \u0434\u043b\u044f \u0443\u0434\u0430\u043b\u0435\u043d\u0438\u044f"

    const-string v1, "kald\u0131rmak i\u00e7in b\u0131rak"

    const-string v2, "\u3053\u3053\u306b\u30c9\u30ed\u30c3\u30d7\u3057\u3066\u524a\u9664"

    const-string v3, "\u0623\u0641\u0644\u062a \u0647\u0646\u0627 \u0644\u0644\u0625\u0632\u0627\u0644\u0629"

    const-string v4, "hier zum Entfernen ablegen"

    invoke-static/range {v0 .. v6}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelLabels;->choose(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 156
    :pswitch_628
    move-object v0, p0

    const-string v5, "toca o arrastra arriba"

    const-string v6, "\u043d\u0430\u0436\u043c\u0438\u0442\u0435 \u0438\u043b\u0438 \u0442\u044f\u043d\u0438\u0442\u0435 \u0432\u0432\u0435\u0440\u0445"

    const-string v1, "dokun veya yukar\u0131 s\u00fcr\u00fckle"

    const-string v2, "\u30bf\u30c3\u30d7\u3067\u8ffd\u52a0\u3001\u307e\u305f\u306f\u4e0a\u306b\u30c9\u30e9\u30c3\u30b0"

    const-string v3, "\u0627\u0646\u0642\u0631 \u0644\u0644\u0625\u0636\u0627\u0641\u0629 \u0623\u0648 \u0627\u0633\u062d\u0628 \u0644\u0623\u0639\u0644\u0649"

    const-string v4, "antippen oder hochziehen"

    invoke-static/range {v0 .. v6}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelLabels;->choose(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 154
    :pswitch_63a
    move-object v0, p0

    const-string v5, "Disponibles"

    const-string v6, "\u0414\u043e\u0441\u0442\u0443\u043f\u043d\u043e"

    const-string v1, "Mevcut"

    const-string v2, "\u5229\u7528\u53ef\u80fd"

    const-string v3, "\u0645\u062a\u0627\u062d"

    const-string v4, "Verf\u00fcgbar"

    invoke-static/range {v0 .. v6}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelLabels;->choose(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 152
    :pswitch_64c
    move-object v0, p0

    const-string v5, "A la uni\u00f3n"

    const-string v6, "\u041a \u0441\u043e\u0435\u0434\u0438\u043d\u0435\u043d\u0438\u044e"

    const-string v1, "Ba\u011flant\u0131ya"

    const-string v2, "\u63a5\u7d9a\u4f4d\u7f6e\u3078"

    const-string v3, "\u0625\u0644\u0649 \u0646\u0642\u0637\u0629 \u0631\u0628\u0637"

    const-string v4, "Zur Verbindung"

    invoke-static/range {v0 .. v6}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelLabels;->choose(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 150
    :pswitch_65e
    move-object v0, p0

    const-string v5, "uni\u00f3n %1$d"

    const-string v6, "\u0441\u043e\u0435\u0434\u0438\u043d\u0435\u043d\u0438\u0435 %1$d"

    const-string v1, "ba\u011flant\u0131 %1$d"

    const-string v2, "\u63a5\u7d9a\u4f4d\u7f6e%1$d"

    const-string v3, "\u0646\u0642\u0637\u0629 \u0627\u0644\u0631\u0628\u0637 %1$d"

    const-string v4, "Verbindung %1$d"

    invoke-static/range {v0 .. v6}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelLabels;->choose(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 148
    :pswitch_670
    move-object v0, p0

    const-string v5, "para uni\u00f3n %1$d"

    const-string v6, "\u0434\u043b\u044f \u0441\u043e\u0435\u0434\u0438\u043d\u0435\u043d\u0438\u044f %1$d"

    const-string v1, "ba\u011flant\u0131 %1$d i\u00e7in"

    const-string v2, "\u63a5\u7d9a\u4f4d\u7f6e%1$d\u7528"

    const-string v3, "\u0644\u0646\u0642\u0637\u0629 \u0627\u0644\u0631\u0628\u0637 %1$d"

    const-string v4, "f\u00fcr Verbindung %1$d"

    invoke-static/range {v0 .. v6}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelLabels;->choose(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 146
    :pswitch_682
    move-object v0, p0

    const-string v5, "Elige abajo un bot\u00f3n para la uni\u00f3n %1$d."

    const-string v6, "\u0412\u044b\u0431\u0435\u0440\u0438\u0442\u0435 \u0432\u043d\u0438\u0437\u0443 \u043f\u043b\u0438\u0442\u043a\u0443 \u0434\u043b\u044f \u0441\u043e\u0435\u0434\u0438\u043d\u0435\u043d\u0438\u044f %1$d."

    const-string v1, "Ba\u011flant\u0131 %1$d i\u00e7in a\u015fa\u011f\u0131dan bir kutucuk se\u00e7in."

    const-string v2, "\u63a5\u7d9a\u4f4d\u7f6e%1$d\u306e\u30bf\u30a4\u30eb\u3092\u4e0b\u304b\u3089\u9078\u629e\u3057\u3066\u304f\u3060\u3055\u3044\u3002"

    const-string v3, "\u0627\u062e\u062a\u0631 \u0645\u0631\u0628\u0639\u064b\u0627 \u0623\u062f\u0646\u0627\u0647 \u0644\u0646\u0642\u0637\u0629 \u0627\u0644\u0631\u0628\u0637 %1$d."

    const-string v4, "Unten eine Kachel f\u00fcr Verbindung %1$d w\u00e4hlen."

    invoke-static/range {v0 .. v6}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelLabels;->choose(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 144
    :pswitch_694
    move-object v0, p0

    const-string v5, "Selecci\u00f3n: %1$s. Puedes colocarla en las uniones marcadas."

    const-string v6, "\u0412\u044b\u0431\u0440\u0430\u043d\u043e: %1$s. \u041c\u043e\u0436\u043d\u043e \u043f\u043e\u043c\u0435\u0441\u0442\u0438\u0442\u044c \u0432 \u043e\u0442\u043c\u0435\u0447\u0435\u043d\u043d\u044b\u0435 \u0441\u043e\u0435\u0434\u0438\u043d\u0435\u043d\u0438\u044f."

    const-string v1, "%1$s se\u00e7ildi. \u0130\u015faretli ba\u011flant\u0131lara yerle\u015ftirilebilir."

    const-string v2, "%1$s\u3092\u9078\u629e\u3057\u307e\u3057\u305f\u3002\u5370\u306e\u3042\u308b\u63a5\u7d9a\u4f4d\u7f6e\u306b\u914d\u7f6e\u3067\u304d\u307e\u3059\u3002"

    const-string v3, "\u062a\u0645 \u062a\u062d\u062f\u064a\u062f %1$s. \u064a\u0645\u0643\u0646\u0643 \u0648\u0636\u0639\u0647 \u0641\u064a \u0646\u0642\u0627\u0637 \u0627\u0644\u0631\u0628\u0637 \u0627\u0644\u0645\u0645\u064a\u0632\u0629."

    const-string v4, "%1$s ausgew\u00e4hlt. An markierten Verbindungen platzierbar."

    invoke-static/range {v0 .. v6}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelLabels;->choose(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 142
    :pswitch_6a6
    move-object v0, p0

    const-string v5, "Selecci\u00f3n: %1$s."

    const-string v6, "\u0412\u044b\u0431\u0440\u0430\u043d\u043e: %1$s."

    const-string v1, "%1$s se\u00e7ildi."

    const-string v2, "%1$s\u3092\u9078\u629e\u3057\u307e\u3057\u305f\u3002"

    const-string v3, "\u062a\u0645 \u062a\u062d\u062f\u064a\u062f %1$s."

    const-string v4, "%1$s ausgew\u00e4hlt."

    invoke-static/range {v0 .. v6}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelLabels;->choose(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 140
    :pswitch_6b8
    move-object v0, p0

    const-string v5, "Mant\u00e9n pulsado para mover. Toca para ver opciones."

    const-string v6, "\u0423\u0434\u0435\u0440\u0436\u0438\u0432\u0430\u0439\u0442\u0435 \u0434\u043b\u044f \u043f\u0435\u0440\u0435\u043c\u0435\u0449\u0435\u043d\u0438\u044f. \u041d\u0430\u0436\u043c\u0438\u0442\u0435 \u0434\u043b\u044f \u043d\u0430\u0441\u0442\u0440\u043e\u0435\u043a."

    const-string v1, "Ta\u015f\u0131mak i\u00e7in bas\u0131l\u0131 tutun. Se\u00e7enekler i\u00e7in dokunun."

    const-string v2, "\u9577\u62bc\u3057\u3067\u79fb\u52d5\u3001\u30bf\u30c3\u30d7\u3067\u30aa\u30d7\u30b7\u30e7\u30f3\u3092\u8868\u793a\u3057\u307e\u3059\u3002"

    const-string v3, "\u0627\u0636\u063a\u0637 \u0645\u0637\u0648\u0644\u064b\u0627 \u0644\u0646\u0642\u0644 \u0627\u0644\u0645\u0631\u0628\u0639. \u0627\u0646\u0642\u0631 \u0644\u0639\u0631\u0636 \u0627\u0644\u062e\u064a\u0627\u0631\u0627\u062a."

    const-string v4, "Zum Verschieben gedr\u00fcckt halten. F\u00fcr Optionen antippen."

    invoke-static/range {v0 .. v6}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelLabels;->choose(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 138
    :pswitch_6ca
    move-object v0, p0

    const-string v5, "Suelta aqu\u00ed para crear un c\u00edrculo"

    const-string v6, "\u041f\u0435\u0440\u0435\u0442\u0430\u0449\u0438\u0442\u0435 \u0441\u044e\u0434\u0430 \u0434\u043b\u044f \u0441\u043e\u0437\u0434\u0430\u043d\u0438\u044f \u043a\u0440\u0443\u0433\u0430"

    const-string v1, "Daire i\u00e7in buraya b\u0131rak\u0131n"

    const-string v2, "\u3053\u3053\u306b\u30c9\u30ed\u30c3\u30d7\u3057\u3066\u5186\u5f62\u306b\u5909\u66f4"

    const-string v3, "\u0623\u0641\u0644\u062a \u0627\u0644\u0645\u0631\u0628\u0639 \u0647\u0646\u0627 \u0644\u064a\u0635\u0628\u062d \u062f\u0627\u0626\u0631\u0629"

    const-string v4, "F\u00fcr Kreisform hier ablegen"

    invoke-static/range {v0 .. v6}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelLabels;->choose(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 136
    :pswitch_6dc
    move-object v0, p0

    const-string v5, "Suelta aqu\u00ed para ampliar"

    const-string v6, "\u041f\u0435\u0440\u0435\u0442\u0430\u0449\u0438\u0442\u0435 \u0441\u044e\u0434\u0430 \u0434\u043b\u044f \u0443\u0432\u0435\u043b\u0438\u0447\u0435\u043d\u0438\u044f"

    const-string v1, "B\u00fcy\u00fctmek i\u00e7in buraya b\u0131rak\u0131n"

    const-string v2, "\u3053\u3053\u306b\u30c9\u30ed\u30c3\u30d7\u3057\u3066\u62e1\u5927"

    const-string v3, "\u0623\u0641\u0644\u062a \u0627\u0644\u0645\u0631\u0628\u0639 \u0647\u0646\u0627 \u0644\u062a\u0643\u0628\u064a\u0631\u0647"

    const-string v4, "Zum Vergr\u00f6\u00dfern hier ablegen"

    invoke-static/range {v0 .. v6}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelLabels;->choose(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 134
    :pswitch_6ee
    move-object v0, p0

    const-string v5, "arrastra para ordenar"

    const-string v6, "\u0442\u044f\u043d\u0438\u0442\u0435 \u0434\u043b\u044f \u0441\u043e\u0440\u0442\u0438\u0440\u043e\u0432\u043a\u0438"

    const-string v1, "s\u00fcr\u00fckleyip s\u0131rala"

    const-string v2, "\u30c9\u30e9\u30c3\u30b0\u3067\u4e26\u3079\u66ff\u3048"

    const-string v3, "\u0627\u0633\u062d\u0628 \u0644\u0644\u062a\u0631\u062a\u064a\u0628"

    const-string v4, "zum Sortieren ziehen"

    invoke-static/range {v0 .. v6}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelLabels;->choose(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 132
    :pswitch_700
    move-object v0, p0

    const-string v5, "C\u00edrculos"

    const-string v6, "\u041a\u0440\u0443\u0433\u0438"

    const-string v1, "Daireler"

    const-string v2, "\u5186\u5f62"

    const-string v3, "\u062f\u0648\u0627\u0626\u0631"

    const-string v4, "Kreise"

    invoke-static/range {v0 .. v6}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelLabels;->choose(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 130
    :pswitch_712
    move-object v0, p0

    const-string v5, "Grandes"

    const-string v6, "\u041a\u0440\u0443\u043f\u043d\u044b\u0435"

    const-string v1, "B\u00fcy\u00fck kutucuklar"

    const-string v2, "\u5927\u304d\u3044\u30bf\u30a4\u30eb"

    const-string v3, "\u0645\u0631\u0628\u0639\u0627\u062a \u0643\u0628\u064a\u0631\u0629"

    const-string v4, "Gro\u00dfe Kacheln"

    invoke-static/range {v0 .. v6}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelLabels;->choose(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 128
    :pswitch_724
    move-object v0, p0

    const-string v5, "Panel compacto, posici\u00f3n libre"

    const-string v6, "\u041a\u0440\u0430\u0442\u043a\u0430\u044f \u043f\u0430\u043d\u0435\u043b\u044c, \u0441\u0432\u043e\u0431\u043e\u0434\u043d\u043e\u0435 \u043c\u0435\u0441\u0442\u043e"

    const-string v1, "Dar panel, bo\u015f konum"

    const-string v2, "\u6298\u308a\u305f\u305f\u307f\u6642\u3001\u7a7a\u304d"

    const-string v3, "\u0627\u0644\u0644\u0648\u062d\u0629 \u0627\u0644\u0645\u0635\u063a\u0651\u0631\u0629\u060c \u0645\u0648\u0636\u0639 \u0641\u0627\u0631\u063a"

    const-string v4, "Kompakte Ansicht, freier Platz"

    invoke-static/range {v0 .. v6}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelLabels;->choose(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 126
    :pswitch_736
    move-object v0, p0

    const-string v5, "%1$s, panel compacto, posici\u00f3n %2$d"

    const-string v6, "%1$s, \u043a\u0440\u0430\u0442\u043a\u0430\u044f \u043f\u0430\u043d\u0435\u043b\u044c, \u043c\u0435\u0441\u0442\u043e %2$d"

    const-string v1, "%1$s, dar panel, %2$d. konum"

    const-string v2, "%1$s\u3001\u6298\u308a\u305f\u305f\u307f\u6642\u3001%2$d\u756a\u76ee"

    const-string v3, "%1$s\u060c \u0627\u0644\u0644\u0648\u062d\u0629 \u0627\u0644\u0645\u0635\u063a\u0651\u0631\u0629\u060c \u0627\u0644\u0645\u0648\u0636\u0639 %2$d"

    const-string v4, "%1$s, kompakte Ansicht, Platz %2$d"

    invoke-static/range {v0 .. v6}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelLabels;->choose(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 124
    :pswitch_748
    move-object v0, p0

    const-string v5, "M\u00e1s filas"

    const-string v6, "\u0411\u043e\u043b\u044c\u0448\u0435 \u0440\u044f\u0434\u043e\u0432"

    const-string v1, "Daha \u00e7ok sat\u0131r"

    const-string v2, "\u884c\u3092\u5897\u3084\u3059"

    const-string v3, "\u0632\u064a\u0627\u062f\u0629 \u0627\u0644\u0635\u0641\u0648\u0641"

    const-string v4, "Mehr Zeilen"

    invoke-static/range {v0 .. v6}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelLabels;->choose(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 122
    :pswitch_75a
    move-object v0, p0

    const-string v5, "Menos filas"

    const-string v6, "\u041c\u0435\u043d\u044c\u0448\u0435 \u0440\u044f\u0434\u043e\u0432"

    const-string v1, "Daha az sat\u0131r"

    const-string v2, "\u884c\u3092\u6e1b\u3089\u3059"

    const-string v3, "\u062a\u0642\u0644\u064a\u0644 \u0627\u0644\u0635\u0641\u0648\u0641"

    const-string v4, "Weniger Zeilen"

    invoke-static/range {v0 .. v6}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelLabels;->choose(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 120
    :pswitch_76c
    move-object v0, p0

    const-string v5, "M\u00e1s botones por fila"

    const-string v6, "\u0411\u043e\u043b\u044c\u0448\u0435 \u043f\u043b\u0438\u0442\u043e\u043a \u0432 \u0440\u044f\u0434\u0443"

    const-string v1, "Sat\u0131rda daha \u00e7ok kutucuk"

    const-string v2, "\u5404\u884c\u306e\u30bf\u30a4\u30eb\u3092\u5897\u3084\u3059"

    const-string v3, "\u0632\u064a\u0627\u062f\u0629 \u0645\u0631\u0628\u0639\u0627\u062a \u0627\u0644\u0635\u0641"

    const-string v4, "Mehr Kacheln pro Zeile"

    invoke-static/range {v0 .. v6}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelLabels;->choose(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 118
    :pswitch_77e
    move-object v0, p0

    const-string v5, "Menos botones por fila"

    const-string v6, "\u041c\u0435\u043d\u044c\u0448\u0435 \u043f\u043b\u0438\u0442\u043e\u043a \u0432 \u0440\u044f\u0434\u0443"

    const-string v1, "Sat\u0131rda daha az kutucuk"

    const-string v2, "\u5404\u884c\u306e\u30bf\u30a4\u30eb\u3092\u6e1b\u3089\u3059"

    const-string v3, "\u062a\u0642\u0644\u064a\u0644 \u0645\u0631\u0628\u0639\u0627\u062a \u0627\u0644\u0635\u0641"

    const-string v4, "Weniger Kacheln pro Zeile"

    invoke-static/range {v0 .. v6}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelLabels;->choose(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 116
    :pswitch_790
    move-object v0, p0

    const-string v5, "Filas"

    const-string v6, "\u0420\u044f\u0434\u044b"

    const-string v1, "Sat\u0131r"

    const-string v2, "\u884c\u6570"

    const-string v3, "\u0627\u0644\u0635\u0641\u0648\u0641"

    const-string v4, "Zeilen"

    invoke-static/range {v0 .. v6}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelLabels;->choose(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 114
    :pswitch_7a2
    move-object v0, p0

    const-string v5, "Por fila"

    const-string v6, "\u0412 \u0440\u044f\u0434\u0443"

    const-string v1, "S\u0131rada"

    const-string v2, "\u5404\u884c"

    const-string v3, "\u0644\u0643\u0644 \u0635\u0641"

    const-string v4, "Pro Zeile"

    invoke-static/range {v0 .. v6}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelLabels;->choose(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 112
    :pswitch_7b4
    move-object v0, p0

    const-string v5, "panel lleno"

    const-string v6, "\u043d\u0435\u0442 \u043c\u0435\u0441\u0442\u0430 \u043d\u0430 \u043f\u0430\u043d\u0435\u043b\u0438"

    const-string v1, "panelde yer yok"

    const-string v2, "\u7a7a\u304d\u304c\u3042\u308a\u307e\u305b\u3093"

    const-string v3, "\u0644\u0627 \u062a\u0648\u062c\u062f \u0645\u0633\u0627\u062d\u0629 \u0641\u064a \u0627\u0644\u0644\u0648\u062d\u0629"

    const-string v4, "kein Platz im Panel"

    invoke-static/range {v0 .. v6}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelLabels;->choose(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 110
    :pswitch_7c6
    move-object v0, p0

    const-string v5, "Son los primeros botones del panel ampliado. A\u00f1ade, mueve o quita uno para personalizar este panel."

    const-string v6, "\u042d\u0442\u043e \u043f\u0435\u0440\u0432\u044b\u0435 \u043f\u043b\u0438\u0442\u043a\u0438 \u043f\u043e\u043b\u043d\u043e\u0439 \u043f\u0430\u043d\u0435\u043b\u0438. \u0414\u043e\u0431\u0430\u0432\u044c\u0442\u0435, \u043f\u0435\u0440\u0435\u043c\u0435\u0441\u0442\u0438\u0442\u0435 \u0438\u043b\u0438 \u0443\u0434\u0430\u043b\u0438\u0442\u0435 \u043f\u043b\u0438\u0442\u043a\u0443, \u0447\u0442\u043e\u0431\u044b \u043d\u0430\u0441\u0442\u0440\u043e\u0438\u0442\u044c \u044d\u0442\u0443 \u043f\u0430\u043d\u0435\u043b\u044c \u043e\u0442\u0434\u0435\u043b\u044c\u043d\u043e."

    const-string v1, "Bunlar geni\u015f panelin ilk kutucuklar\u0131d\u0131r. Bu paneli \u00f6zelle\u015ftirmek i\u00e7in bir kutucuk ekleyin, ta\u015f\u0131y\u0131n veya kald\u0131r\u0131n."

    const-string v2, "\u5c55\u958b\u6642\u306e\u5148\u982d\u306e\u30bf\u30a4\u30eb\u3067\u3059\u3002\u8ffd\u52a0\u3001\u79fb\u52d5\u3001\u524a\u9664\u3059\u308b\u3068\u3001\u3053\u306e\u30d1\u30cd\u30eb\u5c02\u7528\u306e\u914d\u7f6e\u306b\u306a\u308a\u307e\u3059\u3002"

    const-string v3, "\u0647\u0630\u0647 \u0623\u0648\u0644 \u0645\u0631\u0628\u0639\u0627\u062a \u0627\u0644\u0644\u0648\u062d\u0629 \u0627\u0644\u0645\u0648\u0633\u0651\u0639\u0629. \u0623\u0636\u0641 \u0645\u0631\u0628\u0639\u064b\u0627 \u0623\u0648 \u0627\u0646\u0642\u0644\u0647 \u0623\u0648 \u0623\u0632\u0644\u0647 \u0644\u062a\u062e\u0635\u064a\u0635 \u0647\u0630\u0647 \u0627\u0644\u0644\u0648\u062d\u0629."

    const-string v4, "Dies sind die ersten Kacheln der erweiterten Ansicht. F\u00fcge eine Kachel hinzu, verschiebe oder entferne sie f\u00fcr eine eigene Belegung."

    invoke-static/range {v0 .. v6}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelLabels;->choose(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 108
    :pswitch_7d8
    move-object v0, p0

    const-string v5, "Igual que ampliado"

    const-string v6, "\u041a\u0430\u043a \u0432 \u043f\u043e\u043b\u043d\u043e\u0439"

    const-string v1, "Geni\u015f paneli izle"

    const-string v2, "\u5c55\u958b\u6642\u3068\u9023\u52d5"

    const-string v3, "\u0627\u062a\u0628\u0627\u0639 \u0627\u0644\u0644\u0648\u062d\u0629 \u0627\u0644\u0645\u0648\u0633\u0651\u0639\u0629"

    const-string v4, "Wie erweitert"

    invoke-static/range {v0 .. v6}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelLabels;->choose(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 106
    :pswitch_7ea
    move-object v0, p0

    const-string v5, "Botones"

    const-string v6, "\u041f\u043b\u0438\u0442\u043a\u0438"

    const-string v1, "Kutucuklar"

    const-string v2, "\u30bf\u30a4\u30eb"

    const-string v3, "\u0627\u0644\u0645\u0631\u0628\u0639\u0627\u062a"

    const-string v4, "Kacheln"

    invoke-static/range {v0 .. v6}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelLabels;->choose(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 104
    :pswitch_7fc
    move-object v0, p0

    const-string v5, "Compacto"

    const-string v6, "\u041a\u0440\u0430\u0442\u043a\u0430\u044f"

    const-string v1, "Dar"

    const-string v2, "\u6298\u308a\u305f\u305f\u307f\u6642"

    const-string v3, "\u0645\u0635\u063a\u0651\u0631"

    const-string v4, "Kompakt"

    invoke-static/range {v0 .. v6}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelLabels;->choose(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 102
    :pswitch_80e
    move-object v0, p0

    const-string v5, "Ampliado"

    const-string v6, "\u041f\u043e\u043b\u043d\u0430\u044f"

    const-string v1, "Geni\u015f"

    const-string v2, "\u5c55\u958b\u6642"

    const-string v3, "\u0645\u0648\u0633\u0651\u0639"

    const-string v4, "Erweitert"

    invoke-static/range {v0 .. v6}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelLabels;->choose(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 100
    :pswitch_820
    move-object v0, p0

    const-string v5, "Hecho"

    const-string v6, "\u0413\u043e\u0442\u043e\u0432\u043e"

    const-string v1, "Bitti"

    const-string v2, "\u5b8c\u4e86"

    const-string v3, "\u062a\u0645"

    const-string v4, "Fertig"

    invoke-static/range {v0 .. v6}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelLabels;->choose(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 98
    :pswitch_832
    move-object v0, p0

    const-string v5, "Toca para editar los botones"

    const-string v6, "\u041d\u0430\u0436\u043c\u0438\u0442\u0435 \u0434\u043b\u044f \u0438\u0437\u043c\u0435\u043d\u0435\u043d\u0438\u044f \u043f\u043b\u0438\u0442\u043e\u043a"

    const-string v1, "Kutucuklar\u0131 d\u00fczenlemek i\u00e7in dokunun"

    const-string v2, "\u30bf\u30c3\u30d7\u3057\u3066\u30bf\u30a4\u30eb\u3092\u7de8\u96c6"

    const-string v3, "\u0627\u0646\u0642\u0631 \u0644\u062a\u0639\u062f\u064a\u0644 \u0627\u0644\u0645\u0631\u0628\u0639\u0627\u062a"

    const-string v4, "Zum Bearbeiten der Kacheln tippen"

    invoke-static/range {v0 .. v6}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelLabels;->choose(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 96
    :pswitch_844
    move-object v0, p0

    const-string v5, "Uni\u00f3n %1$s, vac\u00eda"

    const-string v6, "\u0421\u043e\u0435\u0434\u0438\u043d\u0435\u043d\u0438\u0435 %1$s, \u043f\u0443\u0441\u0442\u043e"

    const-string v1, "Ba\u011flant\u0131 %1$s, bo\u015f"

    const-string v2, "\u63a5\u7d9a\u4f4d\u7f6e%1$s\u3001\u7a7a\u304d"

    const-string v3, "\u0646\u0642\u0637\u0629 \u0627\u0644\u0631\u0628\u0637 %1$s\u060c \u0641\u0627\u0631\u063a\u0629"

    const-string v4, "Verbindung %1$s, leer"

    invoke-static/range {v0 .. v6}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelLabels;->choose(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 94
    :pswitch_856
    move-object v0, p0

    const-string v5, "%1$s, uni\u00f3n %2$s"

    const-string v6, "%1$s, \u0441\u043e\u0435\u0434\u0438\u043d\u0435\u043d\u0438\u0435 %2$s"

    const-string v1, "%1$s, ba\u011flant\u0131 %2$s"

    const-string v2, "%1$s\u3001\u63a5\u7d9a\u4f4d\u7f6e%2$s"

    const-string v3, "%1$s\u060c \u0646\u0642\u0637\u0629 \u0627\u0644\u0631\u0628\u0637 %2$s"

    const-string v4, "%1$s, Verbindung %2$s"

    invoke-static/range {v0 .. v6}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelLabels;->choose(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 92
    :pswitch_868
    move-object v0, p0

    const-string v5, "Pesta\u00f1a"

    const-string v6, "\u0412\u043a\u043b\u0430\u0434\u043a\u0430"

    const-string v1, "Sekme"

    const-string v2, "\u30bf\u30d6"

    const-string v3, "\u0639\u0644\u0627\u0645\u0629 \u062a\u0628\u0648\u064a\u0628"

    const-string v4, "Tab"

    invoke-static/range {v0 .. v6}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelLabels;->choose(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 90
    :pswitch_87a
    move-object v0, p0

    const-string v5, "P\u00e1gina derecha"

    const-string v6, "\u0421\u0442\u0440\u0430\u043d\u0438\u0446\u0430 \u0441\u043f\u0440\u0430\u0432\u0430"

    const-string v1, "Sa\u011fdaki sayfa"

    const-string v2, "\u53f3\u306e\u30da\u30fc\u30b8"

    const-string v3, "\u0627\u0644\u0635\u0641\u062d\u0629 \u0627\u0644\u064a\u0645\u0646\u0649"

    const-string v4, "Seite rechts"

    invoke-static/range {v0 .. v6}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelLabels;->choose(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 88
    :pswitch_88c
    move-object v0, p0

    const-string v5, "P\u00e1gina izquierda"

    const-string v6, "\u0421\u0442\u0440\u0430\u043d\u0438\u0446\u0430 \u0441\u043b\u0435\u0432\u0430"

    const-string v1, "Soldaki sayfa"

    const-string v2, "\u5de6\u306e\u30da\u30fc\u30b8"

    const-string v3, "\u0627\u0644\u0635\u0641\u062d\u0629 \u0627\u0644\u064a\u0633\u0631\u0649"

    const-string v4, "Seite links"

    invoke-static/range {v0 .. v6}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelLabels;->choose(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 86
    :pswitch_89e
    move-object v0, p0

    const-string v5, "P\u00e1gina %1$s de %2$s"

    const-string v6, "\u0421\u0442\u0440\u0430\u043d\u0438\u0446\u0430 %1$s \u0438\u0437 %2$s"

    const-string v1, "%2$s sayfadan %1$s. sayfa"

    const-string v2, "\u5168%2$s\u30da\u30fc\u30b8\u4e2d%1$s\u30da\u30fc\u30b8\u76ee"

    const-string v3, "\u0627\u0644\u0635\u0641\u062d\u0629 %1$s \u0645\u0646 %2$s"

    const-string v4, "Seite %1$s von %2$s"

    invoke-static/range {v0 .. v6}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelLabels;->choose(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 84
    :pswitch_8b0
    move-object v0, p0

    const-string v5, "Ajustes r\u00e1pidos, p\u00e1gina %1$s de %2$s"

    const-string v6, "\u041f\u043b\u0438\u0442\u043a\u0438 \u0431\u044b\u0441\u0442\u0440\u044b\u0445 \u043d\u0430\u0441\u0442\u0440\u043e\u0435\u043a, \u0441\u0442\u0440\u0430\u043d\u0438\u0446\u0430 %1$s \u0438\u0437 %2$s"

    const-string v1, "H\u0131zl\u0131 ayar kutucuklar\u0131, %2$s sayfadan %1$s. sayfa"

    const-string v2, "\u30af\u30a4\u30c3\u30af\u8a2d\u5b9a\u30bf\u30a4\u30eb\u3001\u5168%2$s\u30da\u30fc\u30b8\u4e2d%1$s\u30da\u30fc\u30b8\u76ee"

    const-string v3, "\u0645\u0631\u0628\u0639\u0627\u062a \u0627\u0644\u0625\u0639\u062f\u0627\u062f\u0627\u062a \u0627\u0644\u0633\u0631\u064a\u0639\u0629\u060c \u0627\u0644\u0635\u0641\u062d\u0629 %1$s \u0645\u0646 %2$s"

    const-string v4, "Schnelleinstellungen, Seite %1$s von %2$s"

    invoke-static/range {v0 .. v6}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelLabels;->choose(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 82
    :pswitch_8c2
    move-object v0, p0

    const-string v5, "P\u00e1gina de notas"

    const-string v6, "\u0421\u0442\u0440\u0430\u043d\u0438\u0446\u0430 \u0437\u0430\u043c\u0435\u0442\u043e\u043a"

    const-string v1, "Notlar sayfas\u0131"

    const-string v2, "\u30e1\u30e2\u30da\u30fc\u30b8"

    const-string v3, "\u0635\u0641\u062d\u0629 \u0627\u0644\u0645\u0644\u0627\u062d\u0638\u0627\u062a"

    const-string v4, "Notizseite"

    invoke-static/range {v0 .. v6}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelLabels;->choose(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 80
    :pswitch_8d4
    move-object v0, p0

    const-string v5, "Color %1$s"

    const-string v6, "\u0426\u0432\u0435\u0442 %1$s"

    const-string v1, "Renk %1$s"

    const-string v2, "\u8272 %1$s"

    const-string v3, "\u0627\u0644\u0644\u0648\u0646 %1$s"

    const-string v4, "Farbe %1$s"

    invoke-static/range {v0 .. v6}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelLabels;->choose(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 78
    :pswitch_8e6
    move-object v0, p0

    const-string v5, "Has alcanzado el l\u00edmite de %1$s notas."

    const-string v6, "\u0414\u043e\u0441\u0442\u0438\u0433\u043d\u0443\u0442 \u043f\u0440\u0435\u0434\u0435\u043b \u0437\u0430\u043c\u0435\u0442\u043e\u043a (%1$s)."

    const-string v1, "%1$s not s\u0131n\u0131r\u0131na ula\u015f\u0131ld\u0131."

    const-string v2, "\u30e1\u30e2\u306e\u4e0a\u9650\uff08%1$s\u4ef6\uff09\u306b\u9054\u3057\u307e\u3057\u305f\u3002"

    const-string v3, "\u0628\u0644\u063a\u062a \u0627\u0644\u062d\u062f \u0627\u0644\u0623\u0642\u0635\u0649 \u0644\u0644\u0645\u0644\u0627\u062d\u0638\u0627\u062a (%1$s)."

    const-string v4, "H\u00f6chstzahl von %1$s Notizen erreicht."

    invoke-static/range {v0 .. v6}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelLabels;->choose(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 76
    :pswitch_8f8
    move-object v0, p0

    const-string v5, "Se elimin\u00f3 \u00ab%1$s\u00bb"

    const-string v6, "\u0423\u0434\u0430\u043b\u0435\u043d\u043e \u00ab%1$s\u00bb"

    const-string v1, "\u201c%1$s\u201d kald\u0131r\u0131ld\u0131"

    const-string v2, "\u300c%1$s\u300d\u3092\u524a\u9664\u3057\u307e\u3057\u305f"

    const-string v3, "\u062a\u0645 \u062d\u0630\u0641 \u00ab%1$s\u00bb"

    const-string v4, "\u201e%1$s\u201c entfernt"

    invoke-static/range {v0 .. v6}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelLabels;->choose(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 74
    :pswitch_90a
    move-object v0, p0

    const-string v5, "Sin color"

    const-string v6, "\u0411\u0435\u0437 \u0446\u0432\u0435\u0442\u0430"

    const-string v1, "Renksiz"

    const-string v2, "\u8272\u306a\u3057"

    const-string v3, "\u0628\u062f\u0648\u0646 \u0644\u0648\u0646"

    const-string v4, "Keine Farbe"

    invoke-static/range {v0 .. v6}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelLabels;->choose(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 72
    :pswitch_91c
    move-object v0, p0

    const-string v5, "No se pudo guardar. Int\u00e9ntalo otra vez."

    const-string v6, "\u041d\u0435 \u0443\u0434\u0430\u043b\u043e\u0441\u044c \u0441\u043e\u0445\u0440\u0430\u043d\u0438\u0442\u044c. \u041f\u043e\u0432\u0442\u043e\u0440\u0438\u0442\u0435 \u043f\u043e\u043f\u044b\u0442\u043a\u0443."

    const-string v1, "Kaydedilemedi. Tekrar deneyin."

    const-string v2, "\u4fdd\u5b58\u3067\u304d\u307e\u305b\u3093\u3067\u3057\u305f\u3002\u3082\u3046\u4e00\u5ea6\u304a\u8a66\u3057\u304f\u3060\u3055\u3044\u3002"

    const-string v3, "\u062a\u0639\u0630\u0631 \u0627\u0644\u062d\u0641\u0638. \u062d\u0627\u0648\u0644 \u0645\u062c\u062f\u062f\u064b\u0627."

    const-string v4, "Speichern fehlgeschlagen. Erneut versuchen."

    invoke-static/range {v0 .. v6}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelLabels;->choose(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 70
    :pswitch_92e
    move-object v0, p0

    const-string v5, "\u2713  Hecho"

    const-string v6, "\u2713  \u0413\u043e\u0442\u043e\u0432\u043e"

    const-string v1, "\u2713  Bitti"

    const-string v2, "\u2713  \u5b8c\u4e86"

    const-string v3, "\u2713  \u062a\u0645"

    const-string v4, "\u2713  Fertig"

    invoke-static/range {v0 .. v6}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelLabels;->choose(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 68
    :pswitch_940
    move-object v0, p0

    const-string v5, "Mantener arriba"

    const-string v6, "\u0417\u0430\u043a\u0440\u0435\u043f\u0438\u0442\u044c \u0432\u0432\u0435\u0440\u0445\u0443"

    const-string v1, "En \u00fcstte tut"

    const-string v2, "\u4e0a\u90e8\u306b\u56fa\u5b9a"

    const-string v3, "\u0625\u0628\u0642\u0627\u0621 \u0641\u064a \u0627\u0644\u0623\u0639\u0644\u0649"

    const-string v4, "Oben anheften"

    invoke-static/range {v0 .. v6}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelLabels;->choose(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 66
    :pswitch_952
    move-object v0, p0

    const-string v5, "Color"

    const-string v6, "\u0426\u0432\u0435\u0442"

    const-string v1, "Renk"

    const-string v2, "\u8272"

    const-string v3, "\u0627\u0644\u0644\u0648\u0646"

    const-string v4, "Farbe"

    invoke-static/range {v0 .. v6}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelLabels;->choose(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 64
    :pswitch_964
    move-object v0, p0

    const-string v5, "Dejar de editar"

    const-string v6, "\u0417\u0430\u0432\u0435\u0440\u0448\u0438\u0442\u044c \u0440\u0435\u0434\u0430\u043a\u0442\u0438\u0440\u043e\u0432\u0430\u043d\u0438\u0435"

    const-string v1, "D\u00fczenlemeyi durdur"

    const-string v2, "\u7de8\u96c6\u3092\u7d42\u4e86"

    const-string v3, "\u0625\u0646\u0647\u0627\u0621 \u0627\u0644\u062a\u0639\u062f\u064a\u0644"

    const-string v4, "Bearbeitung beenden"

    invoke-static/range {v0 .. v6}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelLabels;->choose(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 62
    :pswitch_976
    move-object v0, p0

    const-string v5, "Elemento de la lista"

    const-string v6, "\u041f\u0443\u043d\u043a\u0442 \u0441\u043f\u0438\u0441\u043a\u0430"

    const-string v1, "Liste \u00f6\u011fesi"

    const-string v2, "\u30c1\u30a7\u30c3\u30af\u9805\u76ee"

    const-string v3, "\u0639\u0646\u0635\u0631 \u0642\u0627\u0626\u0645\u0629 \u0627\u0644\u062a\u062d\u0642\u0642"

    const-string v4, "Listeneintrag"

    invoke-static/range {v0 .. v6}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelLabels;->choose(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 60
    :pswitch_988
    move-object v0, p0

    const-string v5, "Fija una nota\u2026"

    const-string v6, "\u0417\u0430\u043a\u0440\u0435\u043f\u0438\u0442\u0435 \u0437\u0430\u043c\u0435\u0442\u043a\u0443\u2026"

    const-string v1, "Bir \u015fey sabitleyin\u2026"

    const-string v2, "\u30e1\u30e2\u3092\u56fa\u5b9a\u2026"

    const-string v3, "\u062b\u0628\u0651\u062a \u0645\u0644\u0627\u062d\u0638\u0629\u2026"

    const-string v4, "Etwas anheften\u2026"

    invoke-static/range {v0 .. v6}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelLabels;->choose(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 58
    :pswitch_99a
    move-object v0, p0

    const-string v5, "Desbloquea para leer"

    const-string v6, "\u0420\u0430\u0437\u0431\u043b\u043e\u043a\u0438\u0440\u0443\u0439\u0442\u0435 \u0434\u043b\u044f \u0447\u0442\u0435\u043d\u0438\u044f"

    const-string v1, "Okumak i\u00e7in kilidi a\u00e7\u0131n"

    const-string v2, "\u30ed\u30c3\u30af\u3092\u89e3\u9664\u3057\u3066\u8868\u793a"

    const-string v3, "\u0627\u0641\u062a\u062d \u0627\u0644\u0642\u0641\u0644 \u0644\u0644\u0642\u0631\u0627\u0621\u0629"

    const-string v4, "Zum Lesen entsperren"

    invoke-static/range {v0 .. v6}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelLabels;->choose(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 56
    :pswitch_9ac
    move-object v0, p0

    const-string v5, "Deshacer"

    const-string v6, "\u041e\u0442\u043c\u0435\u043d\u0438\u0442\u044c"

    const-string v1, "Geri al"

    const-string v2, "\u5143\u306b\u623b\u3059"

    const-string v3, "\u062a\u0631\u0627\u062c\u0639"

    const-string v4, "R\u00fcckg\u00e4ngig"

    invoke-static/range {v0 .. v6}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelLabels;->choose(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 54
    :pswitch_9be
    move-object v0, p0

    const-string v5, "Cerrar"

    const-string v6, "\u0417\u0430\u043a\u0440\u044b\u0442\u044c"

    const-string v1, "Kapat"

    const-string v2, "\u9589\u3058\u308b"

    const-string v3, "\u0625\u063a\u0644\u0627\u0642"

    const-string v4, "Schlie\u00dfen"

    invoke-static/range {v0 .. v6}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelLabels;->choose(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 52
    :pswitch_9d0
    move-object v0, p0

    const-string v5, "Portapapeles"

    const-string v6, "\u0411\u0443\u0444\u0435\u0440 \u043e\u0431\u043c\u0435\u043d\u0430"

    const-string v1, "Pano"

    const-string v2, "\u30af\u30ea\u30c3\u30d7\u30dc\u30fc\u30c9"

    const-string v3, "\u0627\u0644\u062d\u0627\u0641\u0638\u0629"

    const-string v4, "Zwischenablage"

    invoke-static/range {v0 .. v6}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelLabels;->choose(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 50
    :pswitch_9e2
    move-object v0, p0

    const-string v5, "Nota, desbloquea para leer"

    const-string v6, "\u0417\u0430\u043c\u0435\u0442\u043a\u0430, \u0440\u0430\u0437\u0431\u043b\u043e\u043a\u0438\u0440\u0443\u0439\u0442\u0435 \u0434\u043b\u044f \u0447\u0442\u0435\u043d\u0438\u044f"

    const-string v1, "Not, okumak i\u00e7in kilidi a\u00e7\u0131n"

    const-string v2, "\u30e1\u30e2\u3001\u30ed\u30c3\u30af\u3092\u89e3\u9664\u3057\u3066\u8868\u793a"

    const-string v3, "\u0645\u0644\u0627\u062d\u0638\u0629\u060c \u0627\u0641\u062a\u062d \u0627\u0644\u0642\u0641\u0644 \u0644\u0644\u0642\u0631\u0627\u0621\u0629"

    const-string v4, "Notiz, zum Lesen entsperren"

    invoke-static/range {v0 .. v6}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelLabels;->choose(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 48
    :pswitch_9f4
    move-object v0, p0

    const-string v5, "Eliminar"

    const-string v6, "\u0423\u0434\u0430\u043b\u0438\u0442\u044c"

    const-string v1, "Sil"

    const-string v2, "\u524a\u9664"

    const-string v3, "\u062d\u0630\u0641"

    const-string v4, "L\u00f6schen"

    invoke-static/range {v0 .. v6}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelLabels;->choose(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 46
    :pswitch_a06
    move-object v0, p0

    const-string v5, "Mostrar al bloquear"

    const-string v6, "\u041f\u043e\u043a\u0430\u0437\u0430\u0442\u044c \u043f\u0440\u0438 \u0431\u043b\u043e\u043a\u0438\u0440\u043e\u0432\u043a\u0435"

    const-string v1, "Kilitliyken g\u00f6ster"

    const-string v2, "\u30ed\u30c3\u30af\u6642\u306b\u8868\u793a"

    const-string v3, "\u0639\u0631\u0636 \u0639\u0646\u062f \u0627\u0644\u0642\u0641\u0644"

    const-string v4, "Gesperrt anzeigen"

    invoke-static/range {v0 .. v6}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelLabels;->choose(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 44
    :pswitch_a18
    move-object v0, p0

    const-string v5, "Ocultar al bloquear"

    const-string v6, "\u0421\u043a\u0440\u044b\u0442\u044c \u043f\u0440\u0438 \u0431\u043b\u043e\u043a\u0438\u0440\u043e\u0432\u043a\u0435"

    const-string v1, "Kilitliyken gizle"

    const-string v2, "\u30ed\u30c3\u30af\u6642\u306b\u96a0\u3059"

    const-string v3, "\u0625\u062e\u0641\u0627\u0621 \u0639\u0646\u062f \u0627\u0644\u0642\u0641\u0644"

    const-string v4, "Gesperrt ausblenden"

    invoke-static/range {v0 .. v6}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelLabels;->choose(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 42
    :pswitch_a2a
    move-object v0, p0

    const-string v5, "Compartir"

    const-string v6, "\u041f\u043e\u0434\u0435\u043b\u0438\u0442\u044c\u0441\u044f"

    const-string v1, "Payla\u015f"

    const-string v2, "\u5171\u6709"

    const-string v3, "\u0645\u0634\u0627\u0631\u0643\u0629"

    const-string v4, "Teilen"

    invoke-static/range {v0 .. v6}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelLabels;->choose(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 40
    :pswitch_a3c
    move-object v0, p0

    const-string v5, "Copiar"

    const-string v6, "\u041a\u043e\u043f\u0438\u0440\u043e\u0432\u0430\u0442\u044c"

    const-string v1, "Kopyala"

    const-string v2, "\u30b3\u30d4\u30fc"

    const-string v3, "\u0646\u0633\u062e"

    const-string v4, "Kopieren"

    invoke-static/range {v0 .. v6}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelLabels;->choose(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 38
    :pswitch_a4e
    move-object v0, p0

    const-string v5, "Fijar"

    const-string v6, "\u0417\u0430\u043a\u0440\u0435\u043f\u0438\u0442\u044c"

    const-string v1, "Sabitle"

    const-string v2, "\u56fa\u5b9a"

    const-string v3, "\u062a\u062b\u0628\u064a\u062a"

    const-string v4, "Anheften"

    invoke-static/range {v0 .. v6}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelLabels;->choose(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 36
    :pswitch_a60
    move-object v0, p0

    const-string v5, "Desfijar"

    const-string v6, "\u041e\u0442\u043a\u0440\u0435\u043f\u0438\u0442\u044c"

    const-string v1, "Kald\u0131r"

    const-string v2, "\u56fa\u5b9a\u89e3\u9664"

    const-string v3, "\u0625\u0644\u063a\u0627\u0621 \u0627\u0644\u062a\u062b\u0628\u064a\u062a"

    const-string v4, "L\u00f6sen"

    invoke-static/range {v0 .. v6}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelLabels;->choose(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 34
    :pswitch_a72
    move-object v0, p0

    const-string v5, "Marcar"

    const-string v6, "\u041e\u0442\u043c\u0435\u0442\u0438\u0442\u044c"

    const-string v1, "\u0130\u015faretle"

    const-string v2, "\u30c1\u30a7\u30c3\u30af"

    const-string v3, "\u062a\u062d\u062f\u064a\u062f"

    const-string v4, "Abhaken"

    invoke-static/range {v0 .. v6}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelLabels;->choose(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 32
    :pswitch_a84
    move-object v0, p0

    const-string v5, "Copiado"

    const-string v6, "\u0421\u043a\u043e\u043f\u0438\u0440\u043e\u0432\u0430\u043d\u043e"

    const-string v1, "Kopyaland\u0131"

    const-string v2, "\u30b3\u30d4\u30fc\u3057\u307e\u3057\u305f"

    const-string v3, "\u062a\u0645 \u0627\u0644\u0646\u0633\u062e"

    const-string v4, "Kopiert"

    invoke-static/range {v0 .. v6}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelLabels;->choose(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 30
    :pswitch_a96
    move-object v0, p0

    const-string v5, "Fijada"

    const-string v6, "\u0417\u0430\u043a\u0440\u0435\u043f\u043b\u0435\u043d\u043e"

    const-string v1, "Sabitlendi"

    const-string v2, "\u56fa\u5b9a\u6e08\u307f"

    const-string v3, "\u0645\u062b\u0628\u062a\u0629"

    const-string v4, "Angeheftet"

    invoke-static/range {v0 .. v6}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelLabels;->choose(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 28
    :pswitch_aa8
    move-object v0, p0

    const-string v5, "Visible en la pantalla de bloqueo"

    const-string v6, "\u0412\u0438\u0434\u043d\u043e \u043d\u0430 \u044d\u043a\u0440\u0430\u043d\u0435 \u0431\u043b\u043e\u043a\u0438\u0440\u043e\u0432\u043a\u0438"

    const-string v1, "Kilit ekran\u0131nda okunabilir"

    const-string v2, "\u30ed\u30c3\u30af\u753b\u9762\u3067\u8868\u793a"

    const-string v3, "\u064a\u0645\u0643\u0646 \u0642\u0631\u0627\u0621\u062a\u0647\u0627 \u0639\u0644\u0649 \u0634\u0627\u0634\u0629 \u0627\u0644\u0642\u0641\u0644"

    const-string v4, "Auf Sperrbildschirm lesbar"

    invoke-static/range {v0 .. v6}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelLabels;->choose(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 26
    :pswitch_aba
    move-object v0, p0

    const-string v5, "Fijada \u00b7 Desbloquea para leer"

    const-string v6, "\u0417\u0430\u043a\u0440\u0435\u043f\u043b\u0435\u043d\u043e \u00b7 \u0420\u0430\u0437\u0431\u043b\u043e\u043a\u0438\u0440\u0443\u0439\u0442\u0435 \u0434\u043b\u044f \u0447\u0442\u0435\u043d\u0438\u044f"

    const-string v1, "Sabitlendi \u00b7 okumak i\u00e7in kilidi a\u00e7\u0131n"

    const-string v2, "\u56fa\u5b9a\u6e08\u307f \u00b7 \u30ed\u30c3\u30af\u3092\u89e3\u9664\u3057\u3066\u8868\u793a"

    const-string v3, "\u0645\u062b\u0628\u062a\u0629 \u00b7 \u0627\u0641\u062a\u062d \u0627\u0644\u0642\u0641\u0644 \u0644\u0644\u0642\u0631\u0627\u0621\u0629"

    const-string v4, "Angeheftet \u00b7 Zum Lesen entsperren"

    invoke-static/range {v0 .. v6}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelLabels;->choose(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 19
    :pswitch_acc
    move-object v0, p0

    const-string v5, "Las notas antiguas se guardan aparte si no podemos verificar a qui\u00e9n pertenecen."

    const-string v6, "\u0421\u0442\u0430\u0440\u044b\u0435 \u0437\u0430\u043c\u0435\u0442\u043a\u0438 \u0445\u0440\u0430\u043d\u044f\u0442\u0441\u044f \u043e\u0442\u0434\u0435\u043b\u044c\u043d\u043e, \u0435\u0441\u043b\u0438 \u043d\u0435 \u0443\u0434\u0430\u043b\u043e\u0441\u044c \u043f\u043e\u0434\u0442\u0432\u0435\u0440\u0434\u0438\u0442\u044c, \u043a\u043e\u043c\u0443 \u043e\u043d\u0438 \u043f\u0440\u0438\u043d\u0430\u0434\u043b\u0435\u0436\u0430\u0442."

    const-string v1, "Kime ait oldu\u011fu do\u011frulanamayan eski notlar ayr\u0131 tutulur."

    const-string v2, "\u6240\u6709\u8005\u3092\u78ba\u8a8d\u3067\u304d\u306a\u3044\u4ee5\u524d\u306e\u30e1\u30e2\u306f\u3001\u5225\u306b\u4fdd\u7ba1\u3055\u308c\u307e\u3059\u3002"

    const-string v3, "\u062a\u064f\u062d\u0641\u0638 \u0627\u0644\u0645\u0644\u0627\u062d\u0638\u0627\u062a \u0627\u0644\u0642\u062f\u064a\u0645\u0629 \u0628\u0634\u0643\u0644 \u0645\u0646\u0641\u0635\u0644 \u0625\u0630\u0627 \u062a\u0639\u0630\u0651\u0631 \u0627\u0644\u062a\u062d\u0642\u0642 \u0645\u0646 \u0645\u0627\u0644\u0643\u0647\u0627."

    const-string v4, "\u00c4ltere Notizen bleiben getrennt, wenn ihre Zuordnung unklar ist."

    invoke-static/range {v0 .. v6}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelLabels;->choose(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 17
    :pswitch_ade
    move-object v0, p0

    const-string v5, "Desliza el dedo desde cualquier pantalla para ver las notas que fijes aqu\u00ed."

    const-string v6, "\u0417\u0430\u043a\u0440\u0435\u043f\u043b\u0451\u043d\u043d\u044b\u0435 \u0437\u0434\u0435\u0441\u044c \u0437\u0430\u043c\u0435\u0442\u043a\u0438 \u0434\u043e\u0441\u0442\u0443\u043f\u043d\u044b \u043e\u0434\u043d\u0438\u043c \u0441\u043c\u0430\u0445\u0438\u0432\u0430\u043d\u0438\u0435\u043c \u0441 \u043b\u044e\u0431\u043e\u0433\u043e \u044d\u043a\u0440\u0430\u043d\u0430."

    const-string v1, "Buraya sabitledi\u011finiz notlara her ekrandan tek kayd\u0131rmayla ula\u015f\u0131n."

    const-string v2, "\u3053\u3053\u306b\u56fa\u5b9a\u3057\u305f\u30e1\u30e2\u306f\u3001\u3069\u306e\u753b\u9762\u304b\u3089\u3067\u3082\u30b9\u30ef\u30a4\u30d7\u3057\u3066\u78ba\u8a8d\u3067\u304d\u307e\u3059\u3002"

    const-string v3, "\u064a\u0645\u0643\u0646\u0643 \u0627\u0644\u0648\u0635\u0648\u0644 \u0625\u0644\u0649 \u0627\u0644\u0645\u0644\u0627\u062d\u0638\u0627\u062a \u0627\u0644\u0645\u062b\u0628\u062a\u0629 \u0647\u0646\u0627 \u0628\u062a\u0645\u0631\u064a\u0631\u0629 \u0648\u0627\u062d\u062f\u0629 \u0645\u0646 \u0623\u064a \u0634\u0627\u0634\u0629."

    const-string v4, "Hier angeheftete Notizen erreichst du von jedem Bildschirm aus mit einer Wischgeste."

    invoke-static/range {v0 .. v6}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelLabels;->choose(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 15
    :pswitch_af0
    move-object v0, p0

    const-string v5, "Notas"

    const-string v6, "\u0417\u0430\u043c\u0435\u0442\u043a\u0438"

    const-string v1, "Notlar"

    const-string v2, "\u30e1\u30e2"

    const-string v3, "\u0627\u0644\u0645\u0644\u0627\u062d\u0638\u0627\u062a"

    const-string v4, "Notizen"

    invoke-static/range {v0 .. v6}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelLabels;->choose(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    :sswitch_data_b02
    .sparse-switch
        -0x7c7d9315 -> :sswitch_455
        -0x71810008 -> :sswitch_44b
        -0x6fb9ef27 -> :sswitch_440
        -0x6e501b5c -> :sswitch_435
        -0x6e1c8a7d -> :sswitch_42a
        -0x6c9bcdf1 -> :sswitch_41f
        -0x61b81129 -> :sswitch_414
        -0x5ddab9fa -> :sswitch_409
        -0x575a7128 -> :sswitch_3fe
        -0x5045caf7 -> :sswitch_3f2
        -0x4b45685f -> :sswitch_3e6
        -0x49e823b6 -> :sswitch_3da
        -0x4793add7 -> :sswitch_3ce
        -0x456cff9d -> :sswitch_3c3
        -0x42872916 -> :sswitch_3b7
        -0x4237102f -> :sswitch_3ab
        -0x3a3fd993 -> :sswitch_39f
        -0x3923b596 -> :sswitch_393
        -0x39224f5e -> :sswitch_387
        -0x343f05c4 -> :sswitch_37b
        -0x28df8a0d -> :sswitch_36f
        -0x1fefdc5c -> :sswitch_363
        -0x1bc26d47 -> :sswitch_357
        -0x187c8dc9 -> :sswitch_34b
        -0x132a78fe -> :sswitch_33f
        -0x11d0de6c -> :sswitch_333
        -0x116ea230 -> :sswitch_327
        -0x11655a9e -> :sswitch_31b
        -0x111b6fef -> :sswitch_30f
        -0xdc9fc5f -> :sswitch_303
        -0xc8e9916 -> :sswitch_2f7
        -0x486fd3e -> :sswitch_2eb
        0x10181 -> :sswitch_2df
        0x13975 -> :sswitch_2d3
        0x14775 -> :sswitch_2c7
        0x202395 -> :sswitch_2bb
        0x2097a2 -> :sswitch_2af
        0x26f5f9 -> :sswitch_2a3
        0x27c5bd -> :sswitch_298
        0x284d04 -> :sswitch_28c
        0x47f5ea1 -> :sswitch_281
        0x4b32d2f -> :sswitch_275
        0x4c25fbf -> :sswitch_269
        0x4d11365 -> :sswitch_25d
        0x4e1803c -> :sswitch_251
        0x62ccbee -> :sswitch_245
        0x9549526 -> :sswitch_239
        0xd44a9b0 -> :sswitch_22d
        0x10b712ac -> :sswitch_221
        0x162f38cf -> :sswitch_215
        0x16c59d51 -> :sswitch_209
        0x180dfd76 -> :sswitch_1fd
        0x199d000c -> :sswitch_1f1
        0x22eaf12e -> :sswitch_1e5
        0x26c3c9a1 -> :sswitch_1da
        0x2d9cb2d2 -> :sswitch_1ce
        0x2f1ae075 -> :sswitch_1c2
        0x30d7cbb8 -> :sswitch_1b6
        0x3816def4 -> :sswitch_1aa
        0x389be875 -> :sswitch_19e
        0x3aa2b837 -> :sswitch_192
        0x4034ba77 -> :sswitch_186
        0x40a480dd -> :sswitch_17a
        0x4144bb39 -> :sswitch_16e
        0x472993c2 -> :sswitch_162
        0x4b46a122 -> :sswitch_156
        0x4b9fcb9a -> :sswitch_14a
        0x4bb3aaa9 -> :sswitch_13e
        0x4f6f31c5 -> :sswitch_132
        0x5079bb68 -> :sswitch_126
        0x523e442a -> :sswitch_11a
        0x54615788 -> :sswitch_10e
        0x567bbd57 -> :sswitch_102
        0x5ad0f445 -> :sswitch_f6
        0x5bb569b1 -> :sswitch_ea
        0x5be87545 -> :sswitch_de
        0x5f1be246 -> :sswitch_d2
        0x62149c01 -> :sswitch_c6
        0x6233f8a1 -> :sswitch_ba
        0x66605ee0 -> :sswitch_af
        0x66d143ee -> :sswitch_a3
        0x692f2736 -> :sswitch_97
        0x6c62ad6b -> :sswitch_8b
        0x6cca282f -> :sswitch_7f
        0x6de7d35f -> :sswitch_73
        0x6e0d7d6d -> :sswitch_67
        0x6f1ef0ae -> :sswitch_5b
        0x746198f0 -> :sswitch_50
        0x78a3a9ec -> :sswitch_44
        0x78a562e4 -> :sswitch_39
        0x79cb71cb -> :sswitch_2d
        0x7a65afa8 -> :sswitch_21
        0x7c6ebdd7 -> :sswitch_15
        0x7f56cd3d -> :sswitch_9
    .end sparse-switch

    :pswitch_data_c7c
    .packed-switch 0x0
        :pswitch_af0
        :pswitch_ade
        :pswitch_acc
        :pswitch_aba
        :pswitch_aa8
        :pswitch_a96
        :pswitch_a84
        :pswitch_a72
        :pswitch_a60
        :pswitch_a4e
        :pswitch_a3c
        :pswitch_a2a
        :pswitch_a18
        :pswitch_a06
        :pswitch_9f4
        :pswitch_9e2
        :pswitch_9d0
        :pswitch_9be
        :pswitch_9ac
        :pswitch_99a
        :pswitch_988
        :pswitch_976
        :pswitch_964
        :pswitch_952
        :pswitch_940
        :pswitch_92e
        :pswitch_91c
        :pswitch_90a
        :pswitch_8f8
        :pswitch_8e6
        :pswitch_8d4
        :pswitch_8c2
        :pswitch_8b0
        :pswitch_89e
        :pswitch_88c
        :pswitch_87a
        :pswitch_868
        :pswitch_856
        :pswitch_844
        :pswitch_832
        :pswitch_820
        :pswitch_80e
        :pswitch_7fc
        :pswitch_7ea
        :pswitch_7d8
        :pswitch_7c6
        :pswitch_7b4
        :pswitch_7a2
        :pswitch_790
        :pswitch_77e
        :pswitch_76c
        :pswitch_75a
        :pswitch_748
        :pswitch_736
        :pswitch_724
        :pswitch_712
        :pswitch_700
        :pswitch_6ee
        :pswitch_6dc
        :pswitch_6ca
        :pswitch_6b8
        :pswitch_6a6
        :pswitch_694
        :pswitch_682
        :pswitch_670
        :pswitch_65e
        :pswitch_64c
        :pswitch_63a
        :pswitch_628
        :pswitch_616
        :pswitch_604
        :pswitch_5f2
        :pswitch_5e0
        :pswitch_5ce
        :pswitch_5bc
        :pswitch_5aa
        :pswitch_598
        :pswitch_586
        :pswitch_574
        :pswitch_562
        :pswitch_550
        :pswitch_53e
        :pswitch_52c
        :pswitch_51a
        :pswitch_508
        :pswitch_4f6
        :pswitch_4e4
        :pswitch_4d2
        :pswitch_4c0
        :pswitch_4ae
        :pswitch_49c
        :pswitch_48a
        :pswitch_478
        :pswitch_466
    .end packed-switch
.end method
