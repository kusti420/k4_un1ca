.class final Lorg/ichthys/abyss/BluetoothRows;
.super Ljava/lang/Object;


# static fields
.field private static final A2DP_SINK:Landroid/os/ParcelUuid;

.field private static final BT_LAST_FILE:Ljava/lang/String; = "/data/misc/abyss/out/bt_last.json"

.field private static final TAG:Ljava/lang/String; = "AbyssEntry"


# instance fields
.field private mList:Landroid/widget/LinearLayout;

.field private final mPage:Lorg/ichthys/abyss/Page;


# direct methods
.method public static synthetic $r8$lambda$7hLXSzDCVQy0Q37xR5KA8X8Ams0(Lorg/ichthys/abyss/BluetoothRows;)V
    .registers 1

    invoke-direct {p0}, Lorg/ichthys/abyss/BluetoothRows;->refresh()V

    return-void
.end method

.method public static synthetic $r8$lambda$dlkn0SofHHr_hBkFrACEedk56SY(Lorg/ichthys/abyss/BluetoothRows;Landroid/view/View;)V
    .registers 2

    invoke-direct {p0, p1}, Lorg/ichthys/abyss/BluetoothRows;->lambda$build$0(Landroid/view/View;)V

    return-void
.end method

.method static constructor <clinit>()V
    .registers 1

    const-string v0, "0000110B-0000-1000-8000-00805F9B34FB"

    invoke-static {v0}, Landroid/os/ParcelUuid;->fromString(Ljava/lang/String;)Landroid/os/ParcelUuid;

    move-result-object v0

    sput-object v0, Lorg/ichthys/abyss/BluetoothRows;->A2DP_SINK:Landroid/os/ParcelUuid;

    return-void
.end method

