.class final Lorg/ichthys/abyss/ModuleUi$SettingsForm;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/ichthys/abyss/ModuleUi;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "SettingsForm"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/ichthys/abyss/ModuleUi$SettingsForm$Field;
    }
.end annotation


# instance fields
.field private final mC:Landroid/content/Context;

.field private final mFields:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lorg/ichthys/abyss/ModuleUi$SettingsForm$Field;",
            ">;"
        }
    .end annotation
.end field

.field private mOnChange:Ljava/lang/Runnable;


# direct methods
.method public static synthetic $r8$lambda$gYATnK-mt4vxQxGuikTURIkKSdQ(Lorg/ichthys/abyss/ModuleUi$SettingsForm;Lorg/ichthys/abyss/ModuleUi$SettingsForm$Field;Landroid/widget/CompoundButton;Z)V
    .registers 4

    invoke-direct {p0, p1, p2, p3}, Lorg/ichthys/abyss/ModuleUi$SettingsForm;->lambda$new$0(Lorg/ichthys/abyss/ModuleUi$SettingsForm$Field;Landroid/widget/CompoundButton;Z)V

    return-void
.end method

.method public static synthetic $r8$lambda$gtulRugG_wxvnsOmDPo1flN9ezE(Lorg/ichthys/abyss/ModuleUi$SettingsForm;Landroid/widget/RadioGroup;I)V
    .registers 3

    invoke-direct {p0, p1, p2}, Lorg/ichthys/abyss/ModuleUi$SettingsForm;->lambda$new$1(Landroid/widget/RadioGroup;I)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mchanged(Lorg/ichthys/abyss/ModuleUi$SettingsForm;)V
    .registers 1

    invoke-direct {p0}, Lorg/ichthys/abyss/ModuleUi$SettingsForm;->changed()V

    return-void
.end method

