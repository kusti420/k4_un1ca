.class final Lorg/ichthys/abyss/ModuleInstallActivity$Install;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/ichthys/abyss/ModuleInstallActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "Install"
.end annotation


# instance fields
.field done:Z

.field final draft:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation
.end field

.field final fileName:Ljava/lang/String;

.field final old:Lorg/ichthys/abyss/ModuleStore$Installed;

.field owner:Lorg/ichthys/abyss/ModuleInstallActivity;

.field final pkg:Lorg/ichthys/abyss/ModulePackage;

.field final spec:Lorg/ichthys/abyss/ModuleSpec;

.field success:Z

.field final values:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public static synthetic $r8$lambda$xS5SmJdcjDQRAdBwkuV2SJ_WdKk(Lorg/ichthys/abyss/ModuleInstallActivity$Install;Z)V
    .registers 2

    invoke-direct {p0, p1}, Lorg/ichthys/abyss/ModuleInstallActivity$Install;->lambda$run$0(Z)V

    return-void
.end method

.method constructor <init>(Lorg/ichthys/abyss/ModulePackage;Lorg/ichthys/abyss/ModuleSpec;Lorg/ichthys/abyss/ModuleStore$Installed;Ljava/lang/String;Ljava/util/Map;Ljava/util/Map;)V
    .registers 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/ichthys/abyss/ModulePackage;",
            "Lorg/ichthys/abyss/ModuleSpec;",
            "Lorg/ichthys/abyss/ModuleStore$Installed;",
            "Ljava/lang/String;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            ">;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            ">;)V"
        }
    .end annotation

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p6, p0, Lorg/ichthys/abyss/ModuleInstallActivity$Install;->draft:Ljava/util/Map;

    iput-object p1, p0, Lorg/ichthys/abyss/ModuleInstallActivity$Install;->pkg:Lorg/ichthys/abyss/ModulePackage;

    iput-object p2, p0, Lorg/ichthys/abyss/ModuleInstallActivity$Install;->spec:Lorg/ichthys/abyss/ModuleSpec;

    iput-object p3, p0, Lorg/ichthys/abyss/ModuleInstallActivity$Install;->old:Lorg/ichthys/abyss/ModuleStore$Installed;

    iput-object p4, p0, Lorg/ichthys/abyss/ModuleInstallActivity$Install;->fileName:Ljava/lang/String;

    iput-object p5, p0, Lorg/ichthys/abyss/ModuleInstallActivity$Install;->values:Ljava/util/Map;

    return-void
.end method

.method private synthetic lambda$run$0(Z)V
    .registers 2

    iput-boolean p1, p0, Lorg/ichthys/abyss/ModuleInstallActivity$Install;->success:Z

    const/4 p1, 0x1

    iput-boolean p1, p0, Lorg/ichthys/abyss/ModuleInstallActivity$Install;->done:Z

    iget-object p1, p0, Lorg/ichthys/abyss/ModuleInstallActivity$Install;->owner:Lorg/ichthys/abyss/ModuleInstallActivity;

    if-eqz p1, :cond_c

    invoke-static {p1, p0}, Lorg/ichthys/abyss/ModuleInstallActivity;->-$$Nest$mcomplete(Lorg/ichthys/abyss/ModuleInstallActivity;Lorg/ichthys/abyss/ModuleInstallActivity$Install;)V

    :cond_c
    return-void
.end method


# virtual methods
.method public run()V
    .registers 10

    :try_start_0
    new-instance v0, Lorg/ichthys/abyss/ModuleStore;

    new-instance v1, Ljava/io/File;

    const-string v2, "/data/misc/abyss"

    invoke-direct {v1, v2}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-direct {v0, v1}, Lorg/ichthys/abyss/ModuleStore;-><init>(Ljava/io/File;)V

    iget-object v1, p0, Lorg/ichthys/abyss/ModuleInstallActivity$Install;->pkg:Lorg/ichthys/abyss/ModulePackage;

    iget-object v2, p0, Lorg/ichthys/abyss/ModuleInstallActivity$Install;->spec:Lorg/ichthys/abyss/ModuleSpec;

    iget-object v3, p0, Lorg/ichthys/abyss/ModuleInstallActivity$Install;->values:Ljava/util/Map;

    const-string v4, "touch"

    iget-object v5, p0, Lorg/ichthys/abyss/ModuleInstallActivity$Install;->fileName:Ljava/lang/String;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v6

    iget-object v8, p0, Lorg/ichthys/abyss/ModuleInstallActivity$Install;->old:Lorg/ichthys/abyss/ModuleStore$Installed;

    invoke-virtual/range {v0 .. v8}, Lorg/ichthys/abyss/ModuleStore;->install(Lorg/ichthys/abyss/ModulePackage;Lorg/ichthys/abyss/ModuleSpec;Ljava/util/Map;Ljava/lang/String;Ljava/lang/String;JLorg/ichthys/abyss/ModuleStore$Installed;)V
    :try_end_1f
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_1f} :catch_21
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_1f} :catch_21

    const/4 v0, 0x1

    goto :goto_3a

    :catch_21
    move-exception v0

    iget-object v1, p0, Lorg/ichthys/abyss/ModuleInstallActivity$Install;->spec:Lorg/ichthys/abyss/ModuleSpec;

    iget-object v1, v1, Lorg/ichthys/abyss/ModuleSpec;->id:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "install "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "AbyssModules"

    invoke-static {v2, v1, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    const/4 v0, 0x0

    :goto_3a
    new-instance v1, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v2

    invoke-direct {v1, v2}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    new-instance v2, Lorg/ichthys/abyss/ModuleInstallActivity$Install$$ExternalSyntheticLambda0;

    invoke-direct {v2, p0, v0}, Lorg/ichthys/abyss/ModuleInstallActivity$Install$$ExternalSyntheticLambda0;-><init>(Lorg/ichthys/abyss/ModuleInstallActivity$Install;Z)V

    invoke-virtual {v1, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method
