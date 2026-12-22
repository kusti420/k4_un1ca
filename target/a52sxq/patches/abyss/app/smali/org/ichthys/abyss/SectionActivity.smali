.class public final Lorg/ichthys/abyss/SectionActivity;
.super Landroid/app/Activity;


# static fields
.field static final EXTRA_SECTION:Ljava/lang/String; = "org.ichthys.abyss.SECTION"


# instance fields
.field private mPage:Lorg/ichthys/abyss/Page;


# direct methods
.method public constructor <init>()V
    .registers 1

    invoke-direct {p0}, Landroid/app/Activity;-><init>()V

    return-void
.end method

.method static intent(Landroid/content/Context;Ljava/lang/String;)Landroid/content/Intent;
    .registers 4

    new-instance v0, Landroid/content/Intent;

    const-class v1, Lorg/ichthys/abyss/SectionActivity;

    invoke-direct {v0, p0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const-string p0, "org.ichthys.abyss.SECTION"

    invoke-virtual {v0, p0, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method protected onActivityResult(IILandroid/content/Intent;)V
    .registers 4

    invoke-super {p0, p1, p2, p3}, Landroid/app/Activity;->onActivityResult(IILandroid/content/Intent;)V

    iget-object p0, p0, Lorg/ichthys/abyss/SectionActivity;->mPage:Lorg/ichthys/abyss/Page;

    if-eqz p0, :cond_a

    invoke-virtual {p0, p1, p2, p3}, Lorg/ichthys/abyss/Page;->onActivityResult(IILandroid/content/Intent;)V

    :cond_a
    return-void
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .registers 7

    invoke-super {p0, p1}, Landroid/app/Activity;->onCreate(Landroid/os/Bundle;)V

    invoke-virtual {p0}, Lorg/ichthys/abyss/SectionActivity;->getIntent()Landroid/content/Intent;

    move-result-object v0

    const-string v1, "org.ichthys.abyss.SECTION"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lorg/ichthys/abyss/Sections;->find(Ljava/lang/String;)Lorg/ichthys/abyss/Sections$Section;

    move-result-object v0

    if-eqz v0, :cond_45

    iget-object v1, v0, Lorg/ichthys/abyss/Sections$Section;->build:Ljava/util/function/Consumer;

    if-nez v1, :cond_1c

    goto :goto_45

    :cond_1c
    new-instance v1, Lorg/ichthys/abyss/Page;

    iget v2, v0, Lorg/ichthys/abyss/Sections$Section;->title:I

    invoke-virtual {p0, v2}, Lorg/ichthys/abyss/SectionActivity;->getString(I)Ljava/lang/String;

    move-result-object v2

    const/4 v3, 0x1

    invoke-direct {v1, p0, v2, v3}, Lorg/ichthys/abyss/Page;-><init>(Landroid/app/Activity;Ljava/lang/CharSequence;Z)V

    iput-object v1, p0, Lorg/ichthys/abyss/SectionActivity;->mPage:Lorg/ichthys/abyss/Page;

    iget-object v2, v0, Lorg/ichthys/abyss/Sections$Section;->id:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "section:"

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, p1, v2}, Lorg/ichthys/abyss/Page;->restoreResults(Landroid/os/Bundle;Ljava/lang/String;)V

    iget-object p1, v0, Lorg/ichthys/abyss/Sections$Section;->build:Ljava/util/function/Consumer;

    iget-object p0, p0, Lorg/ichthys/abyss/SectionActivity;->mPage:Lorg/ichthys/abyss/Page;

    invoke-interface {p1, p0}, Ljava/util/function/Consumer;->accept(Ljava/lang/Object;)V

    return-void

    :cond_45
    :goto_45
    invoke-virtual {p0}, Lorg/ichthys/abyss/SectionActivity;->finish()V

    return-void
.end method

.method protected onResume()V
    .registers 1

    invoke-super {p0}, Landroid/app/Activity;->onResume()V

    iget-object p0, p0, Lorg/ichthys/abyss/SectionActivity;->mPage:Lorg/ichthys/abyss/Page;

    if-eqz p0, :cond_a

    invoke-virtual {p0}, Lorg/ichthys/abyss/Page;->refresh()V

    :cond_a
    return-void
.end method

.method protected onSaveInstanceState(Landroid/os/Bundle;)V
    .registers 3

    iget-object v0, p0, Lorg/ichthys/abyss/SectionActivity;->mPage:Lorg/ichthys/abyss/Page;

    if-eqz v0, :cond_7

    invoke-virtual {v0, p1}, Lorg/ichthys/abyss/Page;->saveResults(Landroid/os/Bundle;)V

    :cond_7
    invoke-super {p0, p1}, Landroid/app/Activity;->onSaveInstanceState(Landroid/os/Bundle;)V

    return-void
.end method
