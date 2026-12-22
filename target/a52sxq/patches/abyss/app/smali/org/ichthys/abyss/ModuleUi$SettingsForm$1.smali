.class Lorg/ichthys/abyss/ModuleUi$SettingsForm$1;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/text/TextWatcher;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lorg/ichthys/abyss/ModuleUi$SettingsForm;-><init>(Landroid/view/ViewGroup;Lorg/ichthys/abyss/ModuleSpec;Ljava/util/Map;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lorg/ichthys/abyss/ModuleUi$SettingsForm;


# direct methods
.method constructor <init>(Lorg/ichthys/abyss/ModuleUi$SettingsForm;)V
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    iput-object p1, p0, Lorg/ichthys/abyss/ModuleUi$SettingsForm$1;->this$0:Lorg/ichthys/abyss/ModuleUi$SettingsForm;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public afterTextChanged(Landroid/text/Editable;)V
    .registers 2

    iget-object p0, p0, Lorg/ichthys/abyss/ModuleUi$SettingsForm$1;->this$0:Lorg/ichthys/abyss/ModuleUi$SettingsForm;

    invoke-static {p0}, Lorg/ichthys/abyss/ModuleUi$SettingsForm;->-$$Nest$mchanged(Lorg/ichthys/abyss/ModuleUi$SettingsForm;)V

    return-void
.end method

.method public beforeTextChanged(Ljava/lang/CharSequence;III)V
    .registers 5

    return-void
.end method

.method public onTextChanged(Ljava/lang/CharSequence;III)V
    .registers 5

    return-void
.end method
