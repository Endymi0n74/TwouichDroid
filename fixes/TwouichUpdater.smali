.class public final Lio/github/jordanwoodson/extension/shared/twitch/TwouichUpdater;
.super Ljava/lang/Object;
.source "TwouichUpdater.java"

# interfaces
.implements Landroid/app/Application$ActivityLifecycleCallbacks;
.implements Ljava/lang/Runnable;
.implements Landroid/content/DialogInterface$OnClickListener;


# static fields
.field private static final API_URL:Ljava/lang/String; = "https://api.github.com/repos/Endymi0n74/TwouichDroid/releases/latest"

.field private static final DELAY_MS:I = 0x5dc

.field private static final INSTANCE:Lio/github/jordanwoodson/extension/shared/twitch/TwouichUpdater;

.field private static final RELEASE_URL:Ljava/lang/String; = "https://github.com/Endymi0n74/TwouichDroid/releases/tag/"

.field private static final STAGE_IDLE:I = 0x0

.field private static final STAGE_NETWORK:I = 0x1

.field private static final STAGE_SHOW:I = 0x2

.field private static final TAG:Ljava/lang/String; = "TwouichUpdater"

.field private static final VERSION:Ljava/lang/String; = "__TWOUICH_VERSION__"

.field private static dialogShown:Z

.field private static volatile latestTag:Ljava/lang/String;

.field private static volatile latestUrl:Ljava/lang/String;

.field private static mainHandler:Landroid/os/Handler;

.field private static netStarted:Z

.field private static pendingActivity:Landroid/app/Activity;

.field private static pendingDialog:Z

.field private static registered:Z

.field private static volatile stage:I


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .line 48
    new-instance v0, Lio/github/jordanwoodson/extension/shared/twitch/TwouichUpdater;

    invoke-direct {v0}, Lio/github/jordanwoodson/extension/shared/twitch/TwouichUpdater;-><init>()V

    sput-object v0, Lio/github/jordanwoodson/extension/shared/twitch/TwouichUpdater;->INSTANCE:Lio/github/jordanwoodson/extension/shared/twitch/TwouichUpdater;

    const/4 v0, 0x0

    .line 53
    sput v0, Lio/github/jordanwoodson/extension/shared/twitch/TwouichUpdater;->stage:I

    return-void
.end method