.method constructor <init>(Landroid/view/ViewGroup;Lorg/ichthys/abyss/ModuleSpec;Ljava/util/Map;)V
    .registers 22
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/view/ViewGroup;",
            "Lorg/ichthys/abyss/ModuleSpec;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            ">;)V"
        }
    .end annotation

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v2, p2

    move-object/from16 v3, p3

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    new-instance v4, Ljava/util/ArrayList;

    invoke-direct {v4}, Ljava/util/ArrayList;-><init>()V

    iput-object v4, v0, Lorg/ichthys/abyss/ModuleUi$SettingsForm;->mFields:Ljava/util/List;

    invoke-virtual {v1}, Landroid/view/ViewGroup;->getContext()Landroid/content/Context;

    move-result-object v4

    iput-object v4, v0, Lorg/ichthys/abyss/ModuleUi$SettingsForm;->mC:Landroid/content/Context;

    iget-object v5, v2, Lorg/ichthys/abyss/ModuleSpec;->settings:Ljava/util/List;

    invoke-interface {v5}, Ljava/util/List;->isEmpty()Z

    move-result v5

    if-eqz v5, :cond_2a

    const v5, 0x7f040077

    invoke-virtual {v4, v5}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v4

    invoke-static {v1, v4}, Lorg/ichthys/abyss/ModuleUi;->dim(Landroid/view/ViewGroup;Ljava/lang/CharSequence;)Landroid/widget/TextView;

    :cond_2a
    iget-object v2, v2, Lorg/ichthys/abyss/ModuleSpec;->settings:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    const/4 v5, 0x0

    :goto_31
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_305

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lorg/ichthys/abyss/ModuleSpec$Setting;

    new-instance v7, Lorg/ichthys/abyss/ModuleUi$SettingsForm$Field;

    const/4 v8, 0x0

    invoke-direct {v7, v8}, Lorg/ichthys/abyss/ModuleUi$SettingsForm$Field;-><init>(Lorg/ichthys/abyss/ModuleUi-IA;)V

    iput-object v6, v7, Lorg/ichthys/abyss/ModuleUi$SettingsForm$Field;->s:Lorg/ichthys/abyss/ModuleSpec$Setting;

    iget-object v8, v6, Lorg/ichthys/abyss/ModuleSpec$Setting;->key:Ljava/lang/String;

    invoke-interface {v3, v8}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_54

    iget-object v8, v6, Lorg/ichthys/abyss/ModuleSpec$Setting;->key:Ljava/lang/String;

    invoke-interface {v3, v8}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v8

    goto :goto_56

    :cond_54
    iget-object v8, v6, Lorg/ichthys/abyss/ModuleSpec$Setting;->def:Ljava/lang/Object;

    :goto_56
    iget-boolean v9, v6, Lorg/ichthys/abyss/ModuleSpec$Setting;->optional:Z

    const-string v10, "set"

    const-string v11, "bool"

    const/4 v12, 0x1

    if-eqz v9, :cond_73

    if-nez v8, :cond_73

    iget-object v9, v6, Lorg/ichthys/abyss/ModuleSpec$Setting;->type:Ljava/lang/String;

    invoke-virtual {v11, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-nez v9, :cond_71

    iget-object v9, v6, Lorg/ichthys/abyss/ModuleSpec$Setting;->type:Ljava/lang/String;

    invoke-virtual {v10, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_73

    :cond_71
    move v9, v12

    goto :goto_74

    :cond_73
    const/4 v9, 0x0

    :goto_74
    iput-boolean v9, v7, Lorg/ichthys/abyss/ModuleUi$SettingsForm$Field;->unset:Z

    iget-object v9, v6, Lorg/ichthys/abyss/ModuleSpec$Setting;->label:Ljava/lang/String;

    iget-object v13, v6, Lorg/ichthys/abyss/ModuleSpec$Setting;->unit:Ljava/lang/String;

    const-string v14, ""

    if-eqz v13, :cond_96

    iget-object v13, v6, Lorg/ichthys/abyss/ModuleSpec$Setting;->unit:Ljava/lang/String;

    new-instance v15, Ljava/lang/StringBuilder;

    const/16 p2, 0x0

    const-string v4, " ("

    invoke-direct {v15, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v15, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, ")"

    invoke-virtual {v15, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v15}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    goto :goto_99

    :cond_96
    const/16 p2, 0x0

    move-object v4, v14

    :goto_99
    new-instance v13, Ljava/lang/StringBuilder;

    invoke-direct {v13}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v13, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v13, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v13}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    const/16 v9, 0x12

    const v13, 0x7f050007

    invoke-static {v1, v13, v4, v9}, Lorg/ichthys/abyss/ModuleUi;->text(Landroid/view/ViewGroup;ILjava/lang/CharSequence;I)Landroid/widget/TextView;

    iget-object v4, v6, Lorg/ichthys/abyss/ModuleSpec$Setting;->help:Ljava/lang/String;

    if-eqz v4, :cond_b9

    iget-object v4, v6, Lorg/ichthys/abyss/ModuleSpec$Setting;->help:Ljava/lang/String;

    invoke-static {v1, v4}, Lorg/ichthys/abyss/ModuleUi;->dim(Landroid/view/ViewGroup;Ljava/lang/CharSequence;)Landroid/widget/TextView;

    :cond_b9
    iget-object v4, v6, Lorg/ichthys/abyss/ModuleSpec$Setting;->type:Ljava/lang/String;

    invoke-virtual {v4}, Ljava/lang/String;->hashCode()I

    invoke-virtual {v4}, Ljava/lang/String;->hashCode()I

    move-result v9

    const/4 v13, 0x2

    const/4 v15, -0x1

    sparse-switch v9, :sswitch_data_314

    goto :goto_f0

    :sswitch_c8
    const-string v9, "enum"

    invoke-virtual {v4, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_d1

    goto :goto_f0

    :cond_d1
    const/4 v15, 0x3

    goto :goto_f0

    :sswitch_d3
    invoke-virtual {v4, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_da

    goto :goto_f0

    :cond_da
    move v15, v13

    goto :goto_f0

    :sswitch_dc
    invoke-virtual {v4, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_e3

    goto :goto_f0

    :cond_e3
    move v15, v12

    goto :goto_f0

    :sswitch_e5
    const-string v9, "secret"

    invoke-virtual {v4, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_ee

    goto :goto_f0

    :cond_ee
    move/from16 v15, p2

    :goto_f0
    const/high16 v4, 0x41800000    # 16.0f

    const v9, 0x7f010004

    const/4 v10, 0x4

    const v11, 0x7f010008

    packed-switch v15, :pswitch_data_326

    new-instance v4, Landroid/widget/EditText;

    iget-object v15, v0, Lorg/ichthys/abyss/ModuleUi$SettingsForm;->mC:Landroid/content/Context;

    invoke-direct {v4, v15}, Landroid/widget/EditText;-><init>(Landroid/content/Context;)V

    invoke-virtual {v4, v12}, Landroid/widget/EditText;->setSingleLine(Z)V

    iget-object v15, v0, Lorg/ichthys/abyss/ModuleUi$SettingsForm;->mC:Landroid/content/Context;

    invoke-virtual {v15, v11}, Landroid/content/Context;->getColor(I)I

    move-result v11

    invoke-virtual {v4, v11}, Landroid/widget/EditText;->setTextColor(I)V

    iget-object v11, v0, Lorg/ichthys/abyss/ModuleUi$SettingsForm;->mC:Landroid/content/Context;

    invoke-virtual {v11, v9}, Landroid/content/Context;->getColor(I)I

    move-result v9

    invoke-virtual {v4, v9}, Landroid/widget/EditText;->setHintTextColor(I)V

    const-string v9, "number"

    iget-object v11, v6, Lorg/ichthys/abyss/ModuleSpec$Setting;->type:Ljava/lang/String;

    invoke-virtual {v9, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_166

    iget-boolean v9, v6, Lorg/ichthys/abyss/ModuleSpec$Setting;->integer:Z

    if-nez v9, :cond_128

    const/16 v13, 0x2002

    :cond_128
    iget-object v9, v6, Lorg/ichthys/abyss/ModuleSpec$Setting;->min:Ljava/lang/Double;

    if-eqz v9, :cond_138

    iget-object v9, v6, Lorg/ichthys/abyss/ModuleSpec$Setting;->min:Ljava/lang/Double;

    invoke-virtual {v9}, Ljava/lang/Double;->doubleValue()D

    move-result-wide v11

    const-wide/16 v15, 0x0

    cmpg-double v9, v11, v15

    if-gez v9, :cond_13a

    :cond_138
    or-int/lit16 v13, v13, 0x1000

    :cond_13a
    invoke-virtual {v4, v13}, Landroid/widget/EditText;->setInputType(I)V

    iget-object v9, v6, Lorg/ichthys/abyss/ModuleSpec$Setting;->min:Ljava/lang/Double;

    if-nez v9, :cond_145

    iget-object v9, v6, Lorg/ichthys/abyss/ModuleSpec$Setting;->max:Ljava/lang/Double;

    if-eqz v9, :cond_18c

    :cond_145
    iget-object v9, v6, Lorg/ichthys/abyss/ModuleSpec$Setting;->min:Ljava/lang/Double;

    invoke-static {v9}, Lorg/ichthys/abyss/ModuleSpec;->fmt(Ljava/lang/Double;)Ljava/lang/String;

    move-result-object v9

    iget-object v11, v6, Lorg/ichthys/abyss/ModuleSpec$Setting;->max:Ljava/lang/Double;

    invoke-static {v11}, Lorg/ichthys/abyss/ModuleSpec;->fmt(Ljava/lang/Double;)Ljava/lang/String;

    move-result-object v11

    new-instance v12, Ljava/lang/StringBuilder;

    invoke-direct {v12}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v12, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v9, " \u2013 "

    invoke-virtual {v12, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v12, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v12}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    goto :goto_189

    :cond_166
    iget-object v9, v6, Lorg/ichthys/abyss/ModuleSpec$Setting;->def:Ljava/lang/Object;

    instance-of v9, v9, Ljava/lang/String;

    if-eqz v9, :cond_171

    iget-object v9, v6, Lorg/ichthys/abyss/ModuleSpec$Setting;->def:Ljava/lang/Object;

    check-cast v9, Ljava/lang/String;

    goto :goto_172

    :cond_171
    move-object v9, v14

    :goto_172
    const-string v11, "://"

    invoke-virtual {v9, v11}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v11

    if-eqz v11, :cond_17d

    const/16 v11, 0x10

    goto :goto_17f

    :cond_17d
    move/from16 v11, p2

    :goto_17f
    or-int/2addr v11, v12

    invoke-virtual {v4, v11}, Landroid/widget/EditText;->setInputType(I)V

    invoke-virtual {v9}, Ljava/lang/String;->isEmpty()Z

    move-result v11

    if-nez v11, :cond_18c

    :goto_189
    invoke-virtual {v4, v9}, Landroid/widget/EditText;->setHint(Ljava/lang/CharSequence;)V

    :cond_18c
    if-eqz v8, :cond_195

    invoke-virtual {v6, v8}, Lorg/ichthys/abyss/ModuleSpec$Setting;->envValue(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v4, v6}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    :cond_195
    new-instance v6, Lorg/ichthys/abyss/ModuleUi$SettingsForm$1;

    invoke-direct {v6, v0}, Lorg/ichthys/abyss/ModuleUi$SettingsForm$1;-><init>(Lorg/ichthys/abyss/ModuleUi$SettingsForm;)V

    invoke-virtual {v4, v6}, Landroid/widget/EditText;->addTextChangedListener(Landroid/text/TextWatcher;)V

    iget-object v6, v0, Lorg/ichthys/abyss/ModuleUi$SettingsForm;->mC:Landroid/content/Context;

    invoke-static {v6, v10}, Lorg/ichthys/abyss/ModuleUi;->lp(Landroid/content/Context;I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v6

    invoke-virtual {v1, v4, v6}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    iput-object v4, v7, Lorg/ichthys/abyss/ModuleUi$SettingsForm$Field;->edit:Landroid/widget/EditText;

    goto/16 :goto_2ab

    :pswitch_1aa
    new-instance v9, Landroid/widget/RadioGroup;

    iget-object v15, v0, Lorg/ichthys/abyss/ModuleUi$SettingsForm;->mC:Landroid/content/Context;

    invoke-direct {v9, v15}, Landroid/widget/RadioGroup;-><init>(Landroid/content/Context;)V

    iget-object v6, v6, Lorg/ichthys/abyss/ModuleSpec$Setting;->choices:Ljava/util/List;

    invoke-interface {v6}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v6

    :goto_1b7
    invoke-interface {v6}, Ljava/util/Iterator;->hasNext()Z

    move-result v15

    if-eqz v15, :cond_200

    invoke-interface {v6}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v15

    check-cast v15, [Ljava/lang/String;

    new-instance v10, Landroid/widget/RadioButton;

    move/from16 v17, v12

    iget-object v12, v0, Lorg/ichthys/abyss/ModuleUi$SettingsForm;->mC:Landroid/content/Context;

    invoke-direct {v10, v12}, Landroid/widget/RadioButton;-><init>(Landroid/content/Context;)V

    invoke-static {}, Landroid/view/View;->generateViewId()I

    move-result v12

    invoke-virtual {v10, v12}, Landroid/widget/RadioButton;->setId(I)V

    aget-object v12, v15, v17

    invoke-virtual {v10, v12}, Landroid/widget/RadioButton;->setText(Ljava/lang/CharSequence;)V

    iget-object v12, v0, Lorg/ichthys/abyss/ModuleUi$SettingsForm;->mC:Landroid/content/Context;

    invoke-virtual {v12, v11}, Landroid/content/Context;->getColor(I)I

    move-result v12

    invoke-virtual {v10, v12}, Landroid/widget/RadioButton;->setTextColor(I)V

    invoke-virtual {v10, v13, v4}, Landroid/widget/RadioButton;->setTextSize(IF)V

    invoke-virtual {v9, v10}, Landroid/widget/RadioGroup;->addView(Landroid/view/View;)V

    iget-object v12, v7, Lorg/ichthys/abyss/ModuleUi$SettingsForm$Field;->groupValues:Ljava/util/List;

    aget-object v4, v15, p2

    invoke-interface {v12, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    aget-object v4, v15, p2

    invoke-virtual {v4, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_1fb

    move/from16 v4, v17

    invoke-virtual {v10, v4}, Landroid/widget/RadioButton;->setChecked(Z)V

    :cond_1fb
    const/high16 v4, 0x41800000    # 16.0f

    const/4 v10, 0x4

    const/4 v12, 0x1

    goto :goto_1b7

    :cond_200
    new-instance v4, Lorg/ichthys/abyss/ModuleUi$SettingsForm$$ExternalSyntheticLambda1;

    invoke-direct {v4, v0}, Lorg/ichthys/abyss/ModuleUi$SettingsForm$$ExternalSyntheticLambda1;-><init>(Lorg/ichthys/abyss/ModuleUi$SettingsForm;)V

    invoke-virtual {v9, v4}, Landroid/widget/RadioGroup;->setOnCheckedChangeListener(Landroid/widget/RadioGroup$OnCheckedChangeListener;)V

    iget-object v4, v0, Lorg/ichthys/abyss/ModuleUi$SettingsForm;->mC:Landroid/content/Context;

    const/4 v6, 0x4

    invoke-static {v4, v6}, Lorg/ichthys/abyss/ModuleUi;->lp(Landroid/content/Context;I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v4

    invoke-virtual {v1, v9, v4}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    iput-object v9, v7, Lorg/ichthys/abyss/ModuleUi$SettingsForm$Field;->group:Landroid/widget/RadioGroup;

    goto/16 :goto_2ab

    :pswitch_216
    new-instance v4, Landroid/widget/Switch;

    iget-object v6, v0, Lorg/ichthys/abyss/ModuleUi$SettingsForm;->mC:Landroid/content/Context;

    invoke-direct {v4, v6}, Landroid/widget/Switch;-><init>(Landroid/content/Context;)V

    const v6, 0x7f040079

    invoke-virtual {v4, v6}, Landroid/widget/Switch;->setText(I)V

    iget-object v6, v0, Lorg/ichthys/abyss/ModuleUi$SettingsForm;->mC:Landroid/content/Context;

    invoke-virtual {v6, v11}, Landroid/content/Context;->getColor(I)I

    move-result v6

    invoke-virtual {v4, v6}, Landroid/widget/Switch;->setTextColor(I)V

    sget-object v6, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-virtual {v6, v8}, Ljava/lang/Boolean;->equals(Ljava/lang/Object;)Z

    move-result v6

    invoke-virtual {v4, v6}, Landroid/widget/Switch;->setChecked(Z)V

    new-instance v6, Lorg/ichthys/abyss/ModuleUi$SettingsForm$$ExternalSyntheticLambda0;

    invoke-direct {v6, v0, v7}, Lorg/ichthys/abyss/ModuleUi$SettingsForm$$ExternalSyntheticLambda0;-><init>(Lorg/ichthys/abyss/ModuleUi$SettingsForm;Lorg/ichthys/abyss/ModuleUi$SettingsForm$Field;)V

    invoke-virtual {v4, v6}, Landroid/widget/Switch;->setOnCheckedChangeListener(Landroid/widget/CompoundButton$OnCheckedChangeListener;)V

    iget-object v6, v0, Lorg/ichthys/abyss/ModuleUi$SettingsForm;->mC:Landroid/content/Context;

    const/4 v8, 0x4

    invoke-static {v6, v8}, Lorg/ichthys/abyss/ModuleUi;->lp(Landroid/content/Context;I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v6

    invoke-virtual {v1, v4, v6}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    iput-object v4, v7, Lorg/ichthys/abyss/ModuleUi$SettingsForm$Field;->toggle:Landroid/widget/CompoundButton;

    goto :goto_2ab

    :pswitch_24a
    new-instance v4, Ljava/util/ArrayList;

    invoke-direct {v4}, Ljava/util/ArrayList;-><init>()V

    iput-object v4, v7, Lorg/ichthys/abyss/ModuleUi$SettingsForm$Field;->checks:Ljava/util/List;

    instance-of v4, v8, Ljava/util/List;

    if-eqz v4, :cond_258

    check-cast v8, Ljava/util/List;

    goto :goto_25d

    :cond_258
    new-instance v8, Ljava/util/ArrayList;

    invoke-direct {v8}, Ljava/util/ArrayList;-><init>()V

    :goto_25d
    iget-object v4, v6, Lorg/ichthys/abyss/ModuleSpec$Setting;->choices:Ljava/util/List;

    invoke-interface {v4}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :goto_263
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_2ab

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, [Ljava/lang/String;

    new-instance v9, Landroid/widget/CheckBox;

    iget-object v10, v0, Lorg/ichthys/abyss/ModuleUi$SettingsForm;->mC:Landroid/content/Context;

    invoke-direct {v9, v10}, Landroid/widget/CheckBox;-><init>(Landroid/content/Context;)V

    const/16 v17, 0x1

    aget-object v10, v6, v17

    invoke-virtual {v9, v10}, Landroid/widget/CheckBox;->setText(Ljava/lang/CharSequence;)V

    iget-object v10, v0, Lorg/ichthys/abyss/ModuleUi$SettingsForm;->mC:Landroid/content/Context;

    invoke-virtual {v10, v11}, Landroid/content/Context;->getColor(I)I

    move-result v10

    invoke-virtual {v9, v10}, Landroid/widget/CheckBox;->setTextColor(I)V

    const/high16 v10, 0x41800000    # 16.0f

    invoke-virtual {v9, v13, v10}, Landroid/widget/CheckBox;->setTextSize(IF)V

    aget-object v6, v6, p2

    invoke-interface {v8, v6}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v6

    invoke-virtual {v9, v6}, Landroid/widget/CheckBox;->setChecked(Z)V

    new-instance v6, Lorg/ichthys/abyss/ModuleUi$SettingsForm$$ExternalSyntheticLambda0;

    invoke-direct {v6, v0, v7}, Lorg/ichthys/abyss/ModuleUi$SettingsForm$$ExternalSyntheticLambda0;-><init>(Lorg/ichthys/abyss/ModuleUi$SettingsForm;Lorg/ichthys/abyss/ModuleUi$SettingsForm$Field;)V

    invoke-virtual {v9, v6}, Landroid/widget/CheckBox;->setOnCheckedChangeListener(Landroid/widget/CompoundButton$OnCheckedChangeListener;)V

    iget-object v6, v0, Lorg/ichthys/abyss/ModuleUi$SettingsForm;->mC:Landroid/content/Context;

    invoke-static {v6, v13}, Lorg/ichthys/abyss/ModuleUi;->lp(Landroid/content/Context;I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v6

    invoke-virtual {v1, v9, v6}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    iget-object v6, v7, Lorg/ichthys/abyss/ModuleUi$SettingsForm$Field;->checks:Ljava/util/List;

    invoke-interface {v6, v9}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_263

    :cond_2ab
    :goto_2ab
    move/from16 v6, p2

    goto :goto_2f1

    :pswitch_2ae
    move/from16 v17, v12

    new-instance v4, Landroid/widget/EditText;

    iget-object v5, v0, Lorg/ichthys/abyss/ModuleUi$SettingsForm;->mC:Landroid/content/Context;

    invoke-direct {v4, v5}, Landroid/widget/EditText;-><init>(Landroid/content/Context;)V

    const/16 v5, 0x81

    invoke-virtual {v4, v5}, Landroid/widget/EditText;->setInputType(I)V

    const v5, 0x7f04008d

    invoke-virtual {v4, v5}, Landroid/widget/EditText;->setHint(I)V

    move/from16 v6, p2

    invoke-virtual {v4, v6}, Landroid/widget/EditText;->setEnabled(Z)V

    iget-object v5, v0, Lorg/ichthys/abyss/ModuleUi$SettingsForm;->mC:Landroid/content/Context;

    invoke-virtual {v5, v11}, Landroid/content/Context;->getColor(I)I

    move-result v5

    invoke-virtual {v4, v5}, Landroid/widget/EditText;->setTextColor(I)V

    iget-object v5, v0, Lorg/ichthys/abyss/ModuleUi$SettingsForm;->mC:Landroid/content/Context;

    invoke-virtual {v5, v9}, Landroid/content/Context;->getColor(I)I

    move-result v5

    invoke-virtual {v4, v5}, Landroid/widget/EditText;->setHintTextColor(I)V

    iget-object v5, v0, Lorg/ichthys/abyss/ModuleUi$SettingsForm;->mC:Landroid/content/Context;

    const/4 v8, 0x4

    invoke-static {v5, v8}, Lorg/ichthys/abyss/ModuleUi;->lp(Landroid/content/Context;I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v5

    invoke-virtual {v1, v4, v5}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    iget-object v4, v0, Lorg/ichthys/abyss/ModuleUi$SettingsForm;->mC:Landroid/content/Context;

    const v5, 0x7f04008c

    invoke-virtual {v4, v5}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v4

    invoke-static {v1, v4}, Lorg/ichthys/abyss/ModuleUi;->dim(Landroid/view/ViewGroup;Ljava/lang/CharSequence;)Landroid/widget/TextView;

    move/from16 v5, v17

    :goto_2f1
    invoke-static {v1, v14}, Lorg/ichthys/abyss/ModuleUi;->warn(Landroid/view/ViewGroup;Ljava/lang/CharSequence;)Landroid/widget/TextView;

    move-result-object v4

    iput-object v4, v7, Lorg/ichthys/abyss/ModuleUi$SettingsForm$Field;->error:Landroid/widget/TextView;

    iget-object v4, v7, Lorg/ichthys/abyss/ModuleUi$SettingsForm$Field;->error:Landroid/widget/TextView;

    const/16 v8, 0x8

    invoke-virtual {v4, v8}, Landroid/widget/TextView;->setVisibility(I)V

    iget-object v4, v0, Lorg/ichthys/abyss/ModuleUi$SettingsForm;->mFields:Ljava/util/List;

    invoke-interface {v4, v7}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto/16 :goto_31

    :cond_305
    if-eqz v5, :cond_313

    iget-object v0, v0, Lorg/ichthys/abyss/ModuleUi$SettingsForm;->mC:Landroid/content/Context;

    const v2, 0x7f04008b

    invoke-virtual {v0, v2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Lorg/ichthys/abyss/ModuleUi;->dim(Landroid/view/ViewGroup;Ljava/lang/CharSequence;)Landroid/widget/TextView;

    :cond_313
    return-void

    :sswitch_data_314
    .sparse-switch
        -0x3604b150 -> :sswitch_e5
        0x1bc62 -> :sswitch_dc
        0x2e3aea -> :sswitch_d3
        0x2f9501 -> :sswitch_c8
    .end sparse-switch

    :pswitch_data_326
    .packed-switch 0x0
        :pswitch_2ae
        :pswitch_24a
        :pswitch_216
        :pswitch_1aa
    .end packed-switch
.end method

.method private changed()V
    .registers 1

    iget-object p0, p0, Lorg/ichthys/abyss/ModuleUi$SettingsForm;->mOnChange:Ljava/lang/Runnable;

    if-eqz p0, :cond_7

    invoke-interface {p0}, Ljava/lang/Runnable;->run()V

    :cond_7
    return-void
.end method

.method private synthetic lambda$new$0(Lorg/ichthys/abyss/ModuleUi$SettingsForm$Field;Landroid/widget/CompoundButton;Z)V
    .registers 4

    const/4 p2, 0x0

    iput-boolean p2, p1, Lorg/ichthys/abyss/ModuleUi$SettingsForm$Field;->unset:Z

    invoke-direct {p0}, Lorg/ichthys/abyss/ModuleUi$SettingsForm;->changed()V

    return-void
.end method

.method private synthetic lambda$new$1(Landroid/widget/RadioGroup;I)V
    .registers 3

    invoke-direct {p0}, Lorg/ichthys/abyss/ModuleUi$SettingsForm;->changed()V

    return-void
.end method


# virtual methods
.method draft()Ljava/util/Map;
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation

    invoke-virtual {p0}, Lorg/ichthys/abyss/ModuleUi$SettingsForm;->values()Ljava/util/Map;

    move-result-object v0

    iget-object p0, p0, Lorg/ichthys/abyss/ModuleUi$SettingsForm;->mFields:Ljava/util/List;

    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_a
    :goto_a
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_34

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/ichthys/abyss/ModuleUi$SettingsForm$Field;

    iget-object v2, v1, Lorg/ichthys/abyss/ModuleUi$SettingsForm$Field;->edit:Landroid/widget/EditText;

    if-eqz v2, :cond_a

    iget-object v2, v1, Lorg/ichthys/abyss/ModuleUi$SettingsForm$Field;->s:Lorg/ichthys/abyss/ModuleSpec$Setting;

    invoke-virtual {v2}, Lorg/ichthys/abyss/ModuleSpec$Setting;->isSecret()Z

    move-result v2

    if-nez v2, :cond_a

    iget-object v2, v1, Lorg/ichthys/abyss/ModuleUi$SettingsForm$Field;->s:Lorg/ichthys/abyss/ModuleSpec$Setting;

    iget-object v2, v2, Lorg/ichthys/abyss/ModuleSpec$Setting;->key:Ljava/lang/String;

    iget-object v1, v1, Lorg/ichthys/abyss/ModuleUi$SettingsForm$Field;->edit:Landroid/widget/EditText;

    invoke-virtual {v1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v1

    invoke-interface {v1}, Landroid/text/Editable;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_a

    :cond_34
    return-object v0
.end method

.method setOnChange(Ljava/lang/Runnable;)V
    .registers 2

    iput-object p1, p0, Lorg/ichthys/abyss/ModuleUi$SettingsForm;->mOnChange:Ljava/lang/Runnable;

    return-void
.end method

.method validate()Z
    .registers 8

    invoke-virtual {p0}, Lorg/ichthys/abyss/ModuleUi$SettingsForm;->values()Ljava/util/Map;

    move-result-object v0

    iget-object p0, p0, Lorg/ichthys/abyss/ModuleUi$SettingsForm;->mFields:Ljava/util/List;

    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    const/4 v1, 0x1

    move v2, v1

    :goto_c
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_64

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lorg/ichthys/abyss/ModuleUi$SettingsForm$Field;

    iget-object v4, v3, Lorg/ichthys/abyss/ModuleUi$SettingsForm$Field;->s:Lorg/ichthys/abyss/ModuleSpec$Setting;

    invoke-virtual {v4}, Lorg/ichthys/abyss/ModuleSpec$Setting;->isSecret()Z

    move-result v4

    if-eqz v4, :cond_21

    goto :goto_c

    :cond_21
    iget-object v4, v3, Lorg/ichthys/abyss/ModuleUi$SettingsForm$Field;->s:Lorg/ichthys/abyss/ModuleSpec$Setting;

    iget-object v4, v4, Lorg/ichthys/abyss/ModuleSpec$Setting;->key:Ljava/lang/String;

    invoke-interface {v0, v4}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_34

    iget-object v4, v3, Lorg/ichthys/abyss/ModuleUi$SettingsForm$Field;->s:Lorg/ichthys/abyss/ModuleSpec$Setting;

    iget-object v4, v4, Lorg/ichthys/abyss/ModuleSpec$Setting;->key:Ljava/lang/String;

    invoke-interface {v0, v4}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    goto :goto_38

    :cond_34
    iget-object v4, v3, Lorg/ichthys/abyss/ModuleUi$SettingsForm$Field;->s:Lorg/ichthys/abyss/ModuleSpec$Setting;

    iget-object v4, v4, Lorg/ichthys/abyss/ModuleSpec$Setting;->def:Ljava/lang/Object;

    :goto_38
    iget-object v5, v3, Lorg/ichthys/abyss/ModuleUi$SettingsForm$Field;->s:Lorg/ichthys/abyss/ModuleSpec$Setting;

    iget-object v6, v3, Lorg/ichthys/abyss/ModuleUi$SettingsForm$Field;->error:Landroid/widget/TextView;

    invoke-virtual {v6}, Landroid/widget/TextView;->getContext()Landroid/content/Context;

    move-result-object v6

    invoke-static {v6}, Lorg/ichthys/abyss/ModuleUi;->words(Landroid/content/Context;)Lorg/ichthys/abyss/ModuleSpec$Words;

    move-result-object v6

    invoke-virtual {v5, v4, v6}, Lorg/ichthys/abyss/ModuleSpec$Setting;->check(Ljava/lang/Object;Lorg/ichthys/abyss/ModuleSpec$Words;)Ljava/lang/String;

    move-result-object v4

    iget-object v5, v3, Lorg/ichthys/abyss/ModuleUi$SettingsForm$Field;->error:Landroid/widget/TextView;

    if-nez v4, :cond_4f

    const-string v6, ""

    goto :goto_50

    :cond_4f
    move-object v6, v4

    :goto_50
    invoke-virtual {v5, v6}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget-object v3, v3, Lorg/ichthys/abyss/ModuleUi$SettingsForm$Field;->error:Landroid/widget/TextView;

    const/4 v5, 0x0

    if-nez v4, :cond_5b

    const/16 v6, 0x8

    goto :goto_5c

    :cond_5b
    move v6, v5

    :goto_5c
    invoke-virtual {v3, v6}, Landroid/widget/TextView;->setVisibility(I)V

    if-nez v4, :cond_62

    move v5, v1

    :cond_62
    and-int/2addr v2, v5

    goto :goto_c

    :cond_64
    return v2
.end method

.method values()Ljava/util/Map;
    .registers 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation

    new-instance v0, Ljava/util/LinkedHashMap;

    invoke-direct {v0}, Ljava/util/LinkedHashMap;-><init>()V

    iget-object p0, p0, Lorg/ichthys/abyss/ModuleUi$SettingsForm;->mFields:Ljava/util/List;

    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_b
    :goto_b
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_b3

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/ichthys/abyss/ModuleUi$SettingsForm$Field;

    iget-boolean v2, v1, Lorg/ichthys/abyss/ModuleUi$SettingsForm$Field;->unset:Z

    if-eqz v2, :cond_1c

    goto :goto_b

    :cond_1c
    iget-object v2, v1, Lorg/ichthys/abyss/ModuleUi$SettingsForm$Field;->toggle:Landroid/widget/CompoundButton;

    if-eqz v2, :cond_2c

    iget-object v2, v1, Lorg/ichthys/abyss/ModuleUi$SettingsForm$Field;->toggle:Landroid/widget/CompoundButton;

    invoke-virtual {v2}, Landroid/widget/CompoundButton;->isChecked()Z

    move-result v2

    invoke-static {v2}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v2

    goto/16 :goto_a8

    :cond_2c
    iget-object v2, v1, Lorg/ichthys/abyss/ModuleUi$SettingsForm$Field;->checks:Ljava/util/List;

    if-eqz v2, :cond_5f

    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    const/4 v3, 0x0

    move v4, v3

    :goto_37
    iget-object v5, v1, Lorg/ichthys/abyss/ModuleUi$SettingsForm$Field;->checks:Ljava/util/List;

    invoke-interface {v5}, Ljava/util/List;->size()I

    move-result v5

    if-ge v4, v5, :cond_a8

    iget-object v5, v1, Lorg/ichthys/abyss/ModuleUi$SettingsForm$Field;->checks:Ljava/util/List;

    invoke-interface {v5, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Landroid/widget/CheckBox;

    invoke-virtual {v5}, Landroid/widget/CheckBox;->isChecked()Z

    move-result v5

    if-eqz v5, :cond_5c

    iget-object v5, v1, Lorg/ichthys/abyss/ModuleUi$SettingsForm$Field;->s:Lorg/ichthys/abyss/ModuleSpec$Setting;

    iget-object v5, v5, Lorg/ichthys/abyss/ModuleSpec$Setting;->choices:Ljava/util/List;

    invoke-interface {v5, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, [Ljava/lang/String;

    aget-object v5, v5, v3

    invoke-interface {v2, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_5c
    add-int/lit8 v4, v4, 0x1

    goto :goto_37

    :cond_5f
    iget-object v2, v1, Lorg/ichthys/abyss/ModuleUi$SettingsForm$Field;->group:Landroid/widget/RadioGroup;

    const/4 v3, 0x0

    if-eqz v2, :cond_7f

    iget-object v2, v1, Lorg/ichthys/abyss/ModuleUi$SettingsForm$Field;->group:Landroid/widget/RadioGroup;

    iget-object v4, v1, Lorg/ichthys/abyss/ModuleUi$SettingsForm$Field;->group:Landroid/widget/RadioGroup;

    iget-object v5, v1, Lorg/ichthys/abyss/ModuleUi$SettingsForm$Field;->group:Landroid/widget/RadioGroup;

    invoke-virtual {v5}, Landroid/widget/RadioGroup;->getCheckedRadioButtonId()I

    move-result v5

    invoke-virtual {v4, v5}, Landroid/widget/RadioGroup;->findViewById(I)Landroid/view/View;

    move-result-object v4

    invoke-virtual {v2, v4}, Landroid/widget/RadioGroup;->indexOfChild(Landroid/view/View;)I

    move-result v2

    if-ltz v2, :cond_a7

    iget-object v3, v1, Lorg/ichthys/abyss/ModuleUi$SettingsForm$Field;->groupValues:Ljava/util/List;

    invoke-interface {v3, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    goto :goto_a8

    :cond_7f
    iget-object v2, v1, Lorg/ichthys/abyss/ModuleUi$SettingsForm$Field;->edit:Landroid/widget/EditText;

    if-eqz v2, :cond_a7

    iget-object v2, v1, Lorg/ichthys/abyss/ModuleUi$SettingsForm$Field;->edit:Landroid/widget/EditText;

    invoke-virtual {v2}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v2

    invoke-interface {v2}, Landroid/text/Editable;->toString()Ljava/lang/String;

    move-result-object v2

    iget-object v3, v1, Lorg/ichthys/abyss/ModuleUi$SettingsForm$Field;->s:Lorg/ichthys/abyss/ModuleSpec$Setting;

    iget-object v3, v3, Lorg/ichthys/abyss/ModuleSpec$Setting;->type:Ljava/lang/String;

    const-string v4, "text"

    invoke-virtual {v4, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_a0

    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result v3

    if-nez v3, :cond_a0

    goto :goto_a8

    :cond_a0
    iget-object v3, v1, Lorg/ichthys/abyss/ModuleUi$SettingsForm$Field;->s:Lorg/ichthys/abyss/ModuleSpec$Setting;

    invoke-virtual {v3, v2}, Lorg/ichthys/abyss/ModuleSpec$Setting;->parse(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v2

    goto :goto_a8

    :cond_a7
    move-object v2, v3

    :cond_a8
    :goto_a8
    if-eqz v2, :cond_b

    iget-object v1, v1, Lorg/ichthys/abyss/ModuleUi$SettingsForm$Field;->s:Lorg/ichthys/abyss/ModuleSpec$Setting;

    iget-object v1, v1, Lorg/ichthys/abyss/ModuleSpec$Setting;->key:Ljava/lang/String;

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto/16 :goto_b

    :cond_b3
    return-object v0
.end method
