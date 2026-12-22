.class Lorg/ichthys/abyss/EntryActivity$1;
.super Landroid/media/AudioDeviceCallback;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/ichthys/abyss/EntryActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lorg/ichthys/abyss/EntryActivity;


# direct methods
.method constructor <init>(Lorg/ichthys/abyss/EntryActivity;)V
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    iput-object p1, p0, Lorg/ichthys/abyss/EntryActivity$1;->this$0:Lorg/ichthys/abyss/EntryActivity;

    invoke-direct {p0}, Landroid/media/AudioDeviceCallback;-><init>()V

    return-void
.end method


# virtual methods
.method public onAudioDevicesAdded([Landroid/media/AudioDeviceInfo;)V
    .registers 2

    iget-object p0, p0, Lorg/ichthys/abyss/EntryActivity$1;->this$0:Lorg/ichthys/abyss/EntryActivity;

    invoke-static {p0}, Lorg/ichthys/abyss/EntryActivity;->-$$Nest$mrefreshState(Lorg/ichthys/abyss/EntryActivity;)V

    return-void
.end method

.method public onAudioDevicesRemoved([Landroid/media/AudioDeviceInfo;)V
    .registers 2

    iget-object p0, p0, Lorg/ichthys/abyss/EntryActivity$1;->this$0:Lorg/ichthys/abyss/EntryActivity;

    invoke-static {p0}, Lorg/ichthys/abyss/EntryActivity;->-$$Nest$mrefreshState(Lorg/ichthys/abyss/EntryActivity;)V

    return-void
.end method
