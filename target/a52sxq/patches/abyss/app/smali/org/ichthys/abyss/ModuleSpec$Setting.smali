.class final Lorg/ichthys/abyss/ModuleSpec$Setting;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/ichthys/abyss/ModuleSpec;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "Setting"
.end annotation


# instance fields
.field final choices:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "[",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field def:Ljava/lang/Object;

.field env:Ljava/lang/String;

.field help:Ljava/lang/String;

.field integer:Z

.field key:Ljava/lang/String;

.field label:Ljava/lang/String;

.field max:Ljava/lang/Double;

.field maxLength:I

.field min:Ljava/lang/Double;

.field minLength:I

.field optional:Z

.field pattern:Ljava/lang/String;

.field step:D

.field type:Ljava/lang/String;

.field unit:Ljava/lang/String;


# direct methods
.method constructor <init>()V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-wide/high16 v0, 0x3ff0000000000000L    # 1.0

    iput-wide v0, p0, Lorg/ichthys/abyss/ModuleSpec$Setting;->step:D

    const/16 v0, 0xc8

    iput v0, p0, Lorg/ichthys/abyss/ModuleSpec$Setting;->maxLength:I

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lorg/ichthys/abyss/ModuleSpec$Setting;->choices:Ljava/util/List;

    return-void
.end method

