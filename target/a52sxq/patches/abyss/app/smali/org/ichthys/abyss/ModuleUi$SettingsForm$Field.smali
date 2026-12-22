.class final Lorg/ichthys/abyss/ModuleUi$SettingsForm$Field;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/ichthys/abyss/ModuleUi$SettingsForm;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "Field"
.end annotation


# instance fields
.field checks:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Landroid/widget/CheckBox;",
            ">;"
        }
    .end annotation
.end field

.field edit:Landroid/widget/EditText;

.field error:Landroid/widget/TextView;

.field group:Landroid/widget/RadioGroup;

.field groupValues:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field s:Lorg/ichthys/abyss/ModuleSpec$Setting;

.field toggle:Landroid/widget/CompoundButton;

.field unset:Z


# direct methods
.method private constructor <init>()V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lorg/ichthys/abyss/ModuleUi$SettingsForm$Field;->groupValues:Ljava/util/List;

    return-void
.end method

.method synthetic constructor <init>(Lorg/ichthys/abyss/ModuleUi-IA;)V
    .registers 2

    invoke-direct {p0}, Lorg/ichthys/abyss/ModuleUi$SettingsForm$Field;-><init>()V

    return-void
.end method