.method private constructor <init>()V
    .registers 1

    .line 59
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static checkNetwork()V
    .registers 8

    const-string v0, "TwouichUpdater"

    const-string v1, " (installee : __TWOUICH_VERSION__)"

    const-string v2, "mise a jour disponible : "

    const-string v3, "a jour : __TWOUICH_VERSION__ (derniere : "

    const/4 v4, 0x0

    .line 118
    :try_start_9
    invoke-static {}, Lio/github/jordanwoodson/extension/shared/twitch/TwouichUpdater;->fetchLatest()[Ljava/lang/String;

    move-result-object v5

    if-nez v5, :cond_12

    .line 120
    sput v4, Lio/github/jordanwoodson/extension/shared/twitch/TwouichUpdater;->stage:I

    return-void

    .line 123
    :cond_12
    aget-object v6, v5, v4

    const-string v7, "__TWOUICH_VERSION__"

    invoke-static {v6, v7}, Lio/github/jordanwoodson/extension/shared/twitch/TwouichUpdater;->isNewer(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v6

    if-nez v6, :cond_35

    .line 124
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    aget-object v2, v5, v4

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, ")"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 125
    sput v4, Lio/github/jordanwoodson/extension/shared/twitch/TwouichUpdater;->stage:I

    return-void

    .line 128
    :cond_35
    aget-object v3, v5, v4

    sput-object v3, Lio/github/jordanwoodson/extension/shared/twitch/TwouichUpdater;->latestTag:Ljava/lang/String;

    const/4 v3, 0x1

    .line 129
    aget-object v5, v5, v3

    sput-object v5, Lio/github/jordanwoodson/extension/shared/twitch/TwouichUpdater;->latestUrl:Ljava/lang/String;

    .line 130
    sput-boolean v3, Lio/github/jordanwoodson/extension/shared/twitch/TwouichUpdater;->pendingDialog:Z

    .line 131
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    sget-object v2, Lio/github/jordanwoodson/extension/shared/twitch/TwouichUpdater;->latestTag:Ljava/lang/String;

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 134
    sget-object v1, Lio/github/jordanwoodson/extension/shared/twitch/TwouichUpdater;->pendingActivity:Landroid/app/Activity;

    if-eqz v1, :cond_6b

    invoke-virtual {v1}, Landroid/app/Activity;->isFinishing()Z

    move-result v1

    if-nez v1, :cond_6b

    const/4 v1, 0x2

    .line 135
    sput v1, Lio/github/jordanwoodson/extension/shared/twitch/TwouichUpdater;->stage:I

    .line 136
    sget-object v1, Lio/github/jordanwoodson/extension/shared/twitch/TwouichUpdater;->mainHandler:Landroid/os/Handler;

    sget-object v2, Lio/github/jordanwoodson/extension/shared/twitch/TwouichUpdater;->INSTANCE:Lio/github/jordanwoodson/extension/shared/twitch/TwouichUpdater;

    const-wide/16 v5, 0x5dc

    invoke-virtual {v1, v2, v5, v6}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    goto :goto_82

    .line 138
    :cond_6b
    sput v4, Lio/github/jordanwoodson/extension/shared/twitch/TwouichUpdater;->stage:I
    :try_end_6d
    .catchall {:try_start_9 .. :try_end_6d} :catchall_6e

    goto :goto_82

    :catchall_6e
    move-exception v1

    .line 141
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "verification: "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 142
    sput v4, Lio/github/jordanwoodson/extension/shared/twitch/TwouichUpdater;->stage:I

    :goto_82
    return-void
.end method

.method private static fetchLatest()[Ljava/lang/String;
    .registers 10
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    const/4 v0, 0x0

    .line 199
    :try_start_1
    new-instance v1, Ljava/net/URL;

    const-string v2, "https://api.github.com/repos/Endymi0n74/TwouichDroid/releases/latest"

    invoke-direct {v1, v2}, Ljava/net/URL;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1}, Ljava/net/URL;->openConnection()Ljava/net/URLConnection;

    move-result-object v1

    check-cast v1, Ljava/net/HttpURLConnection;
    :try_end_e
    .catchall {:try_start_1 .. :try_end_e} :catchall_c3

    const/16 v2, 0x1388

    .line 200
    :try_start_10
    invoke-virtual {v1, v2}, Ljava/net/HttpURLConnection;->setConnectTimeout(I)V

    .line 201
    invoke-virtual {v1, v2}, Ljava/net/HttpURLConnection;->setReadTimeout(I)V

    const-string v2, "GET"

    .line 202
    invoke-virtual {v1, v2}, Ljava/net/HttpURLConnection;->setRequestMethod(Ljava/lang/String;)V

    const-string v2, "User-Agent"

    const-string v3, "TwouichDroid"

    .line 203
    invoke-virtual {v1, v2, v3}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    const-string v2, "Accept"

    const-string v3, "application/vnd.github+json"

    .line 204
    invoke-virtual {v1, v2, v3}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 205
    invoke-virtual {v1}, Ljava/net/HttpURLConnection;->getResponseCode()I

    move-result v2
    :try_end_2d
    .catchall {:try_start_10 .. :try_end_2d} :catchall_c1

    const/16 v3, 0xc8

    if-eq v2, v3, :cond_37

    if-eqz v1, :cond_36

    .line 236
    invoke-virtual {v1}, Ljava/net/HttpURLConnection;->disconnect()V

    :cond_36
    return-object v0

    .line 208
    :cond_37
    :try_start_37
    invoke-virtual {v1}, Ljava/net/HttpURLConnection;->getInputStream()Ljava/io/InputStream;

    move-result-object v2
    :try_end_3b
    .catchall {:try_start_37 .. :try_end_3b} :catchall_c1

    .line 210
    :try_start_3b
    new-instance v3, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v3}, Ljava/io/ByteArrayOutputStream;-><init>()V

    const/16 v4, 0x1000

    new-array v4, v4, [B

    const/4 v5, 0x0

    move v6, v5

    .line 214
    :goto_46
    invoke-virtual {v2, v4}, Ljava/io/InputStream;->read([B)I

    move-result v7
    :try_end_4a
    .catchall {:try_start_3b .. :try_end_4a} :catchall_bc

    const/4 v8, -0x1

    if-eq v7, v8, :cond_5f

    add-int/2addr v6, v7

    const/high16 v8, 0x40000

    if-le v6, v8, :cond_5b

    .line 232
    :try_start_52
    invoke-virtual {v2}, Ljava/io/InputStream;->close()V
    :try_end_55
    .catchall {:try_start_52 .. :try_end_55} :catchall_c1

    if-eqz v1, :cond_5a

    .line 236
    invoke-virtual {v1}, Ljava/net/HttpURLConnection;->disconnect()V

    :cond_5a
    return-object v0

    .line 219
    :cond_5b
    :try_start_5b
    invoke-virtual {v3, v4, v5, v7}, Ljava/io/ByteArrayOutputStream;->write([BII)V

    goto :goto_46

    .line 221
    :cond_5f
    new-instance v4, Ljava/lang/String;

    invoke-virtual {v3}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object v3

    const-string v5, "UTF-8"

    invoke-direct {v4, v3, v5}, Ljava/lang/String;-><init>([BLjava/lang/String;)V

    const-string v3, "tag_name"

    .line 222
    invoke-static {v4, v3}, Lio/github/jordanwoodson/extension/shared/twitch/TwouichUpdater;->stringField(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    const-string v5, "html_url"

    .line 223
    invoke-static {v4, v5}, Lio/github/jordanwoodson/extension/shared/twitch/TwouichUpdater;->stringField(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    if-eqz v3, :cond_b3

    .line 224
    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v5

    if-eqz v5, :cond_b3

    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v5

    const/16 v6, 0x20

    if-gt v5, v6, :cond_b3

    invoke-static {v3}, Lio/github/jordanwoodson/extension/shared/twitch/TwouichUpdater;->validTag(Ljava/lang/String;)Z

    move-result v5
    :try_end_8a
    .catchall {:try_start_5b .. :try_end_8a} :catchall_bc

    if-nez v5, :cond_8d

    goto :goto_b3

    :cond_8d
    const-string v0, "https://github.com/Endymi0n74/TwouichDroid/releases/tag/"

    if-eqz v4, :cond_97

    .line 227
    :try_start_91
    invoke-virtual {v4, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v5

    if-nez v5, :cond_a6

    .line 228
    :cond_97
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    .line 230
    :cond_a6
    filled-new-array {v3, v4}, [Ljava/lang/String;

    move-result-object v0
    :try_end_aa
    .catchall {:try_start_91 .. :try_end_aa} :catchall_bc

    .line 232
    :try_start_aa
    invoke-virtual {v2}, Ljava/io/InputStream;->close()V
    :try_end_ad
    .catchall {:try_start_aa .. :try_end_ad} :catchall_c1

    if-eqz v1, :cond_b2

    .line 236
    invoke-virtual {v1}, Ljava/net/HttpURLConnection;->disconnect()V

    :cond_b2
    return-object v0

    .line 232
    :cond_b3
    :goto_b3
    :try_start_b3
    invoke-virtual {v2}, Ljava/io/InputStream;->close()V
    :try_end_b6
    .catchall {:try_start_b3 .. :try_end_b6} :catchall_c1

    if-eqz v1, :cond_bb

    .line 236
    invoke-virtual {v1}, Ljava/net/HttpURLConnection;->disconnect()V

    :cond_bb
    return-object v0

    :catchall_bc
    move-exception v0

    .line 232
    :try_start_bd
    invoke-virtual {v2}, Ljava/io/InputStream;->close()V

    .line 233
    throw v0
    :try_end_c1
    .catchall {:try_start_bd .. :try_end_c1} :catchall_c1

    :catchall_c1
    move-exception v0

    goto :goto_c7

    :catchall_c3
    move-exception v1

    move-object v9, v1

    move-object v1, v0

    move-object v0, v9

    :goto_c7
    if-eqz v1, :cond_cc

    .line 236
    invoke-virtual {v1}, Ljava/net/HttpURLConnection;->disconnect()V

    .line 238
    :cond_cc
    throw v0
.end method

.method public static init(Landroid/app/Application;)V
    .registers 3

    .line 65
    :try_start_0
    sget-boolean v0, Lio/github/jordanwoodson/extension/shared/twitch/TwouichUpdater;->registered:Z

    if-nez v0, :cond_1b

    if-nez p0, :cond_7

    goto :goto_1b

    :cond_7
    const/4 v0, 0x1

    .line 68
    sput-boolean v0, Lio/github/jordanwoodson/extension/shared/twitch/TwouichUpdater;->registered:Z

    .line 69
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    sput-object v0, Lio/github/jordanwoodson/extension/shared/twitch/TwouichUpdater;->mainHandler:Landroid/os/Handler;

    .line 70
    sget-object v0, Lio/github/jordanwoodson/extension/shared/twitch/TwouichUpdater;->INSTANCE:Lio/github/jordanwoodson/extension/shared/twitch/TwouichUpdater;

    invoke-virtual {p0, v0}, Landroid/app/Application;->registerActivityLifecycleCallbacks(Landroid/app/Application$ActivityLifecycleCallbacks;)V
    :try_end_1a
    .catchall {:try_start_0 .. :try_end_1a} :catchall_1c

    goto :goto_30

    :cond_1b
    :goto_1b
    return-void

    :catchall_1c
    move-exception p0

    .line 72
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "init: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string v0, "TwouichUpdater"

    invoke-static {v0, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    :goto_30
    return-void
.end method

.method static isNewer(Ljava/lang/String;Ljava/lang/String;)Z
    .registers 7

    .line 255
    invoke-static {p0}, Lio/github/jordanwoodson/extension/shared/twitch/TwouichUpdater;->parseVersion(Ljava/lang/String;)[I

    move-result-object p0

    .line 256
    invoke-static {p1}, Lio/github/jordanwoodson/extension/shared/twitch/TwouichUpdater;->parseVersion(Ljava/lang/String;)[I

    move-result-object p1

    const/4 v0, 0x0

    if-eqz p0, :cond_2e

    if-nez p1, :cond_e

    goto :goto_2e

    .line 260
    :cond_e
    array-length v1, p0

    array-length v2, p1

    invoke-static {v1, v2}, Ljava/lang/Math;->max(II)I

    move-result v1

    move v2, v0

    :goto_15
    if-ge v2, v1, :cond_2e

    .line 262
    array-length v3, p0

    if-ge v2, v3, :cond_1d

    aget v3, p0, v2

    goto :goto_1e

    :cond_1d
    move v3, v0

    .line 263
    :goto_1e
    array-length v4, p1

    if-ge v2, v4, :cond_24

    aget v4, p1, v2

    goto :goto_25

    :cond_24
    move v4, v0

    :goto_25
    if-eq v3, v4, :cond_2b

    if-le v3, v4, :cond_2a

    const/4 v0, 0x1

    :cond_2a
    return v0

    :cond_2b
    add-int/lit8 v2, v2, 0x1

    goto :goto_15

    :cond_2e
    :goto_2e
    return v0
.end method

.method private static onResumed(Landroid/app/Activity;)V
    .registers 4

    const-string v0, "TwouichUpdater"

    if-eqz p0, :cond_6

    .line 79
    :try_start_4
    sput-object p0, Lio/github/jordanwoodson/extension/shared/twitch/TwouichUpdater;->pendingActivity:Landroid/app/Activity;

    .line 81
    :cond_6
    sget-boolean v1, Lio/github/jordanwoodson/extension/shared/twitch/TwouichUpdater;->pendingDialog:Z

    if-eqz v1, :cond_11

    sget-boolean v1, Lio/github/jordanwoodson/extension/shared/twitch/TwouichUpdater;->dialogShown:Z

    if-nez v1, :cond_11

    .line 82
    invoke-static {p0}, Lio/github/jordanwoodson/extension/shared/twitch/TwouichUpdater;->scheduleDialog(Landroid/app/Activity;)V

    .line 84
    :cond_11
    sget-boolean p0, Lio/github/jordanwoodson/extension/shared/twitch/TwouichUpdater;->netStarted:Z

    if-nez p0, :cond_3a

    const/4 p0, 0x1

    .line 85
    sput-boolean p0, Lio/github/jordanwoodson/extension/shared/twitch/TwouichUpdater;->netStarted:Z

    .line 86
    sput p0, Lio/github/jordanwoodson/extension/shared/twitch/TwouichUpdater;->stage:I

    .line 87
    new-instance v1, Ljava/lang/Thread;

    sget-object v2, Lio/github/jordanwoodson/extension/shared/twitch/TwouichUpdater;->INSTANCE:Lio/github/jordanwoodson/extension/shared/twitch/TwouichUpdater;

    invoke-direct {v1, v2, v0}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    .line 88
    invoke-virtual {v1, p0}, Ljava/lang/Thread;->setDaemon(Z)V

    .line 89
    invoke-virtual {v1}, Ljava/lang/Thread;->start()V
    :try_end_27
    .catchall {:try_start_4 .. :try_end_27} :catchall_28

    goto :goto_3a

    :catchall_28
    move-exception p0

    .line 92
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "resume: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v0, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    :cond_3a
    :goto_3a
    return-void
.end method

.method private static parseVersion(Ljava/lang/String;)[I
    .registers 9

    const/4 v0, 0x0

    if-nez p0, :cond_4

    return-object v0

    .line 275
    :cond_4
    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    const-string v1, "v"

    .line 276
    invoke-virtual {p0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_18

    const-string v1, "V"

    invoke-virtual {p0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_1d

    :cond_18
    const/4 v1, 0x1

    .line 277
    invoke-virtual {p0, v1}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p0

    :cond_1d
    const/16 v1, 0x2d

    .line 279
    invoke-virtual {p0, v1}, Ljava/lang/String;->indexOf(I)I

    move-result v1

    const/4 v2, 0x0

    if-ltz v1, :cond_2a

    .line 281
    invoke-virtual {p0, v2, v1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p0

    .line 283
    :cond_2a
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v1

    if-nez v1, :cond_31

    return-object v0

    :cond_31
    const-string v1, "\\."

    const/4 v3, -0x1

    .line 286
    invoke-virtual {p0, v1, v3}, Ljava/lang/String;->split(Ljava/lang/String;I)[Ljava/lang/String;

    move-result-object p0

    .line 287
    array-length v1, p0

    const/4 v3, 0x6

    if-le v1, v3, :cond_3d

    return-object v0

    .line 290
    :cond_3d
    array-length v1, p0

    new-array v1, v1, [I

    move v3, v2

    .line 291
    :goto_41
    array-length v4, p0

    if-ge v3, v4, :cond_7b

    .line 292
    aget-object v4, p0, v3

    .line 293
    invoke-virtual {v4}, Ljava/lang/String;->length()I

    move-result v5

    if-eqz v5, :cond_7a

    invoke-virtual {v4}, Ljava/lang/String;->length()I

    move-result v5

    const/16 v6, 0x9

    if-le v5, v6, :cond_55

    goto :goto_7a

    :cond_55
    move v5, v2

    .line 296
    :goto_56
    invoke-virtual {v4}, Ljava/lang/String;->length()I

    move-result v6

    if-ge v5, v6, :cond_71

    .line 297
    invoke-virtual {v4, v5}, Ljava/lang/String;->charAt(I)C

    move-result v6

    const/16 v7, 0x30

    if-lt v6, v7, :cond_70

    invoke-virtual {v4, v5}, Ljava/lang/String;->charAt(I)C

    move-result v6

    const/16 v7, 0x39

    if-le v6, v7, :cond_6d

    goto :goto_70

    :cond_6d
    add-int/lit8 v5, v5, 0x1

    goto :goto_56

    :cond_70
    :goto_70
    return-object v0

    .line 301
    :cond_71
    invoke-static {v4}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v4

    aput v4, v1, v3

    add-int/lit8 v3, v3, 0x1

    goto :goto_41

    :cond_7a
    :goto_7a
    return-object v0

    :cond_7b
    return-object v1
.end method

.method private static scheduleDialog(Landroid/app/Activity;)V
    .registers 4

    if-eqz p0, :cond_1f

    .line 97
    invoke-virtual {p0}, Landroid/app/Activity;->isFinishing()Z

    move-result v0

    if-nez v0, :cond_1f

    sget-boolean v0, Lio/github/jordanwoodson/extension/shared/twitch/TwouichUpdater;->dialogShown:Z

    if-eqz v0, :cond_d

    goto :goto_1f

    .line 100
    :cond_d
    sput-object p0, Lio/github/jordanwoodson/extension/shared/twitch/TwouichUpdater;->pendingActivity:Landroid/app/Activity;

    .line 101
    sget p0, Lio/github/jordanwoodson/extension/shared/twitch/TwouichUpdater;->stage:I

    if-nez p0, :cond_1f

    const/4 p0, 0x2

    .line 102
    sput p0, Lio/github/jordanwoodson/extension/shared/twitch/TwouichUpdater;->stage:I

    .line 103
    sget-object p0, Lio/github/jordanwoodson/extension/shared/twitch/TwouichUpdater;->mainHandler:Landroid/os/Handler;

    sget-object v0, Lio/github/jordanwoodson/extension/shared/twitch/TwouichUpdater;->INSTANCE:Lio/github/jordanwoodson/extension/shared/twitch/TwouichUpdater;

    const-wide/16 v1, 0x5dc

    invoke-virtual {p0, v0, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    :cond_1f
    :goto_1f
    return-void
.end method

.method private static showDialog()V
    .registers 9

    const-string v0, "TwouichUpdater"

    const-string v1, "mise a jour proposee : "

    const-string v2, " est disponible (version install\u00e9e : __TWOUICH_VERSION__).\n\nOuvrir la page de t\u00e9l\u00e9chargement ?"

    const-string v3, "TwouichDroid "

    const/4 v4, 0x0

    .line 148
    :try_start_9
    sget-object v5, Lio/github/jordanwoodson/extension/shared/twitch/TwouichUpdater;->pendingActivity:Landroid/app/Activity;

    .line 149
    sget-boolean v6, Lio/github/jordanwoodson/extension/shared/twitch/TwouichUpdater;->dialogShown:Z

    if-nez v6, :cond_7f

    if-eqz v5, :cond_7f

    invoke-virtual {v5}, Landroid/app/Activity;->isFinishing()Z

    move-result v6

    if-eqz v6, :cond_18

    goto :goto_7f

    .line 153
    :cond_18
    sget-object v6, Lio/github/jordanwoodson/extension/shared/twitch/TwouichUpdater;->latestTag:Ljava/lang/String;

    if-eqz v6, :cond_7c

    .line 154
    invoke-virtual {v6}, Ljava/lang/String;->length()I

    move-result v7

    if-nez v7, :cond_23

    goto :goto_7c

    :cond_23
    const-string v7, "v"

    .line 158
    invoke-virtual {v6, v7}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v7

    const/4 v8, 0x1

    if-nez v7, :cond_34

    const-string v7, "V"

    invoke-virtual {v6, v7}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v7

    if-eqz v7, :cond_38

    :cond_34
    invoke-virtual {v6, v8}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v6

    .line 159
    :cond_38
    sput-boolean v8, Lio/github/jordanwoodson/extension/shared/twitch/TwouichUpdater;->dialogShown:Z

    .line 160
    sput v4, Lio/github/jordanwoodson/extension/shared/twitch/TwouichUpdater;->stage:I

    .line 161
    new-instance v7, Landroid/app/AlertDialog$Builder;

    invoke-direct {v7, v5}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    const-string v5, "Mise \u00e0 jour disponible"

    .line 162
    invoke-virtual {v7, v5}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v5

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v7, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 163
    invoke-virtual {v5, v2}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v2

    const-string v3, "T\u00e9l\u00e9charger"

    sget-object v5, Lio/github/jordanwoodson/extension/shared/twitch/TwouichUpdater;->INSTANCE:Lio/github/jordanwoodson/extension/shared/twitch/TwouichUpdater;

    .line 165
    invoke-virtual {v2, v3, v5}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v2

    const-string v3, "Plus tard"

    const/4 v5, 0x0

    .line 166
    invoke-virtual {v2, v3, v5}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v2

    .line 167
    invoke-virtual {v2}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    .line 168
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_96

    .line 155
    :cond_7c
    :goto_7c
    sput v4, Lio/github/jordanwoodson/extension/shared/twitch/TwouichUpdater;->stage:I

    return-void

    .line 150
    :cond_7f
    :goto_7f
    sput v4, Lio/github/jordanwoodson/extension/shared/twitch/TwouichUpdater;->stage:I
    :try_end_81
    .catchall {:try_start_9 .. :try_end_81} :catchall_82

    return-void

    :catchall_82
    move-exception v1

    .line 170
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "dialogue: "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 171
    sput v4, Lio/github/jordanwoodson/extension/shared/twitch/TwouichUpdater;->stage:I

    :goto_96
    return-void
.end method

.method private static stringField(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .registers 8

    .line 307
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "\""

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "\":\""

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 308
    invoke-virtual {p0, v0}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v2

    const/4 v3, 0x0

    if-gez v2, :cond_32

    .line 310
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, "\": \""

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 311
    invoke-virtual {p0, v0}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v2

    if-gez v2, :cond_32

    return-object v3

    .line 316
    :cond_32
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    .line 317
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    add-int/2addr v2, v0

    :goto_3c
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    if-ge v2, v0, :cond_8a

    .line 318
    invoke-virtual {p0, v2}, Ljava/lang/String;->charAt(I)C

    move-result v0

    const/16 v1, 0x5c

    if-ne v0, v1, :cond_7b

    add-int/lit8 v1, v2, 0x1

    .line 319
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v4

    if-ge v1, v4, :cond_7b

    .line 320
    invoke-virtual {p0, v1}, Ljava/lang/String;->charAt(I)C

    move-result v0

    const/16 v4, 0x75

    if-ne v0, v4, :cond_76

    add-int/lit8 v4, v2, 0x5

    .line 321
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v5

    if-ge v4, v5, :cond_76

    add-int/lit8 v0, v2, 0x2

    add-int/lit8 v2, v2, 0x6

    .line 323
    :try_start_66
    invoke-virtual {p0, v0, v2}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v0

    const/16 v1, 0x10

    invoke-static {v0, v1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;I)I

    move-result v0

    int-to-char v0, v0

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;
    :try_end_74
    .catch Ljava/lang/Exception; {:try_start_66 .. :try_end_74} :catch_74

    :catch_74
    move v2, v4

    goto :goto_87

    .line 328
    :cond_76
    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move v2, v1

    goto :goto_87

    :cond_7b
    const/16 v1, 0x22

    if-ne v0, v1, :cond_84

    .line 334
    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 336
    :cond_84
    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    :goto_87
    add-int/lit8 v2, v2, 0x1

    goto :goto_3c

    :cond_8a
    return-object v3
.end method

.method private static validTag(Ljava/lang/String;)Z
    .registers 6

    const/4 v0, 0x0

    move v1, v0

    .line 242
    :goto_2
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v2

    const/4 v3, 0x1

    if-ge v1, v2, :cond_39

    .line 243
    invoke-virtual {p0, v1}, Ljava/lang/String;->charAt(I)C

    move-result v2

    const/16 v4, 0x30

    if-lt v2, v4, :cond_15

    const/16 v4, 0x39

    if-le v2, v4, :cond_33

    :cond_15
    const/16 v4, 0x61

    if-lt v2, v4, :cond_1d

    const/16 v4, 0x7a

    if-le v2, v4, :cond_33

    :cond_1d
    const/16 v4, 0x41

    if-lt v2, v4, :cond_25

    const/16 v4, 0x5a

    if-le v2, v4, :cond_33

    :cond_25
    const/16 v4, 0x2e

    if-eq v2, v4, :cond_33

    const/16 v4, 0x2d

    if-eq v2, v4, :cond_33

    const/16 v4, 0x5f

    if-ne v2, v4, :cond_32

    goto :goto_33

    :cond_32
    move v3, v0

    :cond_33
    :goto_33
    if-nez v3, :cond_36

    return v0

    :cond_36
    add-int/lit8 v1, v1, 0x1

    goto :goto_2

    :cond_39
    return v3
.end method


# virtual methods
.method public onActivityCreated(Landroid/app/Activity;Landroid/os/Bundle;)V
    .registers 3

    return-void
.end method

.method public onActivityDestroyed(Landroid/app/Activity;)V
    .registers 2

    return-void
.end method

.method public onActivityPaused(Landroid/app/Activity;)V
    .registers 2

    return-void
.end method

.method public onActivityResumed(Landroid/app/Activity;)V
    .registers 2

    .line 351
    invoke-static {p1}, Lio/github/jordanwoodson/extension/shared/twitch/TwouichUpdater;->onResumed(Landroid/app/Activity;)V

    return-void
.end method

.method public onActivitySaveInstanceState(Landroid/app/Activity;Landroid/os/Bundle;)V
    .registers 3

    return-void
.end method

.method public onActivityStarted(Landroid/app/Activity;)V
    .registers 2

    return-void
.end method

.method public onActivityStopped(Landroid/app/Activity;)V
    .registers 2

    return-void
.end method

.method public onClick(Landroid/content/DialogInterface;I)V
    .registers 8

    const-string p1, "TwouichUpdater"

    const-string p2, "page de telechargement ouverte : "

    .line 178
    :try_start_4
    sget-object v0, Lio/github/jordanwoodson/extension/shared/twitch/TwouichUpdater;->latestUrl:Ljava/lang/String;

    if-eqz v0, :cond_37

    .line 179
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v1

    if-nez v1, :cond_f

    goto :goto_37

    .line 182
    :cond_f
    sget-object v1, Lio/github/jordanwoodson/extension/shared/twitch/TwouichUpdater;->pendingActivity:Landroid/app/Activity;

    if-nez v1, :cond_14

    return-void

    .line 186
    :cond_14
    new-instance v2, Landroid/content/Intent;

    const-string v3, "android.intent.action.VIEW"

    invoke-static {v0}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v4

    invoke-direct {v2, v3, v4}, Landroid/content/Intent;-><init>(Ljava/lang/String;Landroid/net/Uri;)V

    const/high16 v3, 0x10000000

    .line 187
    invoke-virtual {v2, v3}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    .line 188
    invoke-virtual {v1, v2}, Landroid/app/Activity;->startActivity(Landroid/content/Intent;)V

    .line 189
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, p2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {p1, p2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_36
    .catchall {:try_start_4 .. :try_end_36} :catchall_38

    goto :goto_4a

    :cond_37
    :goto_37
    return-void

    :catchall_38
    move-exception p2

    .line 191
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "ouverture: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {p1, p2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    :goto_4a
    return-void
.end method

.method public run()V
    .registers 3

    .line 109
    sget v0, Lio/github/jordanwoodson/extension/shared/twitch/TwouichUpdater;->stage:I

    const/4 v1, 0x1

    if-ne v0, v1, :cond_9

    .line 110
    invoke-static {}, Lio/github/jordanwoodson/extension/shared/twitch/TwouichUpdater;->checkNetwork()V

    goto :goto_11

    .line 111
    :cond_9
    sget v0, Lio/github/jordanwoodson/extension/shared/twitch/TwouichUpdater;->stage:I

    const/4 v1, 0x2

    if-ne v0, v1, :cond_11

    .line 112
    invoke-static {}, Lio/github/jordanwoodson/extension/shared/twitch/TwouichUpdater;->showDialog()V

    :cond_11
    :goto_11
    return-void
.end method
