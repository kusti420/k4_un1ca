.class public final Lcom/android/systemui/volume/oneui/VolumeDialogSliderIconProvider;
.super Ljava/lang/Object;
.source "VolumeDialogSliderIconProvider.java"


# static fields
.field public static final ICON_ZEN_MODE:I = -0x1

.field public static final IC_ALARM:I = 0xe

.field public static final IC_PHONE:I = 0x15

.field public static final IC_RING_VOLUME:I = 0x9

.field public static final IC_RING_VOLUME_OFF:I = 0xa

.field public static final IC_VOLUME_ACCESSIBILITY:I = 0x14

.field public static final IC_VOLUME_ALARM_MUTE:I = 0xf

.field public static final IC_VOLUME_BT_SCO:I = 0x6

.field public static final IC_VOLUME_MEDIA:I = 0x1

.field public static final IC_VOLUME_MEDIA_BT:I = 0x4

.field public static final IC_VOLUME_MEDIA_BT_MUTE:I = 0x5

.field public static final IC_VOLUME_MEDIA_LOW:I = 0x2

.field public static final IC_VOLUME_MEDIA_MUTE:I = 0x3

.field public static final IC_VOLUME_REMOTE:I = 0x7

.field public static final IC_VOLUME_REMOTE_MUTE:I = 0x8

.field public static final IC_VOLUME_RINGER:I = 0xc

.field public static final IC_VOLUME_RINGER_MUTE:I = 0xd

.field public static final IC_VOLUME_RINGER_VIBRATE:I = 0xb

.field public static final IC_VOLUME_SYSTEM:I = 0x10

.field public static final IC_VOLUME_SYSTEM_MUTE:I = 0x11

.field public static final IC_VOLUME_VOICE_CHAT:I = 0x12

.field public static final IC_VOLUME_VOICE_CHAT_MUTE:I = 0x13

.field static final RINGER_MODE_SILENT:I = 0x0

.field static final RINGER_MODE_VIBRATE:I = 0x1


# direct methods
.method private constructor <init>()V
    .registers 1

    .line 46
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static getAudioSharingIcon(Z)I
    .registers 1

    .line 49
    if-eqz p0, :cond_4

    const/4 p0, 0x5

    goto :goto_5

    :cond_4
    const/4 p0, 0x4

    :goto_5
    return p0
.end method

.method public static getCastIcon(Z)I
    .registers 1

    .line 53
    if-eqz p0, :cond_5

    const/16 p0, 0x8

    goto :goto_6

    :cond_5
    const/4 p0, 0x7

    :goto_6
    return p0
.end method

.method static getIconForStream(IZ)I
    .registers 3

    .line 101
    const/16 v0, 0x10

    packed-switch p0, :pswitch_data_20

    .line 112
    :pswitch_5
    return v0

    .line 110
    :pswitch_6
    const/16 p0, 0x12

    return p0

    .line 102
    :pswitch_9
    const/16 p0, 0x14

    return p0

    .line 106
    :pswitch_c
    const/16 p0, 0xc

    return p0

    .line 107
    :pswitch_f
    const/16 p0, 0xe

    return p0

    .line 104
    :pswitch_12
    if-eqz p1, :cond_16

    const/4 p0, 0x2

    goto :goto_17

    :cond_16
    const/4 p0, 0x1

    :goto_17
    return p0

    .line 105
    :pswitch_18
    const/16 p0, 0x9

    return p0

    .line 109
    :pswitch_1b
    return v0

    .line 108
    :pswitch_1c
    const/16 p0, 0x15

    return p0

    nop

    :pswitch_data_20
    .packed-switch 0x0
        :pswitch_1c
        :pswitch_1b
        :pswitch_18
        :pswitch_12
        :pswitch_f
        :pswitch_c
        :pswitch_5
        :pswitch_5
        :pswitch_5
        :pswitch_5
        :pswitch_9
        :pswitch_6
    .end packed-switch
