.class final Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeaderWeather$State;
.super Ljava/lang/Object;
.source "ShoalHeaderWeather.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeaderWeather;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "State"
.end annotation


# instance fields
.field final description:Ljava/lang/String;

.field final detail:Ljava/lang/String;

.field final icon:Landroid/graphics/drawable/Drawable;

.field final temperature:Ljava/lang/String;


# direct methods
.method constructor <init>(Ljava/lang/String;Landroid/graphics/drawable/Drawable;Ljava/lang/String;Ljava/lang/String;)V
    .registers 5

    .line 82
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 83
    iput-object p1, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeaderWeather$State;->temperature:Ljava/lang/String;

    .line 84
    iput-object p2, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeaderWeather$State;->icon:Landroid/graphics/drawable/Drawable;

    .line 85
    iput-object p3, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeaderWeather$State;->detail:Ljava/lang/String;

    .line 86
    iput-object p4, p0, Lcom/android/systemui/samsung/quicksetting/shoal/ShoalHeaderWeather$State;->description:Ljava/lang/String;

    .line 87
    return-void
.end method
