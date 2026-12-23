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

.method private static choose(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .registers 10

    .line 217
    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/Locale;->getLanguage()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->hashCode()I

    move-result v1

    sparse-switch v1, :sswitch_data_62

    :cond_f
    goto :goto_56

    :sswitch_10
    const-string v1, "tr"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_f

    const/4 v0, 0x0

    goto :goto_57

    :sswitch_1a
    const-string v1, "ru"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_f

    const/4 v0, 0x6

    goto :goto_57

    :sswitch_24
    const-string v1, "ja"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_f

    const/4 v0, 0x1

    goto :goto_57

    :sswitch_2e
    const-string v1, "fr"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_f

    const/4 v0, 0x5

    goto :goto_57

    :sswitch_38
    const-string v1, "es"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_f

    const/4 v0, 0x4

    goto :goto_57

    :sswitch_42
    const-string v1, "de"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_f

    const/4 v0, 0x3

    goto :goto_57

    :sswitch_4c
    const-string v1, "ar"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_f

    const/4 v0, 0x2

    goto :goto_57

    :goto_56
    const/4 v0, -0x1

    :goto_57
    packed-switch v0, :pswitch_data_80

    .line 225
    return-object p0

    .line 224
    :pswitch_5b
    return-object p6

    .line 223
    :pswitch_5c
    return-object p7

    .line 222
    :pswitch_5d
    return-object p5

    .line 221
    :pswitch_5e
    return-object p4

    .line 220
    :pswitch_5f
    return-object p3

    .line 219
    :pswitch_60
    return-object p2

    .line 218
    :pswitch_61
    return-object p1

    :sswitch_data_62
    .sparse-switch
        0xc31 -> :sswitch_4c
        0xc81 -> :sswitch_42
        0xcae -> :sswitch_38
        0xccc -> :sswitch_2e
        0xd37 -> :sswitch_24
        0xe43 -> :sswitch_1a
        0xe7e -> :sswitch_10
    .end sparse-switch

    :pswitch_data_80
    .packed-switch 0x0
        :pswitch_61
        :pswitch_60
        :pswitch_5f
        :pswitch_5e
        :pswitch_5d
        :pswitch_5c
        :pswitch_5b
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
    .registers 10

    .line 13
    invoke-virtual {p0}, Ljava/lang/String;->hashCode()I

    move-result v0

    sparse-switch v0, :sswitch_data_bde

    :cond_7
    goto/16 :goto_46c

    :sswitch_9
    const-string v0, "All Quick Settings tiles will reset to the device\u2019s original settings"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_7

    const/16 v0, 0x52

    goto/16 :goto_46d

    :sswitch_15
    const-string v0, "Connectivity"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_7

    const/16 v0, 0x55

    goto/16 :goto_46d

    :sswitch_21
    const-string v0, "no free place in the panel"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_7

    const/16 v0, 0x2f

    goto/16 :goto_46d

    :sswitch_2d
    const-string v0, "Delete"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_7

    const/16 v0, 0xe

    goto/16 :goto_46d

    :sswitch_39
    const-string v0, "Copied"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_7

    const/4 v0, 0x6

    goto/16 :goto_46d

    :sswitch_44
    const-string v0, "Pinned \u00b7 unlock to read"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_7

    const/4 v0, 0x3

    goto/16 :goto_46d

    :sswitch_4f
    const-string v0, "Notes page"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_7

    const/16 v0, 0x20

    goto/16 :goto_46d

    :sswitch_5b
    const-string v0, "Checklist item"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_7

    const/16 v0, 0x15

    goto/16 :goto_46d

    :sswitch_67
    const-string v0, "Unlock to read"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_7

    const/16 v0, 0x13

    goto/16 :goto_46d

    :sswitch_73
    const-string v0, "Page right"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_7

    const/16 v0, 0x24

    goto/16 :goto_46d

    :sswitch_7f
    const-string v0, "circle, row %1$d"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_7

    const/16 v0, 0x4a

    goto/16 :goto_46d

    :sswitch_8b
    const-string v0, "Could not save. Try again."

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_7

    const/16 v0, 0x1a

    goto/16 :goto_46d

    :sswitch_97
    const-string v0, "Notes you pin here stay one swipe away, on every screen."

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_7

    const/4 v0, 0x1

    goto/16 :goto_46d

    :sswitch_a2
    const-string v0, "for junction %1$d"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_7

    const/16 v0, 0x41

    goto/16 :goto_46d

    :sswitch_ae
    const-string v0, "Fewer tiles per row"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_7

    const/16 v0, 0x32

    goto/16 :goto_46d

    :sswitch_ba
    const-string v0, "Removed \u201c%1$s\u201d"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_7

    const/16 v0, 0x1d

    goto/16 :goto_46d

    :sswitch_c6
    const-string v0, "Add %1$s to the last position"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_7

    const/16 v0, 0x53

    goto/16 :goto_46d

    :sswitch_d2
    const-string v0, "tap to add or drag up"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_7

    const/16 v0, 0x45

    goto/16 :goto_46d

    :sswitch_de
    const-string v0, "Big tiles"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_7

    const/16 v0, 0x38

    goto/16 :goto_46d

    :sswitch_ea
    const-string v0, "Open player"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_7

    const/16 v0, 0x5d

    goto/16 :goto_46d

    :sswitch_f6
    const-string v0, "Hide locked"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_7

    const/16 v0, 0xc

    goto/16 :goto_46d

    :sswitch_102
    const-string v0, "Unknown"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_7

    const/16 v0, 0x5c

    goto/16 :goto_46d

    :sswitch_10e
    const-string v0, "Privacy"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_7

    const/16 v0, 0x58

    goto/16 :goto_46d

    :sswitch_11a
    const-string v0, "Note, unlock to read"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_7

    const/16 v0, 0xf

    goto/16 :goto_46d

    :sswitch_126
    const-string v0, "Available"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_7

    const/16 v0, 0x44

    goto/16 :goto_46d

    :sswitch_132
    const-string v0, "Stop editing"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_7

    const/16 v0, 0x16

    goto/16 :goto_46d

    :sswitch_13e
    const-string v0, "Collapsed panel, free place"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_7

    const/16 v0, 0x37

    goto/16 :goto_46d

    :sswitch_14a
    const-string v0, "%1$s is selected. The marked junctions can take it."

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_7

    const/16 v0, 0x3f

    goto/16 :goto_46d

    :sswitch_156
    const-string v0, "To junction"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_7

    const/16 v0, 0x43

    goto/16 :goto_46d

    :sswitch_162
    const-string v0, "Deselect"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_7

    const/16 v0, 0x4e

    goto/16 :goto_46d

    :sswitch_16e
    const-string v0, "Pin something\u2026"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_7

    const/16 v0, 0x14

    goto/16 :goto_46d

    :sswitch_17a
    const-string v0, "Per row"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_7

    const/16 v0, 0x30

    goto/16 :goto_46d

    :sswitch_186
    const-string v0, "\u2713  Done"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_7

    const/16 v0, 0x19

    goto/16 :goto_46d

    :sswitch_192
    const-string v0, "Fewer rows"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_7

    const/16 v0, 0x34

    goto/16 :goto_46d

    :sswitch_19e
    const-string v0, "junction %1$d"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_7

    const/16 v0, 0x42

    goto/16 :goto_46d

    :sswitch_1aa
    const-string v0, "Make small"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_7

    const/16 v0, 0x4c

    goto/16 :goto_46d

    :sswitch_1b6
    const-string v0, "Junction %1$s, empty"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_7

    const/16 v0, 0x27

    goto/16 :goto_46d

    :sswitch_1c2
    const-string v0, "Readable on the lock screen"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_7

    const/4 v0, 0x4

    goto/16 :goto_46d

    :sswitch_1cd
    const-string v0, "Accessibility"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_7

    const/16 v0, 0x59

    goto/16 :goto_46d

    :sswitch_1d9
    const-string v0, "Follow expanded panel"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_7

    const/16 v0, 0x2d

    goto/16 :goto_46d

    :sswitch_1e5
    const-string v0, "Clipboard"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_7

    const/16 v0, 0x10

    goto/16 :goto_46d

    :sswitch_1f1
    const-string v0, "More tiles per row"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_7

    const/16 v0, 0x33

    goto/16 :goto_46d

    :sswitch_1fd
    const-string v0, "Hold a tile to move it. Tap one for its options."

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_7

    const/16 v0, 0x3d

    goto/16 :goto_46d

    :sswitch_209
    const-string v0, "On lock"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_7

    const/16 v0, 0xd

    goto/16 :goto_46d

    :sswitch_215
    const-string v0, "big tile, row %1$d right"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_7

    const/16 v0, 0x49

    goto/16 :goto_46d

    :sswitch_221
    const-string v0, "Drop a tile here to make it big"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_7

    const/16 v0, 0x3b

    goto/16 :goto_46d

    :sswitch_22d
    const-string v0, "Make big"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_7

    const/16 v0, 0x4d

    goto/16 :goto_46d

    :sswitch_239
    const-string v0, "Unpin"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_7

    const/16 v0, 0x8

    goto/16 :goto_46d

    :sswitch_245
    const-string v0, "Tiles"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_7

    const/16 v0, 0x2c

    goto/16 :goto_46d

    :sswitch_251
    const-string v0, "Share"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_7

    const/16 v0, 0xb

    goto/16 :goto_46d

    :sswitch_25d
    const-string v0, "Reset"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_7

    const/16 v0, 0x50

    goto/16 :goto_46d

    :sswitch_269
    const-string v0, "Notes"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_7

    const/4 v0, 0x0

    goto/16 :goto_46d

    :sswitch_274
    const-string v0, "Color"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_7

    const/16 v0, 0x17

    goto/16 :goto_46d

    :sswitch_280
    const-string v0, "Undo"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_7

    const/16 v0, 0x12

    goto/16 :goto_46d

    :sswitch_28c
    const-string v0, "Tick"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_7

    const/4 v0, 0x7

    goto/16 :goto_46d

    :sswitch_297
    const-string v0, "Rows"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_7

    const/16 v0, 0x31

    goto/16 :goto_46d

    :sswitch_2a3
    const-string v0, "Done"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_7

    const/16 v0, 0x29

    goto/16 :goto_46d

    :sswitch_2af
    const-string v0, "Copy"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_7

    const/16 v0, 0xa

    goto/16 :goto_46d

    :sswitch_2bb
    const-string v0, "Tab"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_7

    const/16 v0, 0x25

    goto/16 :goto_46d

    :sswitch_2c7
    const-string v0, "Pin"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_7

    const/16 v0, 0x9

    goto/16 :goto_46d

    :sswitch_2d3
    const-string v0, "All"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_7

    const/16 v0, 0x47

    goto/16 :goto_46d

    :sswitch_2df
    const-string v0, "drag to reorder"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_7

    const/16 v0, 0x3a

    goto/16 :goto_46d

    :sswitch_2eb
    const-string v0, "drop here to remove"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_7

    const/16 v0, 0x46

    goto/16 :goto_46d

    :sswitch_2f7
    const-string v0, "collapsed panel, row %1$d"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_7

    const/16 v0, 0x4b

    goto/16 :goto_46d

    :sswitch_303
    const-string v0, "Page %1$s of %2$s"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_7

    const/16 v0, 0x22

    goto/16 :goto_46d

    :sswitch_30f
    const-string v0, "Quick settings tiles, page %1$s of %2$s"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_7

    const/16 v0, 0x21

    goto/16 :goto_46d

    :sswitch_31b
    const-string v0, "Pick a tile below for junction %1$d."

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_7

    const/16 v0, 0x40

    goto/16 :goto_46d

    :sswitch_327
    const-string v0, "Keep at the top"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_7

    const/16 v0, 0x18

    goto/16 :goto_46d

    :sswitch_333
    const-string v0, "%1$s is selected."

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_7

    const/16 v0, 0x3e

    goto/16 :goto_46d

    :sswitch_33f
    const-string v0, "Finish this note first"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_7

    const/16 v0, 0x1b

    goto/16 :goto_46d

    :sswitch_34b
    const-string v0, "Collapsed"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_7

    const/16 v0, 0x2b

    goto/16 :goto_46d

    :sswitch_357
    const-string v0, "%1$s, junction %2$s"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_7

    const/16 v0, 0x26

    goto/16 :goto_46d

    :sswitch_363
    const-string v0, "More rows"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_7

    const/16 v0, 0x35

    goto/16 :goto_46d

    :sswitch_36f
    const-string v0, "big tile, row %1$d left"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_7

    const/16 v0, 0x48

    goto/16 :goto_46d

    :sswitch_37b
    const-string v0, "No color"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_7

    const/16 v0, 0x1c

    goto/16 :goto_46d

    :sswitch_387
    const-string v0, "Limit of %1$s notes reached."

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_7

    const/16 v0, 0x1e

    goto/16 :goto_46d

    :sswitch_393
    const-string v0, "Display"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_7

    const/16 v0, 0x57

    goto/16 :goto_46d

    :sswitch_39f
    const-string v0, "Dismiss"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_7

    const/16 v0, 0x11

    goto/16 :goto_46d

    :sswitch_3ab
    const-string v0, "From system apps"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_7

    const/16 v0, 0x5a

    goto/16 :goto_46d

    :sswitch_3b7
    const-string v0, "Color %1$s"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_7

    const/16 v0, 0x1f

    goto/16 :goto_46d

    :sswitch_3c3
    const-string v0, "These are the first tiles of the expanded panel. Add, move or remove one to give this panel tiles of its own."

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_7

    const/16 v0, 0x2e

    goto/16 :goto_46d

    :sswitch_3cf
    const-string v0, "Utilities"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_7

    const/16 v0, 0x56

    goto/16 :goto_46d

    :sswitch_3db
    const-string v0, "Older notes stay separate if we can\u2019t verify who owns them."

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_7

    const/4 v0, 0x2

    goto/16 :goto_46d

    :sswitch_3e6
    const-string v0, "Close player"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_7

    const/16 v0, 0x5e

    goto/16 :goto_46d

    :sswitch_3f2
    const-string v0, "Reset all tiles?"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_7

    const/16 v0, 0x51

    goto/16 :goto_46d

    :sswitch_3fe
    const-string v0, "From apps you installed"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_7

    const/16 v0, 0x5b

    goto/16 :goto_46d

    :sswitch_40a
    const-string v0, "Drop a tile here to make it a circle"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_7

    const/16 v0, 0x3c

    goto :goto_46d

    :sswitch_415
    const-string v0, "Page left"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_7

    const/16 v0, 0x23

    goto :goto_46d

    :sswitch_420
    const-string v0, "%1$s, collapsed panel, place %2$d"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_7

    const/16 v0, 0x36

    goto :goto_46d

    :sswitch_42b
    const-string v0, "Tap to edit tiles"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_7

    const/16 v0, 0x28

    goto :goto_46d

    :sswitch_436
    const-string v0, "Edit tiles"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_7

    const/16 v0, 0x4f

    goto :goto_46d

    :sswitch_441
    const-string v0, "Circles"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_7

    const/16 v0, 0x39

    goto :goto_46d

    :sswitch_44c
    const-string v0, "Remove"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_7

    const/16 v0, 0x54

    goto :goto_46d

    :sswitch_457
    const-string v0, "Expanded"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_7

    const/16 v0, 0x2a

    goto :goto_46d

    :sswitch_462
    const-string v0, "Pinned"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_7

    const/4 v0, 0x5

    goto :goto_46d

    :goto_46c
    const/4 v0, -0x1

    :goto_46d
    packed-switch v0, :pswitch_data_d5c

    .line 211
    move-object v0, p0

    return-object v0

    .line 209
    :pswitch_472
    const-string v7, "\u0417\u0430\u043a\u0440\u044b\u0442\u044c \u043f\u0440\u043e\u0438\u0433\u0440\u044b\u0432\u0430\u0442\u0435\u043b\u044c"

    const-string v8, "Fermer le lecteur"

    const-string v2, "Oynat\u0131c\u0131y\u0131 kapat"

    const-string v3, "\u30d7\u30ec\u30fc\u30e4\u30fc\u3092\u9589\u3058\u308b"

    const-string v4, "\u0625\u063a\u0644\u0627\u0642 \u0627\u0644\u0645\u0634\u063a\u0651\u0644"

    const-string v5, "Player schlie\u00dfen"

    const-string v6, "Cerrar reproductor"

    move-object v1, p0

    invoke-static/range {v1 .. v8}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelLabels;->choose(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 206
    :pswitch_486
    move-object v0, p0

    const-string v6, "\u041e\u0442\u043a\u0440\u044b\u0442\u044c \u043f\u0440\u043e\u0438\u0433\u0440\u044b\u0432\u0430\u0442\u0435\u043b\u044c"

    const-string v7, "Ouvrir le lecteur"

    const-string v1, "Oynat\u0131c\u0131y\u0131 a\u00e7"

    const-string v2, "\u30d7\u30ec\u30fc\u30e4\u30fc\u3092\u958b\u304f"

    const-string v3, "\u0641\u062a\u062d \u0627\u0644\u0645\u0634\u063a\u0651\u0644"

    const-string v4, "Player \u00f6ffnen"

    const-string v5, "Abrir reproductor"

    invoke-static/range {v0 .. v7}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelLabels;->choose(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 204
    :pswitch_49a
    move-object v0, p0

    const-string v6, "\u041d\u0435\u0438\u0437\u0432\u0435\u0441\u0442\u043d\u043e"

    const-string v7, "Inconnu"

    const-string v1, "Bilinmiyor"

    const-string v2, "\u4e0d\u660e"

    const-string v3, "\u063a\u064a\u0631 \u0645\u0639\u0631\u0648\u0641"

    const-string v4, "Unbekannt"

    const-string v5, "Desconocido"

    invoke-static/range {v0 .. v7}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelLabels;->choose(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 202
    :pswitch_4ae
    move-object v0, p0

    const-string v6, "\u0418\u0437 \u0443\u0441\u0442\u0430\u043d\u043e\u0432\u043b\u0435\u043d\u043d\u044b\u0445 \u043f\u0440\u0438\u043b\u043e\u0436\u0435\u043d\u0438\u0439"

    const-string v7, "Applications install\u00e9es"

    const-string v1, "Y\u00fckledi\u011finiz uygulamalardan"

    const-string v2, "\u30a4\u30f3\u30b9\u30c8\u30fc\u30eb\u6e08\u307f\u30a2\u30d7\u30ea"

    const-string v3, "\u0645\u0646 \u0627\u0644\u062a\u0637\u0628\u064a\u0642\u0627\u062a \u0627\u0644\u0645\u062b\u0628\u062a\u0629"

    const-string v4, "Aus installierten Apps"

    const-string v5, "De apps instaladas"

    invoke-static/range {v0 .. v7}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelLabels;->choose(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 200
    :pswitch_4c2
    move-object v0, p0

    const-string v6, "\u0418\u0437 \u0441\u0438\u0441\u0442\u0435\u043c\u043d\u044b\u0445 \u043f\u0440\u0438\u043b\u043e\u0436\u0435\u043d\u0438\u0439"

    const-string v7, "Applications syst\u00e8me"

    const-string v1, "Sistem uygulamalar\u0131ndan"

    const-string v2, "\u30b7\u30b9\u30c6\u30e0\u30a2\u30d7\u30ea"

    const-string v3, "\u0645\u0646 \u062a\u0637\u0628\u064a\u0642\u0627\u062a \u0627\u0644\u0646\u0638\u0627\u0645"

    const-string v4, "Aus System-Apps"

    const-string v5, "De apps del sistema"

    invoke-static/range {v0 .. v7}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelLabels;->choose(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 198
    :pswitch_4d6
    move-object v0, p0

    const-string v6, "\u0421\u043f\u0435\u0446\u0438\u0430\u043b\u044c\u043d\u044b\u0435 \u0432\u043e\u0437\u043c\u043e\u0436\u043d\u043e\u0441\u0442\u0438"

    const-string v7, "Accessibilit\u00e9"

    const-string v1, "Eri\u015filebilirlik"

    const-string v2, "\u30e6\u30fc\u30b6\u30fc\u88dc\u52a9"

    const-string v3, "\u0625\u0645\u0643\u0627\u0646\u064a\u0629 \u0627\u0644\u0648\u0635\u0648\u0644"

    const-string v4, "Bedienungshilfen"

    const-string v5, "Accesibilidad"

    invoke-static/range {v0 .. v7}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelLabels;->choose(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 196
    :pswitch_4ea
    move-object v0, p0

    const-string v6, "\u041a\u043e\u043d\u0444\u0438\u0434\u0435\u043d\u0446\u0438\u0430\u043b\u044c\u043d\u043e\u0441\u0442\u044c"

    const-string v7, "Confidentialit\u00e9"

    const-string v1, "Gizlilik"

    const-string v2, "\u30d7\u30e9\u30a4\u30d0\u30b7\u30fc"

    const-string v3, "\u0627\u0644\u062e\u0635\u0648\u0635\u064a\u0629"

    const-string v4, "Datenschutz"

    const-string v5, "Privacidad"

    invoke-static/range {v0 .. v7}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelLabels;->choose(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 194
    :pswitch_4fe
    move-object v0, p0

    const-string v6, "\u042d\u043a\u0440\u0430\u043d"

    const-string v7, "\u00c9cran"

    const-string v1, "Ekran"

    const-string v2, "\u753b\u9762"

    const-string v3, "\u0627\u0644\u0634\u0627\u0634\u0629"

    const-string v4, "Anzeige"

    const-string v5, "Pantalla"

    invoke-static/range {v0 .. v7}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelLabels;->choose(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 192
    :pswitch_512
    move-object v0, p0

    const-string v6, "\u0418\u043d\u0441\u0442\u0440\u0443\u043c\u0435\u043d\u0442\u044b"

    const-string v7, "Outils"

    const-string v1, "Ara\u00e7lar"

    const-string v2, "\u30c4\u30fc\u30eb"

    const-string v3, "\u0627\u0644\u0623\u062f\u0648\u0627\u062a"

    const-string v4, "Werkzeuge"

    const-string v5, "Utilidades"

    invoke-static/range {v0 .. v7}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelLabels;->choose(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 190
    :pswitch_526
    move-object v0, p0

    const-string v6, "\u041f\u043e\u0434\u043a\u043b\u044e\u0447\u0435\u043d\u0438\u044f"

    const-string v7, "Connexions"

    const-string v1, "Ba\u011flant\u0131lar"

    const-string v2, "\u63a5\u7d9a"

    const-string v3, "\u0627\u0644\u0627\u062a\u0635\u0627\u0644"

    const-string v4, "Verbindungen"

    const-string v5, "Conexiones"

    invoke-static/range {v0 .. v7}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelLabels;->choose(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 188
    :pswitch_53a
    move-object v0, p0

    const-string v6, "\u0423\u0434\u0430\u043b\u0438\u0442\u044c"

    const-string v7, "Retirer"

    const-string v1, "Kald\u0131r"

    const-string v2, "\u524a\u9664"

    const-string v3, "\u0625\u0632\u0627\u0644\u0629"

    const-string v4, "Entfernen"

    const-string v5, "Quitar"

    invoke-static/range {v0 .. v7}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelLabels;->choose(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 186
    :pswitch_54e
    move-object v0, p0

    const-string v6, "\u0414\u043e\u0431\u0430\u0432\u0438\u0442\u044c %1$s \u0432 \u043a\u043e\u043d\u0435\u0446"

    const-string v7, "Ajouter %1$s \u00e0 la fin"

    const-string v1, "%1$s \u00f6\u011fesini sona ekle"

    const-string v2, "%1$s\u3092\u6700\u5f8c\u306b\u8ffd\u52a0"

    const-string v3, "\u0625\u0636\u0627\u0641\u0629 %1$s \u0625\u0644\u0649 \u0622\u062e\u0631 \u0645\u0648\u0636\u0639"

    const-string v4, "%1$s am Ende hinzuf\u00fcgen"

    const-string v5, "A\u00f1adir %1$s al final"

    invoke-static/range {v0 .. v7}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelLabels;->choose(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 184
    :pswitch_562
    move-object v0, p0

    const-string v6, "\u0412\u0441\u0435 \u043f\u043b\u0438\u0442\u043a\u0438 \u0431\u044b\u0441\u0442\u0440\u044b\u0445 \u043d\u0430\u0441\u0442\u0440\u043e\u0435\u043a \u0432\u0435\u0440\u043d\u0443\u0442\u0441\u044f \u043a \u0438\u0441\u0445\u043e\u0434\u043d\u044b\u043c \u043d\u0430\u0441\u0442\u0440\u043e\u0439\u043a\u0430\u043c \u0443\u0441\u0442\u0440\u043e\u0439\u0441\u0442\u0432\u0430"

    const-string v7, "Tous les boutons des raccourcis retrouveront les r\u00e9glages d\u2019origine de l\u2019appareil"

    const-string v1, "T\u00fcm H\u0131zl\u0131 Ayarlar kutucuklar\u0131 cihaz\u0131n ilk ayarlar\u0131na d\u00f6necek"

    const-string v2, "\u3059\u3079\u3066\u306e\u30af\u30a4\u30c3\u30af\u8a2d\u5b9a\u30bf\u30a4\u30eb\u304c\u7aef\u672b\u306e\u521d\u671f\u8a2d\u5b9a\u306b\u623b\u308a\u307e\u3059"

    const-string v3, "\u0633\u062a\u062a\u0645 \u0627\u0633\u062a\u0639\u0627\u062f\u0629 \u0625\u0639\u062f\u0627\u062f\u0627\u062a \u0627\u0644\u062c\u0647\u0627\u0632 \u0627\u0644\u0623\u0635\u0644\u064a\u0629 \u0644\u0643\u0644 \u0645\u0631\u0628\u0639\u0627\u062a \u0627\u0644\u0625\u0639\u062f\u0627\u062f\u0627\u062a \u0627\u0644\u0633\u0631\u064a\u0639\u0629"

    const-string v4, "Alle Kacheln der Schnelleinstellungen werden auf die Ger\u00e4testandards zur\u00fcckgesetzt"

    const-string v5, "Se restaurar\u00e1n los ajustes originales de todos los botones de ajustes r\u00e1pidos"

    invoke-static/range {v0 .. v7}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelLabels;->choose(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 182
    :pswitch_576
    move-object v0, p0

    const-string v6, "\u0421\u0431\u0440\u043e\u0441\u0438\u0442\u044c \u0432\u0441\u0435 \u043f\u043b\u0438\u0442\u043a\u0438?"

    const-string v7, "R\u00e9initialiser les boutons ?"

    const-string v1, "T\u00fcm kutucuklar s\u0131f\u0131rlans\u0131n m\u0131?"

    const-string v2, "\u3059\u3079\u3066\u306e\u30bf\u30a4\u30eb\u3092\u30ea\u30bb\u30c3\u30c8\u3057\u307e\u3059\u304b\uff1f"

    const-string v3, "\u0647\u0644 \u062a\u0631\u064a\u062f \u0625\u0639\u0627\u062f\u0629 \u0636\u0628\u0637 \u0643\u0644 \u0627\u0644\u0645\u0631\u0628\u0639\u0627\u062a\u061f"

    const-string v4, "Alle Kacheln zur\u00fccksetzen?"

    const-string v5, "\u00bfRestablecer todos los botones?"

    invoke-static/range {v0 .. v7}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelLabels;->choose(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 180
    :pswitch_58a
    move-object v0, p0

    const-string v6, "\u0421\u0431\u0440\u043e\u0441"

    const-string v7, "R\u00e9initialiser"

    const-string v1, "S\u0131f\u0131rla"

    const-string v2, "\u30ea\u30bb\u30c3\u30c8"

    const-string v3, "\u0625\u0639\u0627\u062f\u0629 \u0636\u0628\u0637"

    const-string v4, "Zur\u00fccksetzen"

    const-string v5, "Restablecer"

    invoke-static/range {v0 .. v7}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelLabels;->choose(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 178
    :pswitch_59e
    move-object v0, p0

    const-string v6, "\u0418\u0437\u043c\u0435\u043d\u0438\u0442\u044c \u043f\u043b\u0438\u0442\u043a\u0438"

    const-string v7, "Modifier les boutons"

    const-string v1, "Kutucuklar\u0131 d\u00fczenle"

    const-string v2, "\u30bf\u30a4\u30eb\u3092\u7de8\u96c6"

    const-string v3, "\u062a\u0639\u062f\u064a\u0644 \u0627\u0644\u0645\u0631\u0628\u0639\u0627\u062a"

    const-string v4, "Kacheln bearbeiten"

    const-string v5, "Editar botones"

    invoke-static/range {v0 .. v7}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelLabels;->choose(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 176
    :pswitch_5b2
    move-object v0, p0

    const-string v6, "\u0421\u043d\u044f\u0442\u044c \u0432\u044b\u0434\u0435\u043b\u0435\u043d\u0438\u0435"

    const-string v7, "D\u00e9s\u00e9lectionner"

    const-string v1, "Se\u00e7imi kald\u0131r"

    const-string v2, "\u9078\u629e\u89e3\u9664"

    const-string v3, "\u0625\u0644\u063a\u0627\u0621 \u0627\u0644\u062a\u062d\u062f\u064a\u062f"

    const-string v4, "Abw\u00e4hlen"

    const-string v5, "Deseleccionar"

    invoke-static/range {v0 .. v7}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelLabels;->choose(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 174
    :pswitch_5c6
    move-object v0, p0

    const-string v6, "\u0423\u0432\u0435\u043b\u0438\u0447\u0438\u0442\u044c"

    const-string v7, "Agrandir"

    const-string v1, "B\u00fcy\u00fct"

    const-string v2, "\u62e1\u5927"

    const-string v3, "\u062a\u0643\u0628\u064a\u0631"

    const-string v4, "Gr\u00f6\u00dfer"

    const-string v5, "Ampliar"

    invoke-static/range {v0 .. v7}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelLabels;->choose(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 172
    :pswitch_5da
    move-object v0, p0

    const-string v6, "\u0423\u043c\u0435\u043d\u044c\u0448\u0438\u0442\u044c"

    const-string v7, "R\u00e9duire"

    const-string v1, "K\u00fc\u00e7\u00fclt"

    const-string v2, "\u7e2e\u5c0f"

    const-string v3, "\u062a\u0635\u063a\u064a\u0631"

    const-string v4, "Kleiner"

    const-string v5, "Reducir"

    invoke-static/range {v0 .. v7}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelLabels;->choose(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 170
    :pswitch_5ee
    move-object v0, p0

    const-string v6, "\u043a\u0440\u0430\u0442\u043a\u0430\u044f \u043f\u0430\u043d\u0435\u043b\u044c, \u0440\u044f\u0434 %1$d"

    const-string v7, "panneau r\u00e9duit, ligne %1$d"

    const-string v1, "dar panel, %1$d. sat\u0131r"

    const-string v2, "\u6298\u308a\u305f\u305f\u307f\u6642\u3001%1$d\u884c\u76ee"

    const-string v3, "\u0627\u0644\u0644\u0648\u062d\u0629 \u0627\u0644\u0645\u0635\u063a\u0651\u0631\u0629\u060c \u0627\u0644\u0635\u0641 %1$d"

    const-string v4, "kompakte Ansicht, Zeile %1$d"

    const-string v5, "panel compacto, fila %1$d"

    invoke-static/range {v0 .. v7}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelLabels;->choose(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 168
    :pswitch_602
    move-object v0, p0

    const-string v6, "\u043a\u0440\u0443\u0433, \u0440\u044f\u0434 %1$d"

    const-string v7, "cercle, ligne %1$d"

    const-string v1, "daire, %1$d. sat\u0131r"

    const-string v2, "\u5186\u5f62\u3001%1$d\u884c\u76ee"

    const-string v3, "\u062f\u0627\u0626\u0631\u0629\u060c \u0627\u0644\u0635\u0641 %1$d"

    const-string v4, "Kreis, Zeile %1$d"

    const-string v5, "c\u00edrculo, fila %1$d"

    invoke-static/range {v0 .. v7}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelLabels;->choose(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 166
    :pswitch_616
    move-object v0, p0

    const-string v6, "\u043a\u0440\u0443\u043f\u043d\u0430\u044f \u043f\u043b\u0438\u0442\u043a\u0430, \u0440\u044f\u0434 %1$d \u0441\u043f\u0440\u0430\u0432\u0430"

    const-string v7, "grand bouton, ligne %1$d \u00e0 droite"

    const-string v1, "b\u00fcy\u00fck kutucuk, %1$d. sat\u0131r sa\u011f"

    const-string v2, "\u5927\u304d\u3044\u30bf\u30a4\u30eb\u3001%1$d\u884c\u76ee\u53f3"

    const-string v3, "\u0645\u0631\u0628\u0639 \u0643\u0628\u064a\u0631\u060c \u0627\u0644\u0635\u0641 %1$d \u064a\u0645\u064a\u0646\u064b\u0627"

    const-string v4, "gro\u00dfe Kachel, Zeile %1$d rechts"

    const-string v5, "bot\u00f3n grande, fila %1$d derecha"

    invoke-static/range {v0 .. v7}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelLabels;->choose(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 164
    :pswitch_62a
    move-object v0, p0

    const-string v6, "\u043a\u0440\u0443\u043f\u043d\u0430\u044f \u043f\u043b\u0438\u0442\u043a\u0430, \u0440\u044f\u0434 %1$d \u0441\u043b\u0435\u0432\u0430"

    const-string v7, "grand bouton, ligne %1$d \u00e0 gauche"

    const-string v1, "b\u00fcy\u00fck kutucuk, %1$d. sat\u0131r sol"

    const-string v2, "\u5927\u304d\u3044\u30bf\u30a4\u30eb\u3001%1$d\u884c\u76ee\u5de6"

    const-string v3, "\u0645\u0631\u0628\u0639 \u0643\u0628\u064a\u0631\u060c \u0627\u0644\u0635\u0641 %1$d \u064a\u0633\u0627\u0631\u064b\u0627"

    const-string v4, "gro\u00dfe Kachel, Zeile %1$d links"

    const-string v5, "bot\u00f3n grande, fila %1$d izquierda"

    invoke-static/range {v0 .. v7}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelLabels;->choose(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 162
    :pswitch_63e
    move-object v0, p0

    const-string v6, "\u0412\u0441\u0435"

    const-string v7, "Tous"

    const-string v1, "T\u00fcm\u00fc"

    const-string v2, "\u3059\u3079\u3066"

    const-string v3, "\u0627\u0644\u0643\u0644"

    const-string v4, "Alle"

    const-string v5, "Todos"

    invoke-static/range {v0 .. v7}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelLabels;->choose(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 160
    :pswitch_652
    move-object v0, p0

    const-string v6, "\u0441\u044e\u0434\u0430 \u0434\u043b\u044f \u0443\u0434\u0430\u043b\u0435\u043d\u0438\u044f"

    const-string v7, "d\u00e9posez ici pour retirer"

    const-string v1, "kald\u0131rmak i\u00e7in b\u0131rak"

    const-string v2, "\u3053\u3053\u306b\u30c9\u30ed\u30c3\u30d7\u3057\u3066\u524a\u9664"

    const-string v3, "\u0623\u0641\u0644\u062a \u0647\u0646\u0627 \u0644\u0644\u0625\u0632\u0627\u0644\u0629"

    const-string v4, "hier zum Entfernen ablegen"

    const-string v5, "suelta aqu\u00ed para quitar"

    invoke-static/range {v0 .. v7}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelLabels;->choose(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 158
    :pswitch_666
    move-object v0, p0

    const-string v6, "\u043d\u0430\u0436\u043c\u0438\u0442\u0435 \u0438\u043b\u0438 \u0442\u044f\u043d\u0438\u0442\u0435 \u0432\u0432\u0435\u0440\u0445"

    const-string v7, "appuyez ou faites glisser"

    const-string v1, "dokun veya yukar\u0131 s\u00fcr\u00fckle"

    const-string v2, "\u30bf\u30c3\u30d7\u3067\u8ffd\u52a0\u3001\u307e\u305f\u306f\u4e0a\u306b\u30c9\u30e9\u30c3\u30b0"

    const-string v3, "\u0627\u0646\u0642\u0631 \u0644\u0644\u0625\u0636\u0627\u0641\u0629 \u0623\u0648 \u0627\u0633\u062d\u0628 \u0644\u0623\u0639\u0644\u0649"

    const-string v4, "antippen oder hochziehen"

    const-string v5, "toca o arrastra arriba"

    invoke-static/range {v0 .. v7}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelLabels;->choose(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 156
    :pswitch_67a
    move-object v0, p0

    const-string v6, "\u0414\u043e\u0441\u0442\u0443\u043f\u043d\u043e"

    const-string v7, "Disponibles"

    const-string v1, "Mevcut"

    const-string v2, "\u5229\u7528\u53ef\u80fd"

    const-string v3, "\u0645\u062a\u0627\u062d"

    const-string v4, "Verf\u00fcgbar"

    const-string v5, "Disponibles"

    invoke-static/range {v0 .. v7}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelLabels;->choose(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 154
    :pswitch_68e
    move-object v0, p0

    const-string v6, "\u041a \u0441\u043e\u0435\u0434\u0438\u043d\u0435\u043d\u0438\u044e"

    const-string v7, "Vers jonction"

    const-string v1, "Ba\u011flant\u0131ya"

    const-string v2, "\u63a5\u7d9a\u4f4d\u7f6e\u3078"

    const-string v3, "\u0625\u0644\u0649 \u0646\u0642\u0637\u0629 \u0631\u0628\u0637"

    const-string v4, "Zur Verbindung"

    const-string v5, "A la uni\u00f3n"

    invoke-static/range {v0 .. v7}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelLabels;->choose(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 152
    :pswitch_6a2
    move-object v0, p0

    const-string v6, "\u0441\u043e\u0435\u0434\u0438\u043d\u0435\u043d\u0438\u0435 %1$d"

    const-string v7, "jonction %1$d"

    const-string v1, "ba\u011flant\u0131 %1$d"

    const-string v2, "\u63a5\u7d9a\u4f4d\u7f6e%1$d"

    const-string v3, "\u0646\u0642\u0637\u0629 \u0627\u0644\u0631\u0628\u0637 %1$d"

    const-string v4, "Verbindung %1$d"

    const-string v5, "uni\u00f3n %1$d"

    invoke-static/range {v0 .. v7}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelLabels;->choose(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 150
    :pswitch_6b6
    move-object v0, p0

    const-string v6, "\u0434\u043b\u044f \u0441\u043e\u0435\u0434\u0438\u043d\u0435\u043d\u0438\u044f %1$d"

    const-string v7, "pour la jonction %1$d"

    const-string v1, "ba\u011flant\u0131 %1$d i\u00e7in"

    const-string v2, "\u63a5\u7d9a\u4f4d\u7f6e%1$d\u7528"

    const-string v3, "\u0644\u0646\u0642\u0637\u0629 \u0627\u0644\u0631\u0628\u0637 %1$d"

    const-string v4, "f\u00fcr Verbindung %1$d"

    const-string v5, "para uni\u00f3n %1$d"

    invoke-static/range {v0 .. v7}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelLabels;->choose(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 148
    :pswitch_6ca
    move-object v0, p0

    const-string v6, "\u0412\u044b\u0431\u0435\u0440\u0438\u0442\u0435 \u0432\u043d\u0438\u0437\u0443 \u043f\u043b\u0438\u0442\u043a\u0443 \u0434\u043b\u044f \u0441\u043e\u0435\u0434\u0438\u043d\u0435\u043d\u0438\u044f %1$d."

    const-string v7, "Choisissez ci-dessous un bouton pour la jonction %1$d."

    const-string v1, "Ba\u011flant\u0131 %1$d i\u00e7in a\u015fa\u011f\u0131dan bir kutucuk se\u00e7in."

    const-string v2, "\u63a5\u7d9a\u4f4d\u7f6e%1$d\u306e\u30bf\u30a4\u30eb\u3092\u4e0b\u304b\u3089\u9078\u629e\u3057\u3066\u304f\u3060\u3055\u3044\u3002"

    const-string v3, "\u0627\u062e\u062a\u0631 \u0645\u0631\u0628\u0639\u064b\u0627 \u0623\u062f\u0646\u0627\u0647 \u0644\u0646\u0642\u0637\u0629 \u0627\u0644\u0631\u0628\u0637 %1$d."

    const-string v4, "Unten eine Kachel f\u00fcr Verbindung %1$d w\u00e4hlen."

    const-string v5, "Elige abajo un bot\u00f3n para la uni\u00f3n %1$d."

    invoke-static/range {v0 .. v7}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelLabels;->choose(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 146
    :pswitch_6de
    move-object v0, p0

    const-string v6, "\u0412\u044b\u0431\u0440\u0430\u043d\u043e: %1$s. \u041c\u043e\u0436\u043d\u043e \u043f\u043e\u043c\u0435\u0441\u0442\u0438\u0442\u044c \u0432 \u043e\u0442\u043c\u0435\u0447\u0435\u043d\u043d\u044b\u0435 \u0441\u043e\u0435\u0434\u0438\u043d\u0435\u043d\u0438\u044f."

    const-string v7, "S\u00e9lection : %1$s. Les jonctions marqu\u00e9es peuvent l\u2019accueillir."

    const-string v1, "%1$s se\u00e7ildi. \u0130\u015faretli ba\u011flant\u0131lara yerle\u015ftirilebilir."

    const-string v2, "%1$s\u3092\u9078\u629e\u3057\u307e\u3057\u305f\u3002\u5370\u306e\u3042\u308b\u63a5\u7d9a\u4f4d\u7f6e\u306b\u914d\u7f6e\u3067\u304d\u307e\u3059\u3002"

    const-string v3, "\u062a\u0645 \u062a\u062d\u062f\u064a\u062f %1$s. \u064a\u0645\u0643\u0646\u0643 \u0648\u0636\u0639\u0647 \u0641\u064a \u0646\u0642\u0627\u0637 \u0627\u0644\u0631\u0628\u0637 \u0627\u0644\u0645\u0645\u064a\u0632\u0629."

    const-string v4, "%1$s ausgew\u00e4hlt. An markierten Verbindungen platzierbar."

    const-string v5, "Selecci\u00f3n: %1$s. Puedes colocarla en las uniones marcadas."

    invoke-static/range {v0 .. v7}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelLabels;->choose(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 144
    :pswitch_6f2
    move-object v0, p0

    const-string v6, "\u0412\u044b\u0431\u0440\u0430\u043d\u043e: %1$s."

    const-string v7, "S\u00e9lection : %1$s."

    const-string v1, "%1$s se\u00e7ildi."

    const-string v2, "%1$s\u3092\u9078\u629e\u3057\u307e\u3057\u305f\u3002"

    const-string v3, "\u062a\u0645 \u062a\u062d\u062f\u064a\u062f %1$s."

    const-string v4, "%1$s ausgew\u00e4hlt."

    const-string v5, "Selecci\u00f3n: %1$s."

    invoke-static/range {v0 .. v7}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelLabels;->choose(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 142
    :pswitch_706
    move-object v0, p0

    const-string v6, "\u0423\u0434\u0435\u0440\u0436\u0438\u0432\u0430\u0439\u0442\u0435 \u0434\u043b\u044f \u043f\u0435\u0440\u0435\u043c\u0435\u0449\u0435\u043d\u0438\u044f. \u041d\u0430\u0436\u043c\u0438\u0442\u0435 \u0434\u043b\u044f \u043d\u0430\u0441\u0442\u0440\u043e\u0435\u043a."

    const-string v7, "Maintenez un bouton pour le d\u00e9placer. Appuyez dessus pour ses options."

    const-string v1, "Ta\u015f\u0131mak i\u00e7in bas\u0131l\u0131 tutun. Se\u00e7enekler i\u00e7in dokunun."

    const-string v2, "\u9577\u62bc\u3057\u3067\u79fb\u52d5\u3001\u30bf\u30c3\u30d7\u3067\u30aa\u30d7\u30b7\u30e7\u30f3\u3092\u8868\u793a\u3057\u307e\u3059\u3002"

    const-string v3, "\u0627\u0636\u063a\u0637 \u0645\u0637\u0648\u0644\u064b\u0627 \u0644\u0646\u0642\u0644 \u0627\u0644\u0645\u0631\u0628\u0639. \u0627\u0646\u0642\u0631 \u0644\u0639\u0631\u0636 \u0627\u0644\u062e\u064a\u0627\u0631\u0627\u062a."

    const-string v4, "Zum Verschieben gedr\u00fcckt halten. F\u00fcr Optionen antippen."

    const-string v5, "Mant\u00e9n pulsado para mover. Toca para ver opciones."

    invoke-static/range {v0 .. v7}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelLabels;->choose(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 140
    :pswitch_71a
    move-object v0, p0

    const-string v6, "\u041f\u0435\u0440\u0435\u0442\u0430\u0449\u0438\u0442\u0435 \u0441\u044e\u0434\u0430 \u0434\u043b\u044f \u0441\u043e\u0437\u0434\u0430\u043d\u0438\u044f \u043a\u0440\u0443\u0433\u0430"

    const-string v7, "D\u00e9posez ici pour en faire un cercle"

    const-string v1, "Daire i\u00e7in buraya b\u0131rak\u0131n"

    const-string v2, "\u3053\u3053\u306b\u30c9\u30ed\u30c3\u30d7\u3057\u3066\u5186\u5f62\u306b\u5909\u66f4"

    const-string v3, "\u0623\u0641\u0644\u062a \u0627\u0644\u0645\u0631\u0628\u0639 \u0647\u0646\u0627 \u0644\u064a\u0635\u0628\u062d \u062f\u0627\u0626\u0631\u0629"

    const-string v4, "F\u00fcr Kreisform hier ablegen"

    const-string v5, "Suelta aqu\u00ed para crear un c\u00edrculo"

    invoke-static/range {v0 .. v7}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelLabels;->choose(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 138
    :pswitch_72e
    move-object v0, p0

    const-string v6, "\u041f\u0435\u0440\u0435\u0442\u0430\u0449\u0438\u0442\u0435 \u0441\u044e\u0434\u0430 \u0434\u043b\u044f \u0443\u0432\u0435\u043b\u0438\u0447\u0435\u043d\u0438\u044f"

    const-string v7, "D\u00e9posez un bouton ici pour l\u2019agrandir"

    const-string v1, "B\u00fcy\u00fctmek i\u00e7in buraya b\u0131rak\u0131n"

    const-string v2, "\u3053\u3053\u306b\u30c9\u30ed\u30c3\u30d7\u3057\u3066\u62e1\u5927"

    const-string v3, "\u0623\u0641\u0644\u062a \u0627\u0644\u0645\u0631\u0628\u0639 \u0647\u0646\u0627 \u0644\u062a\u0643\u0628\u064a\u0631\u0647"

    const-string v4, "Zum Vergr\u00f6\u00dfern hier ablegen"

    const-string v5, "Suelta aqu\u00ed para ampliar"

    invoke-static/range {v0 .. v7}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelLabels;->choose(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 136
    :pswitch_742
    move-object v0, p0

    const-string v6, "\u0442\u044f\u043d\u0438\u0442\u0435 \u0434\u043b\u044f \u0441\u043e\u0440\u0442\u0438\u0440\u043e\u0432\u043a\u0438"

    const-string v7, "glissez pour r\u00e9organiser"

    const-string v1, "s\u00fcr\u00fckleyip s\u0131rala"

    const-string v2, "\u30c9\u30e9\u30c3\u30b0\u3067\u4e26\u3079\u66ff\u3048"

    const-string v3, "\u0627\u0633\u062d\u0628 \u0644\u0644\u062a\u0631\u062a\u064a\u0628"

    const-string v4, "zum Sortieren ziehen"

    const-string v5, "arrastra para ordenar"

    invoke-static/range {v0 .. v7}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelLabels;->choose(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 134
    :pswitch_756
    move-object v0, p0

    const-string v6, "\u041a\u0440\u0443\u0433\u0438"

    const-string v7, "Cercles"

    const-string v1, "Daireler"

    const-string v2, "\u5186\u5f62"

    const-string v3, "\u062f\u0648\u0627\u0626\u0631"

    const-string v4, "Kreise"

    const-string v5, "C\u00edrculos"

    invoke-static/range {v0 .. v7}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelLabels;->choose(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 132
    :pswitch_76a
    move-object v0, p0

    const-string v6, "\u041a\u0440\u0443\u043f\u043d\u044b\u0435"

    const-string v7, "Grands"

    const-string v1, "B\u00fcy\u00fck kutucuklar"

    const-string v2, "\u5927\u304d\u3044\u30bf\u30a4\u30eb"

    const-string v3, "\u0645\u0631\u0628\u0639\u0627\u062a \u0643\u0628\u064a\u0631\u0629"

    const-string v4, "Gro\u00dfe Kacheln"

    const-string v5, "Grandes"

    invoke-static/range {v0 .. v7}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelLabels;->choose(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 130
    :pswitch_77e
    move-object v0, p0

    const-string v6, "\u041a\u0440\u0430\u0442\u043a\u0430\u044f \u043f\u0430\u043d\u0435\u043b\u044c, \u0441\u0432\u043e\u0431\u043e\u0434\u043d\u043e\u0435 \u043c\u0435\u0441\u0442\u043e"

    const-string v7, "Panneau r\u00e9duit, place libre"

    const-string v1, "Dar panel, bo\u015f konum"

    const-string v2, "\u6298\u308a\u305f\u305f\u307f\u6642\u3001\u7a7a\u304d"

    const-string v3, "\u0627\u0644\u0644\u0648\u062d\u0629 \u0627\u0644\u0645\u0635\u063a\u0651\u0631\u0629\u060c \u0645\u0648\u0636\u0639 \u0641\u0627\u0631\u063a"

    const-string v4, "Kompakte Ansicht, freier Platz"

    const-string v5, "Panel compacto, posici\u00f3n libre"

    invoke-static/range {v0 .. v7}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelLabels;->choose(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 128
    :pswitch_792
    move-object v0, p0

    const-string v6, "%1$s, \u043a\u0440\u0430\u0442\u043a\u0430\u044f \u043f\u0430\u043d\u0435\u043b\u044c, \u043c\u0435\u0441\u0442\u043e %2$d"

    const-string v7, "%1$s, panneau r\u00e9duit, position %2$d"

    const-string v1, "%1$s, dar panel, %2$d. konum"

    const-string v2, "%1$s\u3001\u6298\u308a\u305f\u305f\u307f\u6642\u3001%2$d\u756a\u76ee"

    const-string v3, "%1$s\u060c \u0627\u0644\u0644\u0648\u062d\u0629 \u0627\u0644\u0645\u0635\u063a\u0651\u0631\u0629\u060c \u0627\u0644\u0645\u0648\u0636\u0639 %2$d"

    const-string v4, "%1$s, kompakte Ansicht, Platz %2$d"

    const-string v5, "%1$s, panel compacto, posici\u00f3n %2$d"

    invoke-static/range {v0 .. v7}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelLabels;->choose(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 126
    :pswitch_7a6
    move-object v0, p0

    const-string v6, "\u0411\u043e\u043b\u044c\u0448\u0435 \u0440\u044f\u0434\u043e\u0432"

    const-string v7, "Plus de lignes"

    const-string v1, "Daha \u00e7ok sat\u0131r"

    const-string v2, "\u884c\u3092\u5897\u3084\u3059"

    const-string v3, "\u0632\u064a\u0627\u062f\u0629 \u0627\u0644\u0635\u0641\u0648\u0641"

    const-string v4, "Mehr Zeilen"

    const-string v5, "M\u00e1s filas"

    invoke-static/range {v0 .. v7}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelLabels;->choose(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 124
    :pswitch_7ba
    move-object v0, p0

    const-string v6, "\u041c\u0435\u043d\u044c\u0448\u0435 \u0440\u044f\u0434\u043e\u0432"

    const-string v7, "Moins de lignes"

    const-string v1, "Daha az sat\u0131r"

    const-string v2, "\u884c\u3092\u6e1b\u3089\u3059"

    const-string v3, "\u062a\u0642\u0644\u064a\u0644 \u0627\u0644\u0635\u0641\u0648\u0641"

    const-string v4, "Weniger Zeilen"

    const-string v5, "Menos filas"

    invoke-static/range {v0 .. v7}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelLabels;->choose(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 122
    :pswitch_7ce
    move-object v0, p0

    const-string v6, "\u0411\u043e\u043b\u044c\u0448\u0435 \u043f\u043b\u0438\u0442\u043e\u043a \u0432 \u0440\u044f\u0434\u0443"

    const-string v7, "Plus de boutons par ligne"

    const-string v1, "Sat\u0131rda daha \u00e7ok kutucuk"

    const-string v2, "\u5404\u884c\u306e\u30bf\u30a4\u30eb\u3092\u5897\u3084\u3059"

    const-string v3, "\u0632\u064a\u0627\u062f\u0629 \u0645\u0631\u0628\u0639\u0627\u062a \u0627\u0644\u0635\u0641"

    const-string v4, "Mehr Kacheln pro Zeile"

    const-string v5, "M\u00e1s botones por fila"

    invoke-static/range {v0 .. v7}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelLabels;->choose(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 120
    :pswitch_7e2
    move-object v0, p0

    const-string v6, "\u041c\u0435\u043d\u044c\u0448\u0435 \u043f\u043b\u0438\u0442\u043e\u043a \u0432 \u0440\u044f\u0434\u0443"

    const-string v7, "Moins de boutons par ligne"

    const-string v1, "Sat\u0131rda daha az kutucuk"

    const-string v2, "\u5404\u884c\u306e\u30bf\u30a4\u30eb\u3092\u6e1b\u3089\u3059"

    const-string v3, "\u062a\u0642\u0644\u064a\u0644 \u0645\u0631\u0628\u0639\u0627\u062a \u0627\u0644\u0635\u0641"

    const-string v4, "Weniger Kacheln pro Zeile"

    const-string v5, "Menos botones por fila"

    invoke-static/range {v0 .. v7}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelLabels;->choose(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 118
    :pswitch_7f6
    move-object v0, p0

    const-string v6, "\u0420\u044f\u0434\u044b"

    const-string v7, "Lignes"

    const-string v1, "Sat\u0131r"

    const-string v2, "\u884c\u6570"

    const-string v3, "\u0627\u0644\u0635\u0641\u0648\u0641"

    const-string v4, "Zeilen"

    const-string v5, "Filas"

    invoke-static/range {v0 .. v7}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelLabels;->choose(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 116
    :pswitch_80a
    move-object v0, p0

    const-string v6, "\u0412 \u0440\u044f\u0434\u0443"

    const-string v7, "Par ligne"

    const-string v1, "S\u0131rada"

    const-string v2, "\u5404\u884c"

    const-string v3, "\u0644\u0643\u0644 \u0635\u0641"

    const-string v4, "Pro Zeile"

    const-string v5, "Por fila"

    invoke-static/range {v0 .. v7}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelLabels;->choose(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 114
    :pswitch_81e
    move-object v0, p0

    const-string v6, "\u043d\u0435\u0442 \u043c\u0435\u0441\u0442\u0430 \u043d\u0430 \u043f\u0430\u043d\u0435\u043b\u0438"

    const-string v7, "aucune place libre dans le panneau"

    const-string v1, "panelde yer yok"

    const-string v2, "\u7a7a\u304d\u304c\u3042\u308a\u307e\u305b\u3093"

    const-string v3, "\u0644\u0627 \u062a\u0648\u062c\u062f \u0645\u0633\u0627\u062d\u0629 \u0641\u064a \u0627\u0644\u0644\u0648\u062d\u0629"

    const-string v4, "kein Platz im Panel"

    const-string v5, "panel lleno"

    invoke-static/range {v0 .. v7}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelLabels;->choose(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 112
    :pswitch_832
    move-object v0, p0

    const-string v6, "\u042d\u0442\u043e \u043f\u0435\u0440\u0432\u044b\u0435 \u043f\u043b\u0438\u0442\u043a\u0438 \u043f\u043e\u043b\u043d\u043e\u0439 \u043f\u0430\u043d\u0435\u043b\u0438. \u0414\u043e\u0431\u0430\u0432\u044c\u0442\u0435, \u043f\u0435\u0440\u0435\u043c\u0435\u0441\u0442\u0438\u0442\u0435 \u0438\u043b\u0438 \u0443\u0434\u0430\u043b\u0438\u0442\u0435 \u043f\u043b\u0438\u0442\u043a\u0443, \u0447\u0442\u043e\u0431\u044b \u043d\u0430\u0441\u0442\u0440\u043e\u0438\u0442\u044c \u044d\u0442\u0443 \u043f\u0430\u043d\u0435\u043b\u044c \u043e\u0442\u0434\u0435\u043b\u044c\u043d\u043e."

    const-string v7, "Voici les premiers boutons du panneau d\u00e9velopp\u00e9. Ajoutez, d\u00e9placez ou retirez-en un pour que ce panneau ait ses propres boutons."

    const-string v1, "Bunlar geni\u015f panelin ilk kutucuklar\u0131d\u0131r. Bu paneli \u00f6zelle\u015ftirmek i\u00e7in bir kutucuk ekleyin, ta\u015f\u0131y\u0131n veya kald\u0131r\u0131n."

    const-string v2, "\u5c55\u958b\u6642\u306e\u5148\u982d\u306e\u30bf\u30a4\u30eb\u3067\u3059\u3002\u8ffd\u52a0\u3001\u79fb\u52d5\u3001\u524a\u9664\u3059\u308b\u3068\u3001\u3053\u306e\u30d1\u30cd\u30eb\u5c02\u7528\u306e\u914d\u7f6e\u306b\u306a\u308a\u307e\u3059\u3002"

    const-string v3, "\u0647\u0630\u0647 \u0623\u0648\u0644 \u0645\u0631\u0628\u0639\u0627\u062a \u0627\u0644\u0644\u0648\u062d\u0629 \u0627\u0644\u0645\u0648\u0633\u0651\u0639\u0629. \u0623\u0636\u0641 \u0645\u0631\u0628\u0639\u064b\u0627 \u0623\u0648 \u0627\u0646\u0642\u0644\u0647 \u0623\u0648 \u0623\u0632\u0644\u0647 \u0644\u062a\u062e\u0635\u064a\u0635 \u0647\u0630\u0647 \u0627\u0644\u0644\u0648\u062d\u0629."

    const-string v4, "Dies sind die ersten Kacheln der erweiterten Ansicht. F\u00fcge eine Kachel hinzu, verschiebe oder entferne sie f\u00fcr eine eigene Belegung."

    const-string v5, "Son los primeros botones del panel ampliado. A\u00f1ade, mueve o quita uno para personalizar este panel."

    invoke-static/range {v0 .. v7}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelLabels;->choose(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 110
    :pswitch_846
    move-object v0, p0

    const-string v6, "\u041a\u0430\u043a \u0432 \u043f\u043e\u043b\u043d\u043e\u0439"

    const-string v7, "Suivre le panneau d\u00e9velopp\u00e9"

    const-string v1, "Geni\u015f paneli izle"

    const-string v2, "\u5c55\u958b\u6642\u3068\u9023\u52d5"

    const-string v3, "\u0627\u062a\u0628\u0627\u0639 \u0627\u0644\u0644\u0648\u062d\u0629 \u0627\u0644\u0645\u0648\u0633\u0651\u0639\u0629"

    const-string v4, "Wie erweitert"

    const-string v5, "Igual que ampliado"

    invoke-static/range {v0 .. v7}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelLabels;->choose(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 108
    :pswitch_85a
    move-object v0, p0

    const-string v6, "\u041f\u043b\u0438\u0442\u043a\u0438"

    const-string v7, "Boutons"

    const-string v1, "Kutucuklar"

    const-string v2, "\u30bf\u30a4\u30eb"

    const-string v3, "\u0627\u0644\u0645\u0631\u0628\u0639\u0627\u062a"

    const-string v4, "Kacheln"

    const-string v5, "Botones"

    invoke-static/range {v0 .. v7}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelLabels;->choose(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 106
    :pswitch_86e
    move-object v0, p0

    const-string v6, "\u041a\u0440\u0430\u0442\u043a\u0430\u044f"

    const-string v7, "R\u00e9duit"

    const-string v1, "Dar"

    const-string v2, "\u6298\u308a\u305f\u305f\u307f\u6642"

    const-string v3, "\u0645\u0635\u063a\u0651\u0631"

    const-string v4, "Kompakt"

    const-string v5, "Compacto"

    invoke-static/range {v0 .. v7}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelLabels;->choose(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 104
    :pswitch_882
    move-object v0, p0

    const-string v6, "\u041f\u043e\u043b\u043d\u0430\u044f"

    const-string v7, "D\u00e9velopp\u00e9"

    const-string v1, "Geni\u015f"

    const-string v2, "\u5c55\u958b\u6642"

    const-string v3, "\u0645\u0648\u0633\u0651\u0639"

    const-string v4, "Erweitert"

    const-string v5, "Ampliado"

    invoke-static/range {v0 .. v7}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelLabels;->choose(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 102
    :pswitch_896
    move-object v0, p0

    const-string v6, "\u0413\u043e\u0442\u043e\u0432\u043e"

    const-string v7, "Termin\u00e9"

    const-string v1, "Bitti"

    const-string v2, "\u5b8c\u4e86"

    const-string v3, "\u062a\u0645"

    const-string v4, "Fertig"

    const-string v5, "Hecho"

    invoke-static/range {v0 .. v7}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelLabels;->choose(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 100
    :pswitch_8aa
    move-object v0, p0

    const-string v6, "\u041d\u0430\u0436\u043c\u0438\u0442\u0435 \u0434\u043b\u044f \u0438\u0437\u043c\u0435\u043d\u0435\u043d\u0438\u044f \u043f\u043b\u0438\u0442\u043e\u043a"

    const-string v7, "Appuyez pour modifier les boutons"

    const-string v1, "Kutucuklar\u0131 d\u00fczenlemek i\u00e7in dokunun"

    const-string v2, "\u30bf\u30c3\u30d7\u3057\u3066\u30bf\u30a4\u30eb\u3092\u7de8\u96c6"

    const-string v3, "\u0627\u0646\u0642\u0631 \u0644\u062a\u0639\u062f\u064a\u0644 \u0627\u0644\u0645\u0631\u0628\u0639\u0627\u062a"

    const-string v4, "Zum Bearbeiten der Kacheln tippen"

    const-string v5, "Toca para editar los botones"

    invoke-static/range {v0 .. v7}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelLabels;->choose(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 98
    :pswitch_8be
    move-object v0, p0

    const-string v6, "\u0421\u043e\u0435\u0434\u0438\u043d\u0435\u043d\u0438\u0435 %1$s, \u043f\u0443\u0441\u0442\u043e"

    const-string v7, "Jonction %1$s, vide"

    const-string v1, "Ba\u011flant\u0131 %1$s, bo\u015f"

    const-string v2, "\u63a5\u7d9a\u4f4d\u7f6e%1$s\u3001\u7a7a\u304d"

    const-string v3, "\u0646\u0642\u0637\u0629 \u0627\u0644\u0631\u0628\u0637 %1$s\u060c \u0641\u0627\u0631\u063a\u0629"

    const-string v4, "Verbindung %1$s, leer"

    const-string v5, "Uni\u00f3n %1$s, vac\u00eda"

    invoke-static/range {v0 .. v7}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelLabels;->choose(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 96
    :pswitch_8d2
    move-object v0, p0

    const-string v6, "%1$s, \u0441\u043e\u0435\u0434\u0438\u043d\u0435\u043d\u0438\u0435 %2$s"

    const-string v7, "%1$s, jonction %2$s"

    const-string v1, "%1$s, ba\u011flant\u0131 %2$s"

    const-string v2, "%1$s\u3001\u63a5\u7d9a\u4f4d\u7f6e%2$s"

    const-string v3, "%1$s\u060c \u0646\u0642\u0637\u0629 \u0627\u0644\u0631\u0628\u0637 %2$s"

    const-string v4, "%1$s, Verbindung %2$s"

    const-string v5, "%1$s, uni\u00f3n %2$s"

    invoke-static/range {v0 .. v7}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelLabels;->choose(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 94
    :pswitch_8e6
    move-object v0, p0

    const-string v6, "\u0412\u043a\u043b\u0430\u0434\u043a\u0430"

    const-string v7, "Onglet"

    const-string v1, "Sekme"

    const-string v2, "\u30bf\u30d6"

    const-string v3, "\u0639\u0644\u0627\u0645\u0629 \u062a\u0628\u0648\u064a\u0628"

    const-string v4, "Tab"

    const-string v5, "Pesta\u00f1a"

    invoke-static/range {v0 .. v7}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelLabels;->choose(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 92
    :pswitch_8fa
    move-object v0, p0

    const-string v6, "\u0421\u0442\u0440\u0430\u043d\u0438\u0446\u0430 \u0441\u043f\u0440\u0430\u0432\u0430"

    const-string v7, "Page de droite"

    const-string v1, "Sa\u011fdaki sayfa"

    const-string v2, "\u53f3\u306e\u30da\u30fc\u30b8"

    const-string v3, "\u0627\u0644\u0635\u0641\u062d\u0629 \u0627\u0644\u064a\u0645\u0646\u0649"

    const-string v4, "Seite rechts"

    const-string v5, "P\u00e1gina derecha"

    invoke-static/range {v0 .. v7}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelLabels;->choose(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 90
    :pswitch_90e
    move-object v0, p0

    const-string v6, "\u0421\u0442\u0440\u0430\u043d\u0438\u0446\u0430 \u0441\u043b\u0435\u0432\u0430"

    const-string v7, "Page de gauche"

    const-string v1, "Soldaki sayfa"

    const-string v2, "\u5de6\u306e\u30da\u30fc\u30b8"

    const-string v3, "\u0627\u0644\u0635\u0641\u062d\u0629 \u0627\u0644\u064a\u0633\u0631\u0649"

    const-string v4, "Seite links"

    const-string v5, "P\u00e1gina izquierda"

    invoke-static/range {v0 .. v7}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelLabels;->choose(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 88
    :pswitch_922
    move-object v0, p0

    const-string v6, "\u0421\u0442\u0440\u0430\u043d\u0438\u0446\u0430 %1$s \u0438\u0437 %2$s"

    const-string v7, "Page %1$s sur %2$s"

    const-string v1, "%2$s sayfadan %1$s. sayfa"

    const-string v2, "\u5168%2$s\u30da\u30fc\u30b8\u4e2d%1$s\u30da\u30fc\u30b8\u76ee"

    const-string v3, "\u0627\u0644\u0635\u0641\u062d\u0629 %1$s \u0645\u0646 %2$s"

    const-string v4, "Seite %1$s von %2$s"

    const-string v5, "P\u00e1gina %1$s de %2$s"

    invoke-static/range {v0 .. v7}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelLabels;->choose(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 86
    :pswitch_936
    move-object v0, p0

    const-string v6, "\u041f\u043b\u0438\u0442\u043a\u0438 \u0431\u044b\u0441\u0442\u0440\u044b\u0445 \u043d\u0430\u0441\u0442\u0440\u043e\u0435\u043a, \u0441\u0442\u0440\u0430\u043d\u0438\u0446\u0430 %1$s \u0438\u0437 %2$s"

    const-string v7, "Raccourcis, page %1$s sur %2$s"

    const-string v1, "H\u0131zl\u0131 ayar kutucuklar\u0131, %2$s sayfadan %1$s. sayfa"

    const-string v2, "\u30af\u30a4\u30c3\u30af\u8a2d\u5b9a\u30bf\u30a4\u30eb\u3001\u5168%2$s\u30da\u30fc\u30b8\u4e2d%1$s\u30da\u30fc\u30b8\u76ee"

    const-string v3, "\u0645\u0631\u0628\u0639\u0627\u062a \u0627\u0644\u0625\u0639\u062f\u0627\u062f\u0627\u062a \u0627\u0644\u0633\u0631\u064a\u0639\u0629\u060c \u0627\u0644\u0635\u0641\u062d\u0629 %1$s \u0645\u0646 %2$s"

    const-string v4, "Schnelleinstellungen, Seite %1$s von %2$s"

    const-string v5, "Ajustes r\u00e1pidos, p\u00e1gina %1$s de %2$s"

    invoke-static/range {v0 .. v7}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelLabels;->choose(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 84
    :pswitch_94a
    move-object v0, p0

    const-string v6, "\u0421\u0442\u0440\u0430\u043d\u0438\u0446\u0430 \u0437\u0430\u043c\u0435\u0442\u043e\u043a"

    const-string v7, "Page des notes"

    const-string v1, "Notlar sayfas\u0131"

    const-string v2, "\u30e1\u30e2\u30da\u30fc\u30b8"

    const-string v3, "\u0635\u0641\u062d\u0629 \u0627\u0644\u0645\u0644\u0627\u062d\u0638\u0627\u062a"

    const-string v4, "Notizseite"

    const-string v5, "P\u00e1gina de notas"

    invoke-static/range {v0 .. v7}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelLabels;->choose(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 82
    :pswitch_95e
    move-object v0, p0

    const-string v6, "\u0426\u0432\u0435\u0442 %1$s"

    const-string v7, "Couleur %1$s"

    const-string v1, "Renk %1$s"

    const-string v2, "\u8272 %1$s"

    const-string v3, "\u0627\u0644\u0644\u0648\u0646 %1$s"

    const-string v4, "Farbe %1$s"

    const-string v5, "Color %1$s"

    invoke-static/range {v0 .. v7}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelLabels;->choose(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 80
    :pswitch_972
    move-object v0, p0

    const-string v6, "\u0414\u043e\u0441\u0442\u0438\u0433\u043d\u0443\u0442 \u043f\u0440\u0435\u0434\u0435\u043b \u0437\u0430\u043c\u0435\u0442\u043e\u043a (%1$s)."

    const-string v7, "Limite de %1$s notes atteinte."

    const-string v1, "%1$s not s\u0131n\u0131r\u0131na ula\u015f\u0131ld\u0131."

    const-string v2, "\u30e1\u30e2\u306e\u4e0a\u9650\uff08%1$s\u4ef6\uff09\u306b\u9054\u3057\u307e\u3057\u305f\u3002"

    const-string v3, "\u0628\u0644\u063a\u062a \u0627\u0644\u062d\u062f \u0627\u0644\u0623\u0642\u0635\u0649 \u0644\u0644\u0645\u0644\u0627\u062d\u0638\u0627\u062a (%1$s)."

    const-string v4, "H\u00f6chstzahl von %1$s Notizen erreicht."

    const-string v5, "Has alcanzado el l\u00edmite de %1$s notas."

    invoke-static/range {v0 .. v7}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelLabels;->choose(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 78
    :pswitch_986
    move-object v0, p0

    const-string v6, "\u0423\u0434\u0430\u043b\u0435\u043d\u043e \u00ab%1$s\u00bb"

    const-string v7, "\u00ab %1$s \u00bb supprim\u00e9"

    const-string v1, "\u201c%1$s\u201d kald\u0131r\u0131ld\u0131"

    const-string v2, "\u300c%1$s\u300d\u3092\u524a\u9664\u3057\u307e\u3057\u305f"

    const-string v3, "\u062a\u0645 \u062d\u0630\u0641 \u00ab%1$s\u00bb"

    const-string v4, "\u201e%1$s\u201c entfernt"

    const-string v5, "Se elimin\u00f3 \u00ab%1$s\u00bb"

    invoke-static/range {v0 .. v7}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelLabels;->choose(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 76
    :pswitch_99a
    move-object v0, p0

    const-string v6, "\u0411\u0435\u0437 \u0446\u0432\u0435\u0442\u0430"

    const-string v7, "Sans couleur"

    const-string v1, "Renksiz"

    const-string v2, "\u8272\u306a\u3057"

    const-string v3, "\u0628\u062f\u0648\u0646 \u0644\u0648\u0646"

    const-string v4, "Keine Farbe"

    const-string v5, "Sin color"

    invoke-static/range {v0 .. v7}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelLabels;->choose(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 74
    :pswitch_9ae
    move-object v0, p0

    const-string v6, "\u0421\u043d\u0430\u0447\u0430\u043b\u0430 \u0437\u0430\u0432\u0435\u0440\u0448\u0438\u0442\u0435 \u044d\u0442\u0443 \u0437\u0430\u043c\u0435\u0442\u043a\u0443"

    const-string v7, "Terminez d\u2019abord cette note"

    const-string v1, "\u00d6nce bu notu bitirin"

    const-string v2, "\u5148\u306b\u3053\u306e\u30e1\u30e2\u3092\u5b8c\u4e86\u3057\u3066\u304f\u3060\u3055\u3044"

    const-string v3, "\u0623\u0643\u0645\u0644 \u0647\u0630\u0647 \u0627\u0644\u0645\u0644\u0627\u062d\u0638\u0629 \u0623\u0648\u0644\u064b\u0627"

    const-string v4, "Zuerst diese Notiz abschlie\u00dfen"

    const-string v5, "Primero termina esta nota"

    invoke-static/range {v0 .. v7}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelLabels;->choose(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 72
    :pswitch_9c2
    move-object v0, p0

    const-string v6, "\u041d\u0435 \u0443\u0434\u0430\u043b\u043e\u0441\u044c \u0441\u043e\u0445\u0440\u0430\u043d\u0438\u0442\u044c. \u041f\u043e\u0432\u0442\u043e\u0440\u0438\u0442\u0435 \u043f\u043e\u043f\u044b\u0442\u043a\u0443."

    const-string v7, "\u00c9chec de l\u2019enregistrement. R\u00e9essayez."

    const-string v1, "Kaydedilemedi. Tekrar deneyin."

    const-string v2, "\u4fdd\u5b58\u3067\u304d\u307e\u305b\u3093\u3067\u3057\u305f\u3002\u3082\u3046\u4e00\u5ea6\u304a\u8a66\u3057\u304f\u3060\u3055\u3044\u3002"

    const-string v3, "\u062a\u0639\u0630\u0631 \u0627\u0644\u062d\u0641\u0638. \u062d\u0627\u0648\u0644 \u0645\u062c\u062f\u062f\u064b\u0627."

    const-string v4, "Speichern fehlgeschlagen. Erneut versuchen."

    const-string v5, "No se pudo guardar. Int\u00e9ntalo otra vez."

    invoke-static/range {v0 .. v7}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelLabels;->choose(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 70
    :pswitch_9d6
    move-object v0, p0

    const-string v6, "\u2713  \u0413\u043e\u0442\u043e\u0432\u043e"

    const-string v7, "\u2713  Termin\u00e9"

    const-string v1, "\u2713  Bitti"

    const-string v2, "\u2713  \u5b8c\u4e86"

    const-string v3, "\u2713  \u062a\u0645"

    const-string v4, "\u2713  Fertig"

    const-string v5, "\u2713  Hecho"

    invoke-static/range {v0 .. v7}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelLabels;->choose(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 68
    :pswitch_9ea
    move-object v0, p0

    const-string v6, "\u0417\u0430\u043a\u0440\u0435\u043f\u0438\u0442\u044c \u0432\u0432\u0435\u0440\u0445\u0443"

    const-string v7, "Garder en haut"

    const-string v1, "En \u00fcstte tut"

    const-string v2, "\u4e0a\u90e8\u306b\u56fa\u5b9a"

    const-string v3, "\u0625\u0628\u0642\u0627\u0621 \u0641\u064a \u0627\u0644\u0623\u0639\u0644\u0649"

    const-string v4, "Oben anheften"

    const-string v5, "Mantener arriba"

    invoke-static/range {v0 .. v7}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelLabels;->choose(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 66
    :pswitch_9fe
    move-object v0, p0

    const-string v6, "\u0426\u0432\u0435\u0442"

    const-string v7, "Couleur"

    const-string v1, "Renk"

    const-string v2, "\u8272"

    const-string v3, "\u0627\u0644\u0644\u0648\u0646"

    const-string v4, "Farbe"

    const-string v5, "Color"

    invoke-static/range {v0 .. v7}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelLabels;->choose(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 64
    :pswitch_a12
    move-object v0, p0

    const-string v6, "\u0417\u0430\u0432\u0435\u0440\u0448\u0438\u0442\u044c \u0440\u0435\u0434\u0430\u043a\u0442\u0438\u0440\u043e\u0432\u0430\u043d\u0438\u0435"

    const-string v7, "Arr\u00eater la modification"

    const-string v1, "D\u00fczenlemeyi durdur"

    const-string v2, "\u7de8\u96c6\u3092\u7d42\u4e86"

    const-string v3, "\u0625\u0646\u0647\u0627\u0621 \u0627\u0644\u062a\u0639\u062f\u064a\u0644"

    const-string v4, "Bearbeitung beenden"

    const-string v5, "Dejar de editar"

    invoke-static/range {v0 .. v7}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelLabels;->choose(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 62
    :pswitch_a26
    move-object v0, p0

    const-string v6, "\u041f\u0443\u043d\u043a\u0442 \u0441\u043f\u0438\u0441\u043a\u0430"

    const-string v7, "\u00c9l\u00e9ment de la liste"

    const-string v1, "Liste \u00f6\u011fesi"

    const-string v2, "\u30c1\u30a7\u30c3\u30af\u9805\u76ee"

    const-string v3, "\u0639\u0646\u0635\u0631 \u0642\u0627\u0626\u0645\u0629 \u0627\u0644\u062a\u062d\u0642\u0642"

    const-string v4, "Listeneintrag"

    const-string v5, "Elemento de la lista"

    invoke-static/range {v0 .. v7}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelLabels;->choose(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 60
    :pswitch_a3a
    move-object v0, p0

    const-string v6, "\u0417\u0430\u043a\u0440\u0435\u043f\u0438\u0442\u0435 \u0437\u0430\u043c\u0435\u0442\u043a\u0443\u2026"

    const-string v7, "\u00c9pinglez une note\u2026"

    const-string v1, "Bir \u015fey sabitleyin\u2026"

    const-string v2, "\u30e1\u30e2\u3092\u56fa\u5b9a\u2026"

    const-string v3, "\u062b\u0628\u0651\u062a \u0645\u0644\u0627\u062d\u0638\u0629\u2026"

    const-string v4, "Etwas anheften\u2026"

    const-string v5, "Fija una nota\u2026"

    invoke-static/range {v0 .. v7}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelLabels;->choose(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 58
    :pswitch_a4e
    move-object v0, p0

    const-string v6, "\u0420\u0430\u0437\u0431\u043b\u043e\u043a\u0438\u0440\u0443\u0439\u0442\u0435 \u0434\u043b\u044f \u0447\u0442\u0435\u043d\u0438\u044f"

    const-string v7, "D\u00e9verrouillez pour lire"

    const-string v1, "Okumak i\u00e7in kilidi a\u00e7\u0131n"

    const-string v2, "\u30ed\u30c3\u30af\u3092\u89e3\u9664\u3057\u3066\u8868\u793a"

    const-string v3, "\u0627\u0641\u062a\u062d \u0627\u0644\u0642\u0641\u0644 \u0644\u0644\u0642\u0631\u0627\u0621\u0629"

    const-string v4, "Zum Lesen entsperren"

    const-string v5, "Desbloquea para leer"

    invoke-static/range {v0 .. v7}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelLabels;->choose(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 56
    :pswitch_a62
    move-object v0, p0

    const-string v6, "\u041e\u0442\u043c\u0435\u043d\u0438\u0442\u044c"

    const-string v7, "Annuler"

    const-string v1, "Geri al"

    const-string v2, "\u5143\u306b\u623b\u3059"

    const-string v3, "\u062a\u0631\u0627\u062c\u0639"

    const-string v4, "R\u00fcckg\u00e4ngig"

    const-string v5, "Deshacer"

    invoke-static/range {v0 .. v7}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelLabels;->choose(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 54
    :pswitch_a76
    move-object v0, p0

    const-string v6, "\u0417\u0430\u043a\u0440\u044b\u0442\u044c"

    const-string v7, "Fermer"

    const-string v1, "Kapat"

    const-string v2, "\u9589\u3058\u308b"

    const-string v3, "\u0625\u063a\u0644\u0627\u0642"

    const-string v4, "Schlie\u00dfen"

    const-string v5, "Cerrar"

    invoke-static/range {v0 .. v7}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelLabels;->choose(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 52
    :pswitch_a8a
    move-object v0, p0

    const-string v6, "\u0411\u0443\u0444\u0435\u0440 \u043e\u0431\u043c\u0435\u043d\u0430"

    const-string v7, "Presse-papiers"

    const-string v1, "Pano"

    const-string v2, "\u30af\u30ea\u30c3\u30d7\u30dc\u30fc\u30c9"

    const-string v3, "\u0627\u0644\u062d\u0627\u0641\u0638\u0629"

    const-string v4, "Zwischenablage"

    const-string v5, "Portapapeles"

    invoke-static/range {v0 .. v7}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelLabels;->choose(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 50
    :pswitch_a9e
    move-object v0, p0

    const-string v6, "\u0417\u0430\u043c\u0435\u0442\u043a\u0430, \u0440\u0430\u0437\u0431\u043b\u043e\u043a\u0438\u0440\u0443\u0439\u0442\u0435 \u0434\u043b\u044f \u0447\u0442\u0435\u043d\u0438\u044f"

    const-string v7, "Note, d\u00e9verrouillez pour lire"

    const-string v1, "Not, okumak i\u00e7in kilidi a\u00e7\u0131n"

    const-string v2, "\u30e1\u30e2\u3001\u30ed\u30c3\u30af\u3092\u89e3\u9664\u3057\u3066\u8868\u793a"

    const-string v3, "\u0645\u0644\u0627\u062d\u0638\u0629\u060c \u0627\u0641\u062a\u062d \u0627\u0644\u0642\u0641\u0644 \u0644\u0644\u0642\u0631\u0627\u0621\u0629"

    const-string v4, "Notiz, zum Lesen entsperren"

    const-string v5, "Nota, desbloquea para leer"

    invoke-static/range {v0 .. v7}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelLabels;->choose(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 48
    :pswitch_ab2
    move-object v0, p0

    const-string v6, "\u0423\u0434\u0430\u043b\u0438\u0442\u044c"

    const-string v7, "Supprimer"

    const-string v1, "Sil"

    const-string v2, "\u524a\u9664"

    const-string v3, "\u062d\u0630\u0641"

    const-string v4, "L\u00f6schen"

    const-string v5, "Eliminar"

    invoke-static/range {v0 .. v7}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelLabels;->choose(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 46
    :pswitch_ac6
    move-object v0, p0

    const-string v6, "\u041f\u043e\u043a\u0430\u0437\u0430\u0442\u044c \u043f\u0440\u0438 \u0431\u043b\u043e\u043a\u0438\u0440\u043e\u0432\u043a\u0435"

    const-string v7, "Afficher si verrouill\u00e9"

    const-string v1, "Kilitliyken g\u00f6ster"

    const-string v2, "\u30ed\u30c3\u30af\u6642\u306b\u8868\u793a"

    const-string v3, "\u0639\u0631\u0636 \u0639\u0646\u062f \u0627\u0644\u0642\u0641\u0644"

    const-string v4, "Gesperrt anzeigen"

    const-string v5, "Mostrar al bloquear"

    invoke-static/range {v0 .. v7}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelLabels;->choose(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 44
    :pswitch_ada
    move-object v0, p0

    const-string v6, "\u0421\u043a\u0440\u044b\u0442\u044c \u043f\u0440\u0438 \u0431\u043b\u043e\u043a\u0438\u0440\u043e\u0432\u043a\u0435"

    const-string v7, "Masquer si verrouill\u00e9"

    const-string v1, "Kilitliyken gizle"

    const-string v2, "\u30ed\u30c3\u30af\u6642\u306b\u96a0\u3059"

    const-string v3, "\u0625\u062e\u0641\u0627\u0621 \u0639\u0646\u062f \u0627\u0644\u0642\u0641\u0644"

    const-string v4, "Gesperrt ausblenden"

    const-string v5, "Ocultar al bloquear"

    invoke-static/range {v0 .. v7}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelLabels;->choose(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 42
    :pswitch_aee
    move-object v0, p0

    const-string v6, "\u041f\u043e\u0434\u0435\u043b\u0438\u0442\u044c\u0441\u044f"

    const-string v7, "Partager"

    const-string v1, "Payla\u015f"

    const-string v2, "\u5171\u6709"

    const-string v3, "\u0645\u0634\u0627\u0631\u0643\u0629"

    const-string v4, "Teilen"

    const-string v5, "Compartir"

    invoke-static/range {v0 .. v7}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelLabels;->choose(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 40
    :pswitch_b02
    move-object v0, p0

    const-string v6, "\u041a\u043e\u043f\u0438\u0440\u043e\u0432\u0430\u0442\u044c"

    const-string v7, "Copier"

    const-string v1, "Kopyala"

    const-string v2, "\u30b3\u30d4\u30fc"

    const-string v3, "\u0646\u0633\u062e"

    const-string v4, "Kopieren"

    const-string v5, "Copiar"

    invoke-static/range {v0 .. v7}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelLabels;->choose(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 38
    :pswitch_b16
    move-object v0, p0

    const-string v6, "\u0417\u0430\u043a\u0440\u0435\u043f\u0438\u0442\u044c"

    const-string v7, "\u00c9pingler"

    const-string v1, "Sabitle"

    const-string v2, "\u56fa\u5b9a"

    const-string v3, "\u062a\u062b\u0628\u064a\u062a"

    const-string v4, "Anheften"

    const-string v5, "Fijar"

    invoke-static/range {v0 .. v7}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelLabels;->choose(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 36
    :pswitch_b2a
    move-object v0, p0

    const-string v6, "\u041e\u0442\u043a\u0440\u0435\u043f\u0438\u0442\u044c"

    const-string v7, "D\u00e9s\u00e9pingler"

    const-string v1, "Kald\u0131r"

    const-string v2, "\u56fa\u5b9a\u89e3\u9664"

    const-string v3, "\u0625\u0644\u063a\u0627\u0621 \u0627\u0644\u062a\u062b\u0628\u064a\u062a"

    const-string v4, "L\u00f6sen"

    const-string v5, "Desfijar"

    invoke-static/range {v0 .. v7}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelLabels;->choose(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 34
    :pswitch_b3e
    move-object v0, p0

    const-string v6, "\u041e\u0442\u043c\u0435\u0442\u0438\u0442\u044c"

    const-string v7, "Cocher"

    const-string v1, "\u0130\u015faretle"

    const-string v2, "\u30c1\u30a7\u30c3\u30af"

    const-string v3, "\u062a\u062d\u062f\u064a\u062f"

    const-string v4, "Abhaken"

    const-string v5, "Marcar"

    invoke-static/range {v0 .. v7}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelLabels;->choose(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 32
    :pswitch_b52
    move-object v0, p0

    const-string v6, "\u0421\u043a\u043e\u043f\u0438\u0440\u043e\u0432\u0430\u043d\u043e"

    const-string v7, "Copi\u00e9"

    const-string v1, "Kopyaland\u0131"

    const-string v2, "\u30b3\u30d4\u30fc\u3057\u307e\u3057\u305f"

    const-string v3, "\u062a\u0645 \u0627\u0644\u0646\u0633\u062e"

    const-string v4, "Kopiert"

    const-string v5, "Copiado"

    invoke-static/range {v0 .. v7}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelLabels;->choose(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 30
    :pswitch_b66
    move-object v0, p0

    const-string v6, "\u0417\u0430\u043a\u0440\u0435\u043f\u043b\u0435\u043d\u043e"

    const-string v7, "\u00c9pingl\u00e9e"

    const-string v1, "Sabitlendi"

    const-string v2, "\u56fa\u5b9a\u6e08\u307f"

    const-string v3, "\u0645\u062b\u0628\u062a\u0629"

    const-string v4, "Angeheftet"

    const-string v5, "Fijada"

    invoke-static/range {v0 .. v7}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelLabels;->choose(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 28
    :pswitch_b7a
    move-object v0, p0

    const-string v6, "\u0412\u0438\u0434\u043d\u043e \u043d\u0430 \u044d\u043a\u0440\u0430\u043d\u0435 \u0431\u043b\u043e\u043a\u0438\u0440\u043e\u0432\u043a\u0438"

    const-string v7, "Lisible sur l\u2019\u00e9cran verrouill\u00e9"

    const-string v1, "Kilit ekran\u0131nda okunabilir"

    const-string v2, "\u30ed\u30c3\u30af\u753b\u9762\u3067\u8868\u793a"

    const-string v3, "\u064a\u0645\u0643\u0646 \u0642\u0631\u0627\u0621\u062a\u0647\u0627 \u0639\u0644\u0649 \u0634\u0627\u0634\u0629 \u0627\u0644\u0642\u0641\u0644"

    const-string v4, "Auf Sperrbildschirm lesbar"

    const-string v5, "Visible en la pantalla de bloqueo"

    invoke-static/range {v0 .. v7}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelLabels;->choose(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 26
    :pswitch_b8e
    move-object v0, p0

    const-string v6, "\u0417\u0430\u043a\u0440\u0435\u043f\u043b\u0435\u043d\u043e \u00b7 \u0420\u0430\u0437\u0431\u043b\u043e\u043a\u0438\u0440\u0443\u0439\u0442\u0435 \u0434\u043b\u044f \u0447\u0442\u0435\u043d\u0438\u044f"

    const-string v7, "\u00c9pingl\u00e9e \u00b7 d\u00e9verrouillez pour lire"

    const-string v1, "Sabitlendi \u00b7 okumak i\u00e7in kilidi a\u00e7\u0131n"

    const-string v2, "\u56fa\u5b9a\u6e08\u307f \u00b7 \u30ed\u30c3\u30af\u3092\u89e3\u9664\u3057\u3066\u8868\u793a"

    const-string v3, "\u0645\u062b\u0628\u062a\u0629 \u00b7 \u0627\u0641\u062a\u062d \u0627\u0644\u0642\u0641\u0644 \u0644\u0644\u0642\u0631\u0627\u0621\u0629"

    const-string v4, "Angeheftet \u00b7 Zum Lesen entsperren"

    const-string v5, "Fijada \u00b7 Desbloquea para leer"

    invoke-static/range {v0 .. v7}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelLabels;->choose(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 19
    :pswitch_ba2
    move-object v0, p0

    const-string v6, "\u0421\u0442\u0430\u0440\u044b\u0435 \u0437\u0430\u043c\u0435\u0442\u043a\u0438 \u0445\u0440\u0430\u043d\u044f\u0442\u0441\u044f \u043e\u0442\u0434\u0435\u043b\u044c\u043d\u043e, \u0435\u0441\u043b\u0438 \u043d\u0435 \u0443\u0434\u0430\u043b\u043e\u0441\u044c \u043f\u043e\u0434\u0442\u0432\u0435\u0440\u0434\u0438\u0442\u044c, \u043a\u043e\u043c\u0443 \u043e\u043d\u0438 \u043f\u0440\u0438\u043d\u0430\u0434\u043b\u0435\u0436\u0430\u0442."

    const-string v7, "Les anciennes notes restent \u00e0 part si leur propri\u00e9taire ne peut pas \u00eatre v\u00e9rifi\u00e9."

    const-string v1, "Kime ait oldu\u011fu do\u011frulanamayan eski notlar ayr\u0131 tutulur."

    const-string v2, "\u6240\u6709\u8005\u3092\u78ba\u8a8d\u3067\u304d\u306a\u3044\u4ee5\u524d\u306e\u30e1\u30e2\u306f\u3001\u5225\u306b\u4fdd\u7ba1\u3055\u308c\u307e\u3059\u3002"

    const-string v3, "\u062a\u064f\u062d\u0641\u0638 \u0627\u0644\u0645\u0644\u0627\u062d\u0638\u0627\u062a \u0627\u0644\u0642\u062f\u064a\u0645\u0629 \u0628\u0634\u0643\u0644 \u0645\u0646\u0641\u0635\u0644 \u0625\u0630\u0627 \u062a\u0639\u0630\u0651\u0631 \u0627\u0644\u062a\u062d\u0642\u0642 \u0645\u0646 \u0645\u0627\u0644\u0643\u0647\u0627."

    const-string v4, "\u00c4ltere Notizen bleiben getrennt, wenn ihre Zuordnung unklar ist."

    const-string v5, "Las notas antiguas se guardan aparte si no podemos verificar a qui\u00e9n pertenecen."

    invoke-static/range {v0 .. v7}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelLabels;->choose(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 17
    :pswitch_bb6
    move-object v0, p0

    const-string v6, "\u0417\u0430\u043a\u0440\u0435\u043f\u043b\u0451\u043d\u043d\u044b\u0435 \u0437\u0434\u0435\u0441\u044c \u0437\u0430\u043c\u0435\u0442\u043a\u0438 \u0434\u043e\u0441\u0442\u0443\u043f\u043d\u044b \u043e\u0434\u043d\u0438\u043c \u0441\u043c\u0430\u0445\u0438\u0432\u0430\u043d\u0438\u0435\u043c \u0441 \u043b\u044e\u0431\u043e\u0433\u043e \u044d\u043a\u0440\u0430\u043d\u0430."

    const-string v7, "Les notes \u00e9pingl\u00e9es ici restent accessibles d\u2019un balayage, sur tous les \u00e9crans."

    const-string v1, "Buraya sabitledi\u011finiz notlara her ekrandan tek kayd\u0131rmayla ula\u015f\u0131n."

    const-string v2, "\u3053\u3053\u306b\u56fa\u5b9a\u3057\u305f\u30e1\u30e2\u306f\u3001\u3069\u306e\u753b\u9762\u304b\u3089\u3067\u3082\u30b9\u30ef\u30a4\u30d7\u3057\u3066\u78ba\u8a8d\u3067\u304d\u307e\u3059\u3002"

    const-string v3, "\u064a\u0645\u0643\u0646\u0643 \u0627\u0644\u0648\u0635\u0648\u0644 \u0625\u0644\u0649 \u0627\u0644\u0645\u0644\u0627\u062d\u0638\u0627\u062a \u0627\u0644\u0645\u062b\u0628\u062a\u0629 \u0647\u0646\u0627 \u0628\u062a\u0645\u0631\u064a\u0631\u0629 \u0648\u0627\u062d\u062f\u0629 \u0645\u0646 \u0623\u064a \u0634\u0627\u0634\u0629."

    const-string v4, "Hier angeheftete Notizen erreichst du von jedem Bildschirm aus mit einer Wischgeste."

    const-string v5, "Desliza el dedo desde cualquier pantalla para ver las notas que fijes aqu\u00ed."

    invoke-static/range {v0 .. v7}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelLabels;->choose(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 15
    :pswitch_bca
    move-object v0, p0

    const-string v6, "\u0417\u0430\u043c\u0435\u0442\u043a\u0438"

    const-string v7, "Notes"

    const-string v1, "Notlar"

    const-string v2, "\u30e1\u30e2"

    const-string v3, "\u0627\u0644\u0645\u0644\u0627\u062d\u0638\u0627\u062a"

    const-string v4, "Notizen"

    const-string v5, "Notas"

    invoke-static/range {v0 .. v7}, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalPanelLabels;->choose(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    :sswitch_data_bde
    .sparse-switch
        -0x71810008 -> :sswitch_462
        -0x6fb9ef27 -> :sswitch_457
        -0x6e501b5c -> :sswitch_44c
        -0x6e1c8a7d -> :sswitch_441
        -0x6c9bcdf1 -> :sswitch_436
        -0x61b81129 -> :sswitch_42b
        -0x5ddab9fa -> :sswitch_420
        -0x575a7128 -> :sswitch_415
        -0x5045caf7 -> :sswitch_40a
        -0x4b45685f -> :sswitch_3fe
        -0x49e823b6 -> :sswitch_3f2
        -0x4793add7 -> :sswitch_3e6
        -0x456cff9d -> :sswitch_3db
        -0x42872916 -> :sswitch_3cf
        -0x4237102f -> :sswitch_3c3
        -0x3febaec8 -> :sswitch_3b7
        -0x3a3fd993 -> :sswitch_3ab
        -0x3923b596 -> :sswitch_39f
        -0x39224f5e -> :sswitch_393
        -0x343f05c4 -> :sswitch_387
        -0x2d4e5f9c -> :sswitch_37b
        -0x28df8a0d -> :sswitch_36f
        -0x1fefdc5c -> :sswitch_363
        -0x1bc26d47 -> :sswitch_357
        -0x187c8dc9 -> :sswitch_34b
        -0x1855dda9 -> :sswitch_33f
        -0x132a78fe -> :sswitch_333
        -0x11d0de6c -> :sswitch_327
        -0x116ea230 -> :sswitch_31b
        -0x11655a9e -> :sswitch_30f
        -0x111b6fef -> :sswitch_303
        -0xdc9fc5f -> :sswitch_2f7
        -0xc8e9916 -> :sswitch_2eb
        -0x486fd3e -> :sswitch_2df
        0x10181 -> :sswitch_2d3
        0x13975 -> :sswitch_2c7
        0x14775 -> :sswitch_2bb
        0x202395 -> :sswitch_2af
        0x2097a2 -> :sswitch_2a3
        0x26f5f9 -> :sswitch_297
        0x27c5bd -> :sswitch_28c
        0x284d04 -> :sswitch_280
        0x3e43f43 -> :sswitch_274
        0x47f5ea1 -> :sswitch_269
        0x4b32d2f -> :sswitch_25d
        0x4c25fbf -> :sswitch_251
        0x4d11365 -> :sswitch_245
        0x4e1803c -> :sswitch_239
        0x62ccbee -> :sswitch_22d
        0x9549526 -> :sswitch_221
        0xd44a9b0 -> :sswitch_215
        0x10b712ac -> :sswitch_209
        0x162f38cf -> :sswitch_1fd
        0x16c59d51 -> :sswitch_1f1
        0x180dfd76 -> :sswitch_1e5
        0x199d000c -> :sswitch_1d9
        0x22eaf12e -> :sswitch_1cd
        0x26c3c9a1 -> :sswitch_1c2
        0x2d9cb2d2 -> :sswitch_1b6
        0x2f1ae075 -> :sswitch_1aa
        0x30d7cbb8 -> :sswitch_19e
        0x3816def4 -> :sswitch_192
        0x389be875 -> :sswitch_186
        0x3aa2b837 -> :sswitch_17a
        0x4034ba77 -> :sswitch_16e
        0x40a480dd -> :sswitch_162
        0x4144bb39 -> :sswitch_156
        0x472993c2 -> :sswitch_14a
        0x4b46a122 -> :sswitch_13e
        0x4b9fcb9a -> :sswitch_132
        0x4bb3aaa9 -> :sswitch_126
        0x4f6f31c5 -> :sswitch_11a
        0x5079bb68 -> :sswitch_10e
        0x523e442a -> :sswitch_102
        0x54615788 -> :sswitch_f6
        0x567bbd57 -> :sswitch_ea
        0x5ad0f445 -> :sswitch_de
        0x5bb569b1 -> :sswitch_d2
        0x5be87545 -> :sswitch_c6
        0x5f1be246 -> :sswitch_ba
        0x62149c01 -> :sswitch_ae
        0x6233f8a1 -> :sswitch_a2
        0x66605ee0 -> :sswitch_97
        0x66d143ee -> :sswitch_8b
        0x692f2736 -> :sswitch_7f
        0x6c62ad6b -> :sswitch_73
        0x6de7d35f -> :sswitch_67
        0x6e0d7d6d -> :sswitch_5b
        0x6f1ef0ae -> :sswitch_4f
        0x746198f0 -> :sswitch_44
        0x78a562e4 -> :sswitch_39
        0x79cb71cb -> :sswitch_2d
        0x7a65afa8 -> :sswitch_21
        0x7c6ebdd7 -> :sswitch_15
        0x7f56cd3d -> :sswitch_9
    .end sparse-switch

    :pswitch_data_d5c
    .packed-switch 0x0
        :pswitch_bca
        :pswitch_bb6
        :pswitch_ba2
        :pswitch_b8e
        :pswitch_b7a
        :pswitch_b66
        :pswitch_b52
        :pswitch_b3e
        :pswitch_b2a
        :pswitch_b16
        :pswitch_b02
        :pswitch_aee
        :pswitch_ada
        :pswitch_ac6
        :pswitch_ab2
        :pswitch_a9e
        :pswitch_a8a
        :pswitch_a76
        :pswitch_a62
        :pswitch_a4e
        :pswitch_a3a
        :pswitch_a26
        :pswitch_a12
        :pswitch_9fe
        :pswitch_9ea
        :pswitch_9d6
        :pswitch_9c2
        :pswitch_9ae
        :pswitch_99a
        :pswitch_986
        :pswitch_972
        :pswitch_95e
        :pswitch_94a
        :pswitch_936
        :pswitch_922
        :pswitch_90e
        :pswitch_8fa
        :pswitch_8e6
        :pswitch_8d2
        :pswitch_8be
        :pswitch_8aa
        :pswitch_896
        :pswitch_882
        :pswitch_86e
        :pswitch_85a
        :pswitch_846
        :pswitch_832
        :pswitch_81e
        :pswitch_80a
        :pswitch_7f6
        :pswitch_7e2
        :pswitch_7ce
        :pswitch_7ba
        :pswitch_7a6
        :pswitch_792
        :pswitch_77e
        :pswitch_76a
        :pswitch_756
        :pswitch_742
        :pswitch_72e
        :pswitch_71a
        :pswitch_706
        :pswitch_6f2
        :pswitch_6de
        :pswitch_6ca
        :pswitch_6b6
        :pswitch_6a2
        :pswitch_68e
        :pswitch_67a
        :pswitch_666
        :pswitch_652
        :pswitch_63e
        :pswitch_62a
        :pswitch_616
        :pswitch_602
        :pswitch_5ee
        :pswitch_5da
        :pswitch_5c6
        :pswitch_5b2
        :pswitch_59e
        :pswitch_58a
        :pswitch_576
        :pswitch_562
        :pswitch_54e
        :pswitch_53a
        :pswitch_526
        :pswitch_512
        :pswitch_4fe
        :pswitch_4ea
        :pswitch_4d6
        :pswitch_4c2
        :pswitch_4ae
        :pswitch_49a
        :pswitch_486
        :pswitch_472
    .end packed-switch
.end method