.method static setValues(Ljava/lang/String;)Ljava/util/List;
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/List<",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    const-string v1, ","

    invoke-virtual {p0, v1}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p0

    array-length v1, p0

    const/4 v2, 0x0

    :goto_d
    if-ge v2, v1, :cond_25

    aget-object v3, p0, v2

    invoke-virtual {v3}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/String;->isEmpty()Z

    move-result v4

    if-nez v4, :cond_22

    invoke-virtual {v3}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v3

    invoke-interface {v0, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_22
    add-int/lit8 v2, v2, 0x1

    goto :goto_d

    :cond_25
    return-object v0
.end method


# virtual methods
.method check(Ljava/lang/Object;)Ljava/lang/String;
    .registers 3

    sget-object v0, Lorg/ichthys/abyss/ModuleSpec;->ENGLISH:Lorg/ichthys/abyss/ModuleSpec$Words;

    invoke-virtual {p0, p1, v0}, Lorg/ichthys/abyss/ModuleSpec$Setting;->check(Ljava/lang/Object;Lorg/ichthys/abyss/ModuleSpec$Words;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method check(Ljava/lang/Object;Lorg/ichthys/abyss/ModuleSpec$Words;)Ljava/lang/String;
    .registers 12

    const/4 v0, 0x0

    if-nez p1, :cond_1c

    iget-boolean p1, p0, Lorg/ichthys/abyss/ModuleSpec$Setting;->optional:Z

    if-nez p1, :cond_1b

    invoke-virtual {p0}, Lorg/ichthys/abyss/ModuleSpec$Setting;->isSecret()Z

    move-result p1

    if-eqz p1, :cond_e

    goto :goto_1b

    :cond_e
    iget-object p0, p0, Lorg/ichthys/abyss/ModuleSpec$Setting;->label:Ljava/lang/String;

    filled-new-array {p0}, [Ljava/lang/Object;

    move-result-object p0

    const-string p1, "%1$s is needed"

    invoke-interface {p2, p1, p0}, Lorg/ichthys/abyss/ModuleSpec$Words;->say(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_1b
    :goto_1b
    return-object v0

    :cond_1c
    iget-object v1, p0, Lorg/ichthys/abyss/ModuleSpec$Setting;->type:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->hashCode()I

    invoke-virtual {v1}, Ljava/lang/String;->hashCode()I

    move-result v2

    const/4 v3, 0x0

    const/4 v4, -0x1

    sparse-switch v2, :sswitch_data_240

    goto :goto_6c

    :sswitch_2b
    const-string v2, "text"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_34

    goto :goto_6c

    :cond_34
    const/4 v4, 0x5

    goto :goto_6c

    :sswitch_36
    const-string v2, "enum"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_3f

    goto :goto_6c

    :cond_3f
    const/4 v4, 0x4

    goto :goto_6c

    :sswitch_41
    const-string v2, "bool"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_4a

    goto :goto_6c

    :cond_4a
    const/4 v4, 0x3

    goto :goto_6c

    :sswitch_4c
    const-string v2, "set"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_55

    goto :goto_6c

    :cond_55
    const/4 v4, 0x2

    goto :goto_6c

    :sswitch_57
    const-string v2, "secret"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_60

    goto :goto_6c

    :cond_60
    const/4 v4, 0x1

    goto :goto_6c

    :sswitch_62
    const-string v2, "number"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_6b

    goto :goto_6c

    :cond_6b
    move v4, v3

    :goto_6c
    const-string v1, "%1$s: not one of the choices"

    packed-switch v4, :pswitch_data_25a

    const-string p0, "unknown type"

    return-object p0

    :pswitch_74
    iget-object v2, p0, Lorg/ichthys/abyss/ModuleSpec$Setting;->choices:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_7a
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_8f

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, [Ljava/lang/String;

    aget-object v4, v4, v3

    invoke-virtual {v4, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_7a

    return-object v0

    :cond_8f
    iget-object p0, p0, Lorg/ichthys/abyss/ModuleSpec$Setting;->label:Ljava/lang/String;

    filled-new-array {p0}, [Ljava/lang/Object;

    move-result-object p0

    invoke-interface {p2, v1, p0}, Lorg/ichthys/abyss/ModuleSpec$Words;->say(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    :pswitch_9a
    instance-of p1, p1, Ljava/lang/Boolean;

    if-eqz p1, :cond_9f

    return-object v0

    :cond_9f
    iget-object p0, p0, Lorg/ichthys/abyss/ModuleSpec$Setting;->label:Ljava/lang/String;

    filled-new-array {p0}, [Ljava/lang/Object;

    move-result-object p0

    const-string p1, "%1$s must be on or off"

    invoke-interface {p2, p1, p0}, Lorg/ichthys/abyss/ModuleSpec$Words;->say(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    :pswitch_ac
    instance-of v2, p1, Ljava/util/List;

    if-nez v2, :cond_bd

    iget-object p0, p0, Lorg/ichthys/abyss/ModuleSpec$Setting;->label:Ljava/lang/String;

    filled-new-array {p0}, [Ljava/lang/Object;

    move-result-object p0

    const-string p1, "%1$s must be a list of choices"

    invoke-interface {p2, p1, p0}, Lorg/ichthys/abyss/ModuleSpec$Words;->say(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_bd
    check-cast p1, Ljava/util/List;

    new-instance v2, Ljava/util/HashSet;

    invoke-direct {v2}, Ljava/util/HashSet;-><init>()V

    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :cond_c8
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_100

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    iget-object v6, p0, Lorg/ichthys/abyss/ModuleSpec$Setting;->choices:Ljava/util/List;

    invoke-interface {v6}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v6

    move v7, v3

    :goto_d9
    invoke-interface {v6}, Ljava/util/Iterator;->hasNext()Z

    move-result v8

    if-eqz v8, :cond_ed

    invoke-interface {v6}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v8

    check-cast v8, [Ljava/lang/String;

    aget-object v8, v8, v3

    invoke-virtual {v8, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    or-int/2addr v7, v8

    goto :goto_d9

    :cond_ed
    if-eqz v7, :cond_f5

    invoke-interface {v2, v5}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_c8

    :cond_f5
    iget-object p0, p0, Lorg/ichthys/abyss/ModuleSpec$Setting;->label:Ljava/lang/String;

    filled-new-array {p0}, [Ljava/lang/Object;

    move-result-object p0

    invoke-interface {p2, v1, p0}, Lorg/ichthys/abyss/ModuleSpec$Words;->say(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_100
    iget-object v1, p0, Lorg/ichthys/abyss/ModuleSpec$Setting;->min:Ljava/lang/Double;

    if-eqz v1, :cond_126

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v1

    int-to-double v1, v1

    iget-object v3, p0, Lorg/ichthys/abyss/ModuleSpec$Setting;->min:Ljava/lang/Double;

    invoke-virtual {v3}, Ljava/lang/Double;->doubleValue()D

    move-result-wide v3

    cmpg-double v1, v1, v3

    if-gez v1, :cond_126

    iget-object p1, p0, Lorg/ichthys/abyss/ModuleSpec$Setting;->label:Ljava/lang/String;

    iget-object p0, p0, Lorg/ichthys/abyss/ModuleSpec$Setting;->min:Ljava/lang/Double;

    invoke-static {p0}, Lorg/ichthys/abyss/ModuleSpec;->fmt(Ljava/lang/Double;)Ljava/lang/String;

    move-result-object p0

    filled-new-array {p1, p0}, [Ljava/lang/Object;

    move-result-object p0

    const-string p1, "%1$s: pick at least %2$s"

    invoke-interface {p2, p1, p0}, Lorg/ichthys/abyss/ModuleSpec$Words;->say(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_126
    iget-object v1, p0, Lorg/ichthys/abyss/ModuleSpec$Setting;->max:Ljava/lang/Double;

    if-eqz v1, :cond_14c

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result p1

    int-to-double v1, p1

    iget-object p1, p0, Lorg/ichthys/abyss/ModuleSpec$Setting;->max:Ljava/lang/Double;

    invoke-virtual {p1}, Ljava/lang/Double;->doubleValue()D

    move-result-wide v3

    cmpl-double p1, v1, v3

    if-lez p1, :cond_14c

    iget-object p1, p0, Lorg/ichthys/abyss/ModuleSpec$Setting;->label:Ljava/lang/String;

    iget-object p0, p0, Lorg/ichthys/abyss/ModuleSpec$Setting;->max:Ljava/lang/Double;

    invoke-static {p0}, Lorg/ichthys/abyss/ModuleSpec;->fmt(Ljava/lang/Double;)Ljava/lang/String;

    move-result-object p0

    filled-new-array {p1, p0}, [Ljava/lang/Object;

    move-result-object p0

    const-string p1, "%1$s: pick at most %2$s"

    invoke-interface {p2, p1, p0}, Lorg/ichthys/abyss/ModuleSpec$Words;->say(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_14c
    return-object v0

    :pswitch_14d
    instance-of v1, p1, Ljava/lang/String;

    if-nez v1, :cond_15e

    iget-object p0, p0, Lorg/ichthys/abyss/ModuleSpec$Setting;->label:Ljava/lang/String;

    filled-new-array {p0}, [Ljava/lang/Object;

    move-result-object p0

    const-string p1, "%1$s must be text"

    invoke-interface {p2, p1, p0}, Lorg/ichthys/abyss/ModuleSpec$Words;->say(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_15e
    check-cast p1, Ljava/lang/String;

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v1

    iget v2, p0, Lorg/ichthys/abyss/ModuleSpec$Setting;->minLength:I

    if-lt v1, v2, :cond_191

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v1

    iget v2, p0, Lorg/ichthys/abyss/ModuleSpec$Setting;->maxLength:I

    if-le v1, v2, :cond_171

    goto :goto_191

    :cond_171
    iget-object v1, p0, Lorg/ichthys/abyss/ModuleSpec$Setting;->pattern:Ljava/lang/String;

    if-eqz v1, :cond_190

    invoke-static {v1}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object p1

    invoke-virtual {p1}, Ljava/util/regex/Matcher;->matches()Z

    move-result p1

    if-nez p1, :cond_190

    iget-object p0, p0, Lorg/ichthys/abyss/ModuleSpec$Setting;->label:Ljava/lang/String;

    filled-new-array {p0}, [Ljava/lang/Object;

    move-result-object p0

    const-string p1, "%1$s doesn\'t look right"

    invoke-interface {p2, p1, p0}, Lorg/ichthys/abyss/ModuleSpec$Words;->say(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_190
    return-object v0

    :cond_191
    :goto_191
    iget-object p1, p0, Lorg/ichthys/abyss/ModuleSpec$Setting;->label:Ljava/lang/String;

    iget v0, p0, Lorg/ichthys/abyss/ModuleSpec$Setting;->minLength:I

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    iget p0, p0, Lorg/ichthys/abyss/ModuleSpec$Setting;->maxLength:I

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    filled-new-array {p1, v0, p0}, [Ljava/lang/Object;

    move-result-object p0

    const-string p1, "%1$s: %2$s to %3$s characters"

    invoke-interface {p2, p1, p0}, Lorg/ichthys/abyss/ModuleSpec$Words;->say(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    :pswitch_1ba
    instance-of v1, p1, Ljava/lang/Long;

    if-nez v1, :cond_1cf

    instance-of v1, p1, Ljava/lang/Double;

    if-nez v1, :cond_1cf

    iget-object p0, p0, Lorg/ichthys/abyss/ModuleSpec$Setting;->label:Ljava/lang/String;

    filled-new-array {p0}, [Ljava/lang/Object;

    move-result-object p0

    const-string p1, "%1$s must be a number"

    invoke-interface {p2, p1, p0}, Lorg/ichthys/abyss/ModuleSpec$Words;->say(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_1cf
    check-cast p1, Ljava/lang/Number;

    invoke-virtual {p1}, Ljava/lang/Number;->doubleValue()D

    move-result-wide v1

    iget-boolean p1, p0, Lorg/ichthys/abyss/ModuleSpec$Setting;->integer:Z

    if-eqz p1, :cond_1ee

    invoke-static {v1, v2}, Ljava/lang/Math;->rint(D)D

    move-result-wide v3

    cmpl-double p1, v1, v3

    if-eqz p1, :cond_1ee

    iget-object p0, p0, Lorg/ichthys/abyss/ModuleSpec$Setting;->label:Ljava/lang/String;

    filled-new-array {p0}, [Ljava/lang/Object;

    move-result-object p0

    const-string p1, "%1$s must be a whole number"

    invoke-interface {p2, p1, p0}, Lorg/ichthys/abyss/ModuleSpec$Words;->say(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_1ee
    iget-object p1, p0, Lorg/ichthys/abyss/ModuleSpec$Setting;->min:Ljava/lang/Double;

    if-eqz p1, :cond_1fa

    invoke-virtual {p1}, Ljava/lang/Double;->doubleValue()D

    move-result-wide v3

    cmpg-double p1, v1, v3

    if-ltz p1, :cond_206

    :cond_1fa
    iget-object p1, p0, Lorg/ichthys/abyss/ModuleSpec$Setting;->max:Ljava/lang/Double;

    if-eqz p1, :cond_23e

    invoke-virtual {p1}, Ljava/lang/Double;->doubleValue()D

    move-result-wide v3

    cmpl-double p1, v1, v3

    if-lez p1, :cond_23e

    :cond_206
    iget-object p1, p0, Lorg/ichthys/abyss/ModuleSpec$Setting;->unit:Ljava/lang/String;

    if-nez p1, :cond_223

    iget-object p1, p0, Lorg/ichthys/abyss/ModuleSpec$Setting;->label:Ljava/lang/String;

    iget-object v0, p0, Lorg/ichthys/abyss/ModuleSpec$Setting;->min:Ljava/lang/Double;

    invoke-static {v0}, Lorg/ichthys/abyss/ModuleSpec;->fmt(Ljava/lang/Double;)Ljava/lang/String;

    move-result-object v0

    iget-object p0, p0, Lorg/ichthys/abyss/ModuleSpec$Setting;->max:Ljava/lang/Double;

    invoke-static {p0}, Lorg/ichthys/abyss/ModuleSpec;->fmt(Ljava/lang/Double;)Ljava/lang/String;

    move-result-object p0

    filled-new-array {p1, v0, p0}, [Ljava/lang/Object;

    move-result-object p0

    const-string p1, "%1$s must be %2$s to %3$s"

    invoke-interface {p2, p1, p0}, Lorg/ichthys/abyss/ModuleSpec$Words;->say(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_223
    iget-object p1, p0, Lorg/ichthys/abyss/ModuleSpec$Setting;->label:Ljava/lang/String;

    iget-object v0, p0, Lorg/ichthys/abyss/ModuleSpec$Setting;->min:Ljava/lang/Double;

    invoke-static {v0}, Lorg/ichthys/abyss/ModuleSpec;->fmt(Ljava/lang/Double;)Ljava/lang/String;

    move-result-object v0

    iget-object v1, p0, Lorg/ichthys/abyss/ModuleSpec$Setting;->max:Ljava/lang/Double;

    invoke-static {v1}, Lorg/ichthys/abyss/ModuleSpec;->fmt(Ljava/lang/Double;)Ljava/lang/String;

    move-result-object v1

    iget-object p0, p0, Lorg/ichthys/abyss/ModuleSpec$Setting;->unit:Ljava/lang/String;

    filled-new-array {p1, v0, v1, p0}, [Ljava/lang/Object;

    move-result-object p0

    const-string p1, "%1$s must be %2$s to %3$s %4$s"

    invoke-interface {p2, p1, p0}, Lorg/ichthys/abyss/ModuleSpec$Words;->say(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_23e
    return-object v0

    nop

    :sswitch_data_240
    .sparse-switch
        -0x3da724b7 -> :sswitch_62
        -0x3604b150 -> :sswitch_57
        0x1bc62 -> :sswitch_4c
        0x2e3aea -> :sswitch_41
        0x2f9501 -> :sswitch_36
        0x36452d -> :sswitch_2b
    .end sparse-switch

    :pswitch_data_25a
    .packed-switch 0x0
        :pswitch_1ba
        :pswitch_14d
        :pswitch_ac
        :pswitch_9a
        :pswitch_74
        :pswitch_14d
    .end packed-switch
.end method

.method envValue(Ljava/lang/Object;)Ljava/lang/String;
    .registers 6

    instance-of p0, p1, Ljava/lang/Double;

    if-eqz p0, :cond_20

    move-object p0, p1

    check-cast p0, Ljava/lang/Double;

    invoke-virtual {p0}, Ljava/lang/Double;->doubleValue()D

    move-result-wide v0

    invoke-virtual {p0}, Ljava/lang/Double;->doubleValue()D

    move-result-wide v2

    invoke-static {v2, v3}, Ljava/lang/Math;->rint(D)D

    move-result-wide v2

    cmpl-double v0, v0, v2

    if-nez v0, :cond_20

    invoke-virtual {p0}, Ljava/lang/Double;->longValue()J

    move-result-wide p0

    invoke-static {p0, p1}, Ljava/lang/Long;->toString(J)Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_20
    instance-of p0, p1, Ljava/util/List;

    if-eqz p0, :cond_50

    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    check-cast p1, Ljava/util/List;

    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_2f
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_4b

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->length()I

    move-result v1

    if-nez v1, :cond_42

    const-string v1, ""

    goto :goto_44

    :cond_42
    const-string v1, ","

    :goto_44
    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    goto :goto_2f

    :cond_4b
    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_50
    invoke-static {p1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method isSecret()Z
    .registers 2

    const-string v0, "secret"

    iget-object p0, p0, Lorg/ichthys/abyss/ModuleSpec$Setting;->type:Ljava/lang/String;

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    return p0
.end method

.method knownValues(Ljava/util/List;)Ljava/util/List;
    .registers 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/Object;",
            ">;)",
            "Ljava/util/List<",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_9
    :goto_9
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_3b

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    iget-object v2, p0, Lorg/ichthys/abyss/ModuleSpec$Setting;->choices:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    const/4 v3, 0x0

    move v4, v3

    :goto_1b
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_2f

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, [Ljava/lang/String;

    aget-object v5, v5, v3

    invoke-virtual {v5, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    or-int/2addr v4, v5

    goto :goto_1b

    :cond_2f
    if-eqz v4, :cond_9

    invoke-interface {v0, v1}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_9

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_9

    :cond_3b
    return-object v0
.end method

.method parse(Ljava/lang/String;)Ljava/lang/Object;
    .registers 5

    if-nez p1, :cond_5

    const-string v0, ""

    goto :goto_9

    :cond_5
    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    :goto_9
    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_11

    const/4 p0, 0x0

    return-object p0

    :cond_11
    const-string v1, "number"

    iget-object v2, p0, Lorg/ichthys/abyss/ModuleSpec$Setting;->type:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_3a

    :try_start_1b
    iget-boolean p0, p0, Lorg/ichthys/abyss/ModuleSpec$Setting;->integer:Z

    if-nez p0, :cond_31

    const-string p0, "-?[0-9]+"

    invoke-virtual {v0, p0}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_28

    goto :goto_31

    :cond_28
    invoke-static {v0}, Ljava/lang/Double;->parseDouble(Ljava/lang/String;)D

    move-result-wide p0

    invoke-static {p0, p1}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object p0

    return-object p0

    :cond_31
    :goto_31
    invoke-static {v0}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide p0

    invoke-static {p0, p1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p0
    :try_end_39
    .catch Ljava/lang/NumberFormatException; {:try_start_1b .. :try_end_39} :catch_45

    return-object p0

    :cond_3a
    const-string v1, "secret"

    iget-object p0, p0, Lorg/ichthys/abyss/ModuleSpec$Setting;->type:Ljava/lang/String;

    invoke-virtual {v1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_45

    return-object p1

    :catch_45
    :cond_45
    return-object v0
.end method
