.class final Lorg/ichthys/abyss/ModulePackage$Refused;
.super Ljava/lang/Exception;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/ichthys/abyss/ModulePackage;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "Refused"
.end annotation


# static fields
.field static final CHANGED:Ljava/lang/String; = "\"%1$s\" was changed after it was signed."

.field static final COUNT:Ljava/lang/String; = "Too many files (at most %1$s)."

.field static final DUPLICATE:Ljava/lang/String; = "The file has \"%1$s\" twice."

.field static final FILE:Ljava/lang/String; = "\"%1$s\" is too big (at most 1 MiB)."

.field static final HEADER:Ljava/lang/String; = "SIGNATURE is not an Abyss app signature (#abyss-tree v1)."

.field static final LIMITS:Ljava/lang/String; = "Too big (at most %1$s files, 4 MiB)."

.field static final LINE:Ljava/lang/String; = "SIGNATURE line %1$s is malformed."

.field static final MISSING:Ljava/lang/String; = "\"%1$s\" is signed but missing from the file."

.field static final ORDER:Ljava/lang/String; = "SIGNATURE lists files out of order."

.field static final PATH:Ljava/lang/String; = "A file name in it is not allowed: \"%1$s\"."

.field static final SIGNATURE:Ljava/lang/String; = "Signature not valid: %1$s."

.field static final SIZE:Ljava/lang/String; = "Too big (at most 4 MiB)."

.field static final UNLISTED:Ljava/lang/String; = "\"%1$s\" is in the file but not signed."

.field static final UNSIGNED:Ljava/lang/String; = "Not signed: the file has no SIGNATURE."

.field private static final serialVersionUID:J = 0x1L


# instance fields
.field final args:[Ljava/lang/Object;

.field final template:Ljava/lang/String;


# direct methods
.method varargs constructor <init>(Ljava/lang/String;[Ljava/lang/Object;)V
    .registers 4

    sget-object v0, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-static {v0, p1, p2}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    iput-object p1, p0, Lorg/ichthys/abyss/ModulePackage$Refused;->template:Ljava/lang/String;

    iput-object p2, p0, Lorg/ichthys/abyss/ModulePackage$Refused;->args:[Ljava/lang/Object;

    return-void
.end method