.end method

.method static getIconRes(IIIIZZLjava/lang/Integer;)I
    .registers 9

    .line 71
    const/4 v0, 0x0

    const/4 v1, 0x1

    if-eqz p1, :cond_9

    if-eqz p4, :cond_7

    goto :goto_9

    :cond_7
    move p4, v0

    goto :goto_a

    :cond_9
    :goto_9
    move p4, v1

    .line 72
    :goto_a
    if-eqz p5, :cond_16

    .line 73
    if-nez p0, :cond_10

    .line 74
    const/4 p0, 0x6

    return p0

    .line 76
    :cond_10
    if-eqz p4, :cond_14

    const/4 p0, 0x5

    goto :goto_15

    :cond_14
    const/4 p0, 0x4

    :goto_15
    return p0

    .line 80
    :cond_16
    add-int/2addr p3, p2

    div-int/lit8 p3, p3, 0x2

    if-ge p1, p3, :cond_1c

    move v0, v1

    .line 81
    :cond_1c
    if-eqz p4, :cond_46

    .line 82
    const/16 p1, 0xb

    if-eqz p6, :cond_32

    .line 83
    invoke-virtual {p6}, Ljava/lang/Integer;->intValue()I

    move-result p2

    if-ne p2, v1, :cond_29

    return p1

    .line 84
    :cond_29
    invoke-virtual {p6}, Ljava/lang/Integer;->intValue()I

    move-result p2

    if-nez p2, :cond_32

    const/16 p0, 0xa

    return p0

    .line 86
    :cond_32
    nop

    .line 87
    packed-switch p0, :pswitch_data_4c

    :pswitch_36
    goto :goto_46

    .line 93
    :pswitch_37
    const/16 p0, 0x13

    return p0

    .line 89
    :pswitch_3a
    const/16 p0, 0xd

    return p0

    .line 91
    :pswitch_3d
    const/16 p0, 0xf

    return p0

    .line 88
    :pswitch_40
    const/4 p0, 0x3

    return p0

    .line 90
    :pswitch_42
    return p1

    .line 92
    :pswitch_43
    const/16 p0, 0x11

    return p0

    .line 97
    :cond_46
    :goto_46
    invoke-static {p0, v0}, Lcom/android/systemui/volume/oneui/VolumeDialogSliderIconProvider;->getIconForStream(IZ)I

    move-result p0

    return p0

    nop

    :pswitch_data_4c
    .packed-switch 0x1
        :pswitch_43
        :pswitch_42
        :pswitch_40
        :pswitch_3d
        :pswitch_3a
        :pswitch_36
        :pswitch_36
        :pswitch_36
        :pswitch_36
        :pswitch_36
        :pswitch_37
    .end packed-switch
.end method

