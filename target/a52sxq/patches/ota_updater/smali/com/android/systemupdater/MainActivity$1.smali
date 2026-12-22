.class Lcom/android/systemupdater/MainActivity$1;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/systemupdater/MainActivity;->onResume()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/android/systemupdater/MainActivity;


# direct methods
.method constructor <init>(Lcom/android/systemupdater/MainActivity;)V
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    iput-object p1, p0, Lcom/android/systemupdater/MainActivity$1;->this$0:Lcom/android/systemupdater/MainActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 2

    sget-object v0, Lcom/android/systemupdater/DownloadService;->listener:Ljava/lang/Runnable;

    if-ne v0, p0, :cond_9

    iget-object p0, p0, Lcom/android/systemupdater/MainActivity$1;->this$0:Lcom/android/systemupdater/MainActivity;

    invoke-static {p0}, Lcom/android/systemupdater/MainActivity;->-$$Nest$mrender(Lcom/android/systemupdater/MainActivity;)V

    :cond_9
    return-void
.end method