.method constructor <init>(Lorg/ichthys/abyss/Page;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lorg/ichthys/abyss/BluetoothRows;->mPage:Lorg/ichthys/abyss/Page;

    return-void
.end method

.method private static isAudio(Landroid/bluetooth/BluetoothDevice;)Z
    .registers 8

    invoke-virtual {p0}, Landroid/bluetooth/BluetoothDevice;->getUuids()[Landroid/os/ParcelUuid;

    move-result-object v0

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-eqz v0, :cond_1a

    array-length v3, v0

    move v4, v1

    :goto_a
    if-ge v4, v3, :cond_1a

    aget-object v5, v0, v4

    sget-object v6, Lorg/ichthys/abyss/BluetoothRows;->A2DP_SINK:Landroid/os/ParcelUuid;

    invoke-virtual {v6, v5}, Landroid/os/ParcelUuid;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_17

    return v2

    :cond_17
    add-int/lit8 v4, v4, 0x1

    goto :goto_a

    :cond_1a
    invoke-virtual {p0}, Landroid/bluetooth/BluetoothDevice;->getBluetoothClass()Landroid/bluetooth/BluetoothClass;

    move-result-object p0

    if-eqz p0, :cond_39

    invoke-virtual {p0}, Landroid/bluetooth/BluetoothClass;->getMajorDeviceClass()I

    move-result v0

    const/16 v3, 0x400

    if-eq v0, v3, :cond_38

    const/high16 v0, 0x40000

    invoke-virtual {p0, v0}, Landroid/bluetooth/BluetoothClass;->hasService(I)Z

    move-result v0

    if-eqz v0, :cond_39

    const/high16 v0, 0x200000

    invoke-virtual {p0, v0}, Landroid/bluetooth/BluetoothClass;->hasService(I)Z

    move-result p0

    if-eqz p0, :cond_39

    :cond_38
    return v2

    :cond_39
    return v1
.end method

.method private synthetic lambda$build$0(Landroid/view/View;)V
    .registers 3

    iget-object p0, p0, Lorg/ichthys/abyss/BluetoothRows;->mPage:Lorg/ichthys/abyss/Page;

    new-instance p1, Landroid/content/Intent;

    const-string v0, "android.settings.BLUETOOTH_SETTINGS"

    invoke-direct {p1, v0}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, p1}, Lorg/ichthys/abyss/Page;->start(Landroid/content/Intent;)V

    return-void
.end method

.method static lastName()Ljava/lang/String;
    .registers 3

    invoke-static {}, Lorg/ichthys/abyss/BluetoothRows;->readLast()[Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_8

    const/4 v0, 0x0

    return-object v0

    :cond_8
    const/4 v1, 0x1

    aget-object v2, v0, v1

    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_15

    const/4 v1, 0x0

    aget-object v0, v0, v1

    return-object v0

    :cond_15
    aget-object v0, v0, v1

    return-object v0
.end method

.method private static nameOf(Landroid/bluetooth/BluetoothDevice;)Ljava/lang/String;
    .registers 3

    invoke-virtual {p0}, Landroid/bluetooth/BluetoothDevice;->getAlias()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_e

    invoke-virtual {p0}, Landroid/bluetooth/BluetoothDevice;->getName()Ljava/lang/String;

    move-result-object v0

    :cond_e
    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_19

    invoke-virtual {p0}, Landroid/bluetooth/BluetoothDevice;->getAddress()Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_19
    return-object v0
.end method

.method static readLast()[Ljava/lang/String;
    .registers 5

    const-string v0, ""

    const/4 v1, 0x0

    :try_start_3
    new-instance v2, Ljava/lang/String;

    new-instance v3, Ljava/io/File;

    const-string v4, "/data/misc/abyss/out/bt_last.json"

    invoke-direct {v3, v4}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3}, Ljava/io/File;->toPath()Ljava/nio/file/Path;

    move-result-object v3

    invoke-static {v3}, Ljava/nio/file/Files;->readAllBytes(Ljava/nio/file/Path;)[B

    move-result-object v3

    sget-object v4, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-direct {v2, v3, v4}, Ljava/lang/String;-><init>([BLjava/nio/charset/Charset;)V

    new-instance v3, Lorg/json/JSONObject;

    invoke-direct {v3, v2}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    const-string v2, "addr"

    invoke-virtual {v3, v2, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result v4

    if-eqz v4, :cond_2f

    return-object v1

    :cond_2f
    sget-object v4, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v2, v4}, Ljava/lang/String;->toUpperCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v2

    const-string v4, "name"

    invoke-virtual {v3, v4, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    filled-new-array {v2, v0}, [Ljava/lang/String;

    move-result-object v0
    :try_end_43
    .catch Ljava/nio/file/NoSuchFileException; {:try_start_3 .. :try_end_43} :catch_4c
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_43} :catch_44

    return-object v0

    :catch_44
    move-exception v0

    const-string v2, "AbyssEntry"

    const-string v3, "read /data/misc/abyss/out/bt_last.json"

    invoke-static {v2, v3, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :catch_4c
    return-object v1
.end method

.method private refresh()V
    .registers 11

    iget-object v0, p0, Lorg/ichthys/abyss/BluetoothRows;->mList:Landroid/widget/LinearLayout;

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->removeAllViews()V

    invoke-static {}, Lorg/ichthys/abyss/BluetoothRows;->readLast()[Ljava/lang/String;

    move-result-object v0

    iget-object v1, p0, Lorg/ichthys/abyss/BluetoothRows;->mPage:Lorg/ichthys/abyss/Page;

    iget-object v1, v1, Lorg/ichthys/abyss/Page;->a:Landroid/app/Activity;

    const-class v2, Landroid/bluetooth/BluetoothManager;

    invoke-virtual {v1, v2}, Landroid/app/Activity;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/bluetooth/BluetoothManager;

    if-nez v1, :cond_19

    const/4 v1, 0x0

    goto :goto_1d

    :cond_19
    invoke-virtual {v1}, Landroid/bluetooth/BluetoothManager;->getAdapter()Landroid/bluetooth/BluetoothAdapter;

    move-result-object v1

    :goto_1d
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    const/4 v3, 0x1

    const/4 v4, 0x0

    if-eqz v1, :cond_31

    :try_start_26
    invoke-virtual {v1}, Landroid/bluetooth/BluetoothAdapter;->isEnabled()Z

    move-result v5
    :try_end_2a
    .catch Ljava/lang/SecurityException; {:try_start_26 .. :try_end_2a} :catch_2e

    if-eqz v5, :cond_31

    move v5, v3

    goto :goto_32

    :catch_2e
    move-exception v1

    move v5, v4

    goto :goto_55

    :cond_31
    move v5, v4

    :goto_32
    if-eqz v5, :cond_5c

    :try_start_34
    invoke-virtual {v1}, Landroid/bluetooth/BluetoothAdapter;->getBondedDevices()Ljava/util/Set;

    move-result-object v1

    if-eqz v1, :cond_5c

    invoke-interface {v1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_3e
    :goto_3e
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_5c

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Landroid/bluetooth/BluetoothDevice;

    invoke-static {v6}, Lorg/ichthys/abyss/BluetoothRows;->isAudio(Landroid/bluetooth/BluetoothDevice;)Z

    move-result v7

    if-eqz v7, :cond_3e

    invoke-interface {v2, v6}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    :try_end_53
    .catch Ljava/lang/SecurityException; {:try_start_34 .. :try_end_53} :catch_54

    goto :goto_3e

    :catch_54
    move-exception v1

    :goto_55
    const-string v6, "AbyssEntry"

    const-string v7, "bonded devices"

    invoke-static {v6, v7, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :cond_5c
    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    move v6, v4

    :goto_61
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    if-eqz v7, :cond_8d

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Landroid/bluetooth/BluetoothDevice;

    if-eqz v0, :cond_7d

    aget-object v8, v0, v4

    invoke-virtual {v7}, Landroid/bluetooth/BluetoothDevice;->getAddress()Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v8, v9}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v8

    if-eqz v8, :cond_7d

    move v8, v3

    goto :goto_7e

    :cond_7d
    move v8, v4

    :goto_7e
    or-int/2addr v6, v8

    iget-object v9, p0, Lorg/ichthys/abyss/BluetoothRows;->mList:Landroid/widget/LinearLayout;

    invoke-static {v7}, Lorg/ichthys/abyss/BluetoothRows;->nameOf(Landroid/bluetooth/BluetoothDevice;)Ljava/lang/String;

    move-result-object v7

    invoke-direct {p0, v7, v8}, Lorg/ichthys/abyss/BluetoothRows;->row(Ljava/lang/String;Z)Landroid/widget/LinearLayout;

    move-result-object v7

    invoke-virtual {v9, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    goto :goto_61

    :cond_8d
    if-eqz v0, :cond_a7

    if-nez v6, :cond_a7

    iget-object v1, p0, Lorg/ichthys/abyss/BluetoothRows;->mList:Landroid/widget/LinearLayout;

    aget-object v6, v0, v3

    invoke-virtual {v6}, Ljava/lang/String;->isEmpty()Z

    move-result v6

    if-eqz v6, :cond_9e

    aget-object v0, v0, v4

    goto :goto_a0

    :cond_9e
    aget-object v0, v0, v3

    :goto_a0
    invoke-direct {p0, v0, v3}, Lorg/ichthys/abyss/BluetoothRows;->row(Ljava/lang/String;Z)Landroid/widget/LinearLayout;

    move-result-object v0

    invoke-virtual {v1, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    :cond_a7
    invoke-interface {v2}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_d2

    iget-object v0, p0, Lorg/ichthys/abyss/BluetoothRows;->mPage:Lorg/ichthys/abyss/Page;

    iget-object v1, v0, Lorg/ichthys/abyss/Page;->a:Landroid/app/Activity;

    if-eqz v5, :cond_b7

    const v2, 0x7f04001e

    goto :goto_ba

    :cond_b7
    const v2, 0x7f04001f

    :goto_ba
    invoke-virtual {v1, v2}, Landroid/app/Activity;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lorg/ichthys/abyss/Page;->summary(Ljava/lang/CharSequence;)Landroid/widget/TextView;

    move-result-object v0

    iget-object v1, p0, Lorg/ichthys/abyss/BluetoothRows;->mPage:Lorg/ichthys/abyss/Page;

    const/high16 v2, 0x40c00000    # 6.0f

    invoke-virtual {v1, v2}, Lorg/ichthys/abyss/Page;->dp(F)I

    move-result v1

    invoke-virtual {v0, v4, v1, v4, v4}, Landroid/widget/TextView;->setPadding(IIII)V

    iget-object p0, p0, Lorg/ichthys/abyss/BluetoothRows;->mList:Landroid/widget/LinearLayout;

    invoke-virtual {p0, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    :cond_d2
    return-void
.end method

.method private row(Ljava/lang/String;Z)Landroid/widget/LinearLayout;
    .registers 9

    new-instance v0, Landroid/widget/LinearLayout;

    iget-object v1, p0, Lorg/ichthys/abyss/BluetoothRows;->mPage:Lorg/ichthys/abyss/Page;

    iget-object v1, v1, Lorg/ichthys/abyss/Page;->a:Landroid/app/Activity;

    invoke-direct {v0, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 v2, 0x10

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setGravity(I)V

    iget-object v2, p0, Lorg/ichthys/abyss/BluetoothRows;->mPage:Lorg/ichthys/abyss/Page;

    const/high16 v3, 0x41000000    # 8.0f

    invoke-virtual {v2, v3}, Lorg/ichthys/abyss/Page;->dp(F)I

    move-result v2

    iget-object v4, p0, Lorg/ichthys/abyss/BluetoothRows;->mPage:Lorg/ichthys/abyss/Page;

    invoke-virtual {v4, v3}, Lorg/ichthys/abyss/Page;->dp(F)I

    move-result v3

    invoke-virtual {v0, v1, v2, v1, v3}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    iget-object v2, p0, Lorg/ichthys/abyss/BluetoothRows;->mPage:Lorg/ichthys/abyss/Page;

    const v3, 0x7f010008

    invoke-virtual {v2, v1}, Lorg/ichthys/abyss/Page;->bodyFace(Z)Landroid/graphics/Typeface;

    move-result-object v4

    const/high16 v5, 0x41800000    # 16.0f

    invoke-virtual {v2, p1, v5, v3, v4}, Lorg/ichthys/abyss/Page;->text(Ljava/lang/CharSequence;FILandroid/graphics/Typeface;)Landroid/widget/TextView;

    move-result-object p1

    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v3, -0x2

    const/high16 v4, 0x3f800000    # 1.0f

    invoke-direct {v2, v1, v3, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v0, p1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    if-eqz p2, :cond_5c

    iget-object p1, p0, Lorg/ichthys/abyss/BluetoothRows;->mPage:Lorg/ichthys/abyss/Page;

    iget-object p2, p1, Lorg/ichthys/abyss/Page;->a:Landroid/app/Activity;

    const v1, 0x7f04001d

    invoke-virtual {p2, v1}, Landroid/app/Activity;->getString(I)Ljava/lang/String;

    move-result-object p2

    iget-object p0, p0, Lorg/ichthys/abyss/BluetoothRows;->mPage:Lorg/ichthys/abyss/Page;

    const/4 v1, 0x1

    invoke-virtual {p0, v1}, Lorg/ichthys/abyss/Page;->bodyFace(Z)Landroid/graphics/Typeface;

    move-result-object p0

    const/high16 v1, 0x41500000    # 13.0f

    const/high16 v2, 0x7f010000

    invoke-virtual {p1, p2, v1, v2, p0}, Lorg/ichthys/abyss/Page;->text(Ljava/lang/CharSequence;FILandroid/graphics/Typeface;)Landroid/widget/TextView;

    move-result-object p0

    invoke-virtual {v0, p0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    :cond_5c
    return-object v0
.end method


# virtual methods
.method build(Lorg/ichthys/abyss/Page$Group;)V
    .registers 9

    new-instance v0, Landroid/widget/LinearLayout;

    iget-object v1, p0, Lorg/ichthys/abyss/BluetoothRows;->mPage:Lorg/ichthys/abyss/Page;

    iget-object v1, v1, Lorg/ichthys/abyss/Page;->a:Landroid/app/Activity;

    invoke-direct {v0, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    iget-object v2, p0, Lorg/ichthys/abyss/BluetoothRows;->mPage:Lorg/ichthys/abyss/Page;

    iget-object v3, v2, Lorg/ichthys/abyss/Page;->a:Landroid/app/Activity;

    const v4, 0x7f04002a

    invoke-virtual {v3, v4}, Landroid/app/Activity;->getString(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Lorg/ichthys/abyss/Page;->summary(Ljava/lang/CharSequence;)Landroid/widget/TextView;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    new-instance v2, Landroid/widget/LinearLayout;

    iget-object v3, p0, Lorg/ichthys/abyss/BluetoothRows;->mPage:Lorg/ichthys/abyss/Page;

    iget-object v3, v3, Lorg/ichthys/abyss/Page;->a:Landroid/app/Activity;

    invoke-direct {v2, v3}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    iput-object v2, p0, Lorg/ichthys/abyss/BluetoothRows;->mList:Landroid/widget/LinearLayout;

    invoke-virtual {v2, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    iget-object v2, p0, Lorg/ichthys/abyss/BluetoothRows;->mList:Landroid/widget/LinearLayout;

    iget-object v3, p0, Lorg/ichthys/abyss/BluetoothRows;->mPage:Lorg/ichthys/abyss/Page;

    const/16 v4, 0x8

    invoke-virtual {v3, v4}, Lorg/ichthys/abyss/Page;->lp(I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v3

    invoke-virtual {v0, v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    iget-object v2, p0, Lorg/ichthys/abyss/BluetoothRows;->mPage:Lorg/ichthys/abyss/Page;

    iget-object v3, v2, Lorg/ichthys/abyss/Page;->a:Landroid/app/Activity;

    const v4, 0x7f040023

    invoke-virtual {v3, v4}, Landroid/app/Activity;->getString(I)Ljava/lang/String;

    move-result-object v3

    iget-object v4, p0, Lorg/ichthys/abyss/BluetoothRows;->mPage:Lorg/ichthys/abyss/Page;

    invoke-virtual {v4, v1}, Lorg/ichthys/abyss/Page;->bodyFace(Z)Landroid/graphics/Typeface;

    move-result-object v4

    const/high16 v5, 0x41700000    # 15.0f

    const v6, 0x7f010008

    invoke-virtual {v2, v3, v5, v6, v4}, Lorg/ichthys/abyss/Page;->text(Ljava/lang/CharSequence;FILandroid/graphics/Typeface;)Landroid/widget/TextView;

    move-result-object v2

    const/16 v3, 0x11

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setGravity(I)V

    iget-object v3, p0, Lorg/ichthys/abyss/BluetoothRows;->mPage:Lorg/ichthys/abyss/Page;

    const/high16 v4, 0x42300000    # 44.0f

    invoke-virtual {v3, v4}, Lorg/ichthys/abyss/Page;->dp(F)I

    move-result v3

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setMinHeight(I)V

    iget-object v3, p0, Lorg/ichthys/abyss/BluetoothRows;->mPage:Lorg/ichthys/abyss/Page;

    const/high16 v4, 0x41a00000    # 20.0f

    invoke-virtual {v3, v4}, Lorg/ichthys/abyss/Page;->dp(F)I

    move-result v3

    iget-object v5, p0, Lorg/ichthys/abyss/BluetoothRows;->mPage:Lorg/ichthys/abyss/Page;

    invoke-virtual {v5, v4}, Lorg/ichthys/abyss/Page;->dp(F)I

    move-result v4

    const/4 v5, 0x0

    invoke-virtual {v2, v3, v5, v4, v5}, Landroid/widget/TextView;->setPadding(IIII)V

    iget-object v3, p0, Lorg/ichthys/abyss/BluetoothRows;->mPage:Lorg/ichthys/abyss/Page;

    invoke-virtual {v3}, Lorg/ichthys/abyss/Page;->outlineDrawable()Landroid/graphics/drawable/Drawable;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    invoke-virtual {v2, v1}, Landroid/widget/TextView;->setClickable(Z)V

    invoke-virtual {v2, v1}, Landroid/widget/TextView;->setFocusable(Z)V

    new-instance v1, Lorg/ichthys/abyss/BluetoothRows$$ExternalSyntheticLambda0;

    invoke-direct {v1, p0}, Lorg/ichthys/abyss/BluetoothRows$$ExternalSyntheticLambda0;-><init>(Lorg/ichthys/abyss/BluetoothRows;)V

    invoke-virtual {v2, v1}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v3, -0x2

    invoke-direct {v1, v3, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    iget-object v3, p0, Lorg/ichthys/abyss/BluetoothRows;->mPage:Lorg/ichthys/abyss/Page;

    const/high16 v4, 0x41400000    # 12.0f

    invoke-virtual {v3, v4}, Lorg/ichthys/abyss/Page;->dp(F)I

    move-result v3

    iput v3, v1, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    invoke-virtual {v0, v2, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    invoke-virtual {p1, v0}, Lorg/ichthys/abyss/Page$Group;->view(Landroid/view/View;)Landroid/widget/LinearLayout;

    iget-object p1, p0, Lorg/ichthys/abyss/BluetoothRows;->mPage:Lorg/ichthys/abyss/Page;

    new-instance v0, Lorg/ichthys/abyss/BluetoothRows$$ExternalSyntheticLambda1;

    invoke-direct {v0, p0}, Lorg/ichthys/abyss/BluetoothRows$$ExternalSyntheticLambda1;-><init>(Lorg/ichthys/abyss/BluetoothRows;)V

    invoke-virtual {p1, v0}, Lorg/ichthys/abyss/Page;->onRefresh(Ljava/lang/Runnable;)V

    return-void
.end method