.method public static getStreamIcon(IIIIZZIZ)I
    .registers 8

    .line 62
    if-eqz p7, :cond_4

    const/4 p0, -0x1

    return p0

    .line 63
    :cond_4
    invoke-static {p0}, Lcom/android/systemui/volume/oneui/SamsungStreams;->glyphStream(I)I

    move-result p0

    .line 65
    const/4 p7, 0x2

    if-eq p0, p7, :cond_11

    const/4 p7, 0x5

    if-ne p0, p7, :cond_f

    goto :goto_11

    :cond_f
    const/4 p6, 0x0

    goto :goto_15

    :cond_11
    :goto_11
    invoke-static {p6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p6

    :goto_15
    move-object p7, p6

    .line 66
    move p6, p5

    move p5, p4

    move p4, p3

    move p3, p2

    move p2, p1

    move p1, p0

    invoke-static/range {p1 .. p7}, Lcom/android/systemui/volume/oneui/VolumeDialogSliderIconProvider;->getIconRes(IIIIZZLjava/lang/Integer;)I

    move-result p0

    return p0
.end method

.method public static oneUiStreamIconRes(I)I
    .registers 1

    .line 121
    packed-switch p0, :pswitch_data_3a

    .line 154
    const/4 p0, -0x1

    return p0

    .line 153
    :pswitch_5
    const/4 p0, 0x6

    return p0

    .line 151
    :pswitch_7
    const/4 p0, 0x0

    return p0

    .line 149
    :pswitch_9
    const/16 p0, 0x13

    return p0

    .line 148
    :pswitch_c
    const/16 p0, 0x12

    return p0

    .line 146
    :pswitch_f
    const/16 p0, 0x10

    return p0

    .line 145
    :pswitch_12
    const/16 p0, 0xf

    return p0

    .line 143
    :pswitch_15
    const/4 p0, 0x2

    return p0

    .line 142
    :pswitch_17
    const/4 p0, 0x1

    return p0

    .line 140
    :pswitch_19
    const/16 p0, 0xc

    return p0

    .line 139
    :pswitch_1c
    const/16 p0, 0xb

    return p0

    .line 137
    :pswitch_1f
    const/16 p0, 0x11

    return p0

    .line 136
    :pswitch_22
    const/16 p0, 0xe

    return p0

    .line 135
    :pswitch_25
    const/16 p0, 0xd

    return p0

    .line 133
    :pswitch_28
    const/16 p0, 0x8

    return p0

    .line 132
    :pswitch_2b
    const/4 p0, 0x7

    return p0

    .line 130
    :pswitch_2d
    const/4 p0, 0x4

    return p0

    .line 128
    :pswitch_2f
    const/4 p0, 0x5

    return p0

    .line 127
    :pswitch_31
    const/4 p0, 0x3

    return p0

    .line 125
    :pswitch_33
    const/16 p0, 0x9

    return p0

    .line 124
    :pswitch_36
    const/16 p0, 0xa

    return p0

    nop

    :pswitch_data_3a
    .packed-switch 0x1
        :pswitch_36
        :pswitch_36
        :pswitch_33
        :pswitch_31
        :pswitch_2f
        :pswitch_2d
        :pswitch_2b
        :pswitch_28
        :pswitch_25
        :pswitch_22
        :pswitch_1f
        :pswitch_1c
        :pswitch_19
        :pswitch_17
        :pswitch_15
        :pswitch_12
        :pswitch_f
        :pswitch_c
        :pswitch_9
        :pswitch_7
        :pswitch_5
    .end packed-switch
.end method

.method public static zenBlocksStream(ILcom/android/systemui/volume/oneui/VolumeDialogStateModel;)Z
    .registers 4

    .line 165
    iget v0, p1, Lcom/android/systemui/volume/oneui/VolumeDialogStateModel;->zenMode:I

    const/4 v1, 0x0

    if-nez v0, :cond_6

    return v1

    .line 166
    :cond_6
    sparse-switch p0, :sswitch_data_16

    .line 174
    return v1

    .line 171
    :sswitch_a
    iget-boolean p0, p1, Lcom/android/systemui/volume/oneui/VolumeDialogStateModel;->disallowRinger:Z

    return p0

    .line 172
    :sswitch_d
    iget-boolean p0, p1, Lcom/android/systemui/volume/oneui/VolumeDialogStateModel;->disallowAlarms:Z

    return p0

    .line 170
    :sswitch_10
    iget-boolean p0, p1, Lcom/android/systemui/volume/oneui/VolumeDialogStateModel;->disallowMedia:Z

    return p0

    .line 173
    :sswitch_13
    iget-boolean p0, p1, Lcom/android/systemui/volume/oneui/VolumeDialogStateModel;->disallowSystem:Z

    return p0

    :sswitch_data_16
    .sparse-switch
        0x1 -> :sswitch_13
        0x3 -> :sswitch_10
        0x4 -> :sswitch_d
        0x5 -> :sswitch_a
        0xb -> :sswitch_10
        0x15 -> :sswitch_10
        0x16 -> :sswitch_10
    .end sparse-switch
.end method
