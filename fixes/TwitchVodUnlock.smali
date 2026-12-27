.class public final Lio/github/jordanwoodson/extension/shared/twitch/TwitchVodUnlock;
.super Ljava/lang/Object;
.source "TwitchVodUnlock.java"


# static fields
.field private static final BANDWIDTHS:[I

.field private static final CACHE:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "[",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private static final CLIENT_ID:Ljava/lang/String; = "kimne78kx3ncx6brgo4mv6wki5h1ko"

.field private static final FRAME_RATES:[Ljava/lang/String;

.field private static final HEIGHTS:[I

.field private static final QUALITIES:[Ljava/lang/String;

.field private static final TAG:Ljava/lang/String; = "TwitchVodUnlock"

.field private static final WIDTHS:[I


# direct methods
.method static constructor <clinit>()V
    .registers 8

    const-string v0, "1080p60"

    const-string v1, "936p60"

    const-string v2, "720p60"

    const-string v3, "480p30"

    const-string v4, "360p30"

    const-string v5, "160p30"

    .line 30
    filled-new-array/range {v0 .. v5}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lio/github/jordanwoodson/extension/shared/twitch/TwitchVodUnlock;->QUALITIES:[Ljava/lang/String;

    const/4 v0, 0x6

    new-array v1, v0, [I

    .line 31
    fill-array-data v1, :array_42

    sput-object v1, Lio/github/jordanwoodson/extension/shared/twitch/TwitchVodUnlock;->WIDTHS:[I

    new-array v1, v0, [I

    .line 32
    fill-array-data v1, :array_52

    sput-object v1, Lio/github/jordanwoodson/extension/shared/twitch/TwitchVodUnlock;->HEIGHTS:[I

    const-string v2, "60.000"

    const-string v3, "60.000"

    const-string v4, "60.000"

    const-string v5, "30.000"

    const-string v6, "30.000"

    const-string v7, "30.000"

    .line 33
    filled-new-array/range {v2 .. v7}, [Ljava/lang/String;

    move-result-object v1

    sput-object v1, Lio/github/jordanwoodson/extension/shared/twitch/TwitchVodUnlock;->FRAME_RATES:[Ljava/lang/String;

    new-array v0, v0, [I

    .line 34
    fill-array-data v0, :array_62

    sput-object v0, Lio/github/jordanwoodson/extension/shared/twitch/TwitchVodUnlock;->BANDWIDTHS:[I

    .line 36
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    sput-object v0, Lio/github/jordanwoodson/extension/shared/twitch/TwitchVodUnlock;->CACHE:Ljava/util/Map;

    return-void

    :array_42
    .array-data 4
        0x780
        0x680
        0x500
        0x354
        0x280
        0x11c
    .end array-data

    :array_52
    .array-data 4
        0x438
        0x3a8
        0x2d0
        0x1e0
        0x168
        0xa0
    .end array-data

    :array_62
    .array-data 4
        0x75913e
        0x5b8d80
        0x3195a3
        0x148a4a
        0x9e63f
        0x3d1f9
    .end array-data
.end method

.method private constructor <init>()V
    .registers 1

    .line 38
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static exists(Ljava/lang/String;)Z
    .registers 4

    const/4 v0, 0x0

    const/4 v1, 0x0

    .line 192
    :try_start_2
    new-instance v2, Ljava/net/URL;

    invoke-direct {v2, p0}, Ljava/net/URL;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2}, Ljava/net/URL;->openConnection()Ljava/net/URLConnection;

    move-result-object p0

    check-cast p0, Ljava/net/HttpURLConnection;
    :try_end_d
    .catchall {:try_start_2 .. :try_end_d} :catchall_4d

    const/16 v1, 0x1770

    .line 193
    :try_start_f
    invoke-virtual {p0, v1}, Ljava/net/HttpURLConnection;->setConnectTimeout(I)V

    .line 194
    invoke-virtual {p0, v1}, Ljava/net/HttpURLConnection;->setReadTimeout(I)V

    const-string v1, "GET"

    .line 195
    invoke-virtual {p0, v1}, Ljava/net/HttpURLConnection;->setRequestMethod(Ljava/lang/String;)V

    const-string v1, "User-Agent"

    const-string v2, "Mozilla/5.0"

    .line 196
    invoke-virtual {p0, v1, v2}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    const-string v1, "Range"

    const-string v2, "bytes=0-255"

    .line 197
    invoke-virtual {p0, v1, v2}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 198
    invoke-virtual {p0}, Ljava/net/HttpURLConnection;->getResponseCode()I

    move-result v1
    :try_end_2c
    .catchall {:try_start_f .. :try_end_2c} :catchall_4c

    const/16 v2, 0xc8

    if-eq v1, v2, :cond_3b

    const/16 v2, 0xce

    if-ne v1, v2, :cond_35

    goto :goto_3b

    :cond_35
    if-eqz p0, :cond_3a

    .line 210
    invoke-virtual {p0}, Ljava/net/HttpURLConnection;->disconnect()V

    :cond_3a
    return v0

    .line 200
    :cond_3b
    :goto_3b
    :try_start_3b
    invoke-virtual {p0}, Ljava/net/HttpURLConnection;->getInputStream()Ljava/io/InputStream;

    move-result-object v1

    .line 201
    invoke-virtual {v1}, Ljava/io/InputStream;->read()I

    .line 202
    invoke-virtual {v1}, Ljava/io/InputStream;->close()V
    :try_end_45
    .catchall {:try_start_3b .. :try_end_45} :catchall_4c

    if-eqz p0, :cond_4a

    .line 210
    invoke-virtual {p0}, Ljava/net/HttpURLConnection;->disconnect()V

    :cond_4a
    const/4 p0, 0x1

    return p0

    :catchall_4c
    move-object v1, p0

    :catchall_4d
    if-eqz v1, :cond_52

    invoke-virtual {v1}, Ljava/net/HttpURLConnection;->disconnect()V

    :cond_52
    return v0
.end method

.method private static gql(Ljava/lang/String;)Ljava/lang/String;
    .registers 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    const-string v0, "UTF-8"

    const-string v1, "{\"query\":\""

    .line 216
    new-instance v2, Ljava/net/URL;

    const-string v3, "https://gql.twitch.tv/gql"

    invoke-direct {v2, v3}, Ljava/net/URL;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2}, Ljava/net/URL;->openConnection()Ljava/net/URLConnection;

    move-result-object v2

    check-cast v2, Ljava/net/HttpURLConnection;

    const/16 v3, 0x1f40

    .line 218
    :try_start_13
    invoke-virtual {v2, v3}, Ljava/net/HttpURLConnection;->setConnectTimeout(I)V

    .line 219
    invoke-virtual {v2, v3}, Ljava/net/HttpURLConnection;->setReadTimeout(I)V

    const-string v3, "POST"

    .line 220
    invoke-virtual {v2, v3}, Ljava/net/HttpURLConnection;->setRequestMethod(Ljava/lang/String;)V

    const-string v3, "Client-ID"

    const-string v4, "kimne78kx3ncx6brgo4mv6wki5h1ko"

    .line 221
    invoke-virtual {v2, v3, v4}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    const-string v3, "Content-Type"

    const-string v4, "application/json"

    .line 222
    invoke-virtual {v2, v3, v4}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    const-string v3, "User-Agent"

    const-string v4, "Mozilla/5.0"

    .line 223
    invoke-virtual {v2, v3, v4}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    const/4 v3, 0x1

    .line 224
    invoke-virtual {v2, v3}, Ljava/net/HttpURLConnection;->setDoOutput(Z)V

    const-string v3, "\\"

    const-string v4, "\\\\"

    .line 225
    invoke-virtual {p0, v3, v4}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p0

    const-string v3, "\""

    const-string v4, "\\\""

    invoke-virtual {p0, v3, v4}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p0

    .line 226
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v1, "\"}"

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0, v0}, Ljava/lang/String;->getBytes(Ljava/lang/String;)[B

    move-result-object p0

    .line 227
    array-length v1, p0

    invoke-virtual {v2, v1}, Ljava/net/HttpURLConnection;->setFixedLengthStreamingMode(I)V

    .line 228
    invoke-virtual {v2}, Ljava/net/HttpURLConnection;->getOutputStream()Ljava/io/OutputStream;

    move-result-object v1

    .line 229
    invoke-virtual {v1, p0}, Ljava/io/OutputStream;->write([B)V

    .line 230
    invoke-virtual {v1}, Ljava/io/OutputStream;->close()V

    .line 231
    invoke-virtual {v2}, Ljava/net/HttpURLConnection;->getResponseCode()I

    move-result p0
    :try_end_70
    .catchall {:try_start_13 .. :try_end_70} :catchall_a2

    const/16 v1, 0xc8

    if-eq p0, v1, :cond_79

    .line 244
    invoke-virtual {v2}, Ljava/net/HttpURLConnection;->disconnect()V

    const/4 p0, 0x0

    return-object p0

    .line 234
    :cond_79
    :try_start_79
    invoke-virtual {v2}, Ljava/net/HttpURLConnection;->getInputStream()Ljava/io/InputStream;

    move-result-object p0

    .line 235
    new-instance v1, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v1}, Ljava/io/ByteArrayOutputStream;-><init>()V

    const/16 v3, 0x1000

    new-array v3, v3, [B

    .line 238
    :goto_86
    invoke-virtual {p0, v3}, Ljava/io/InputStream;->read([B)I

    move-result v4

    const/4 v5, -0x1

    if-eq v4, v5, :cond_92

    const/4 v5, 0x0

    .line 239
    invoke-virtual {v1, v3, v5, v4}, Ljava/io/ByteArrayOutputStream;->write([BII)V

    goto :goto_86

    .line 241
    :cond_92
    invoke-virtual {p0}, Ljava/io/InputStream;->close()V

    .line 242
    new-instance p0, Ljava/lang/String;

    invoke-virtual {v1}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object v1

    invoke-direct {p0, v1, v0}, Ljava/lang/String;-><init>([BLjava/lang/String;)V
    :try_end_9e
    .catchall {:try_start_79 .. :try_end_9e} :catchall_a2

    .line 244
    invoke-virtual {v2}, Ljava/net/HttpURLConnection;->disconnect()V

    return-object p0

    :catchall_a2
    move-exception p0

    invoke-virtual {v2}, Ljava/net/HttpURLConnection;->disconnect()V

    .line 245
    throw p0
.end method

.method private static isSubOnly(Ljava/lang/String;)Z
    .registers 6

    const/4 v0, 0x0

    if-eqz p0, :cond_3c

    const-string v1, "\"forbidden\":true"

    .line 101
    invoke-virtual {p0, v1}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v1

    if-ltz v1, :cond_c

    goto :goto_3c

    :cond_c
    const-string v1, "\"restricted_bitrates\""

    .line 104
    invoke-virtual {p0, v1}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v1

    if-gez v1, :cond_15

    return v0

    :cond_15
    const/16 v2, 0x5b

    .line 108
    invoke-virtual {p0, v2, v1}, Ljava/lang/String;->indexOf(II)I

    move-result v1

    if-gez v1, :cond_1f

    const/4 v2, -0x1

    goto :goto_25

    :cond_1f
    const/16 v2, 0x5d

    .line 109
    invoke-virtual {p0, v2, v1}, Ljava/lang/String;->indexOf(II)I

    move-result v2

    :goto_25
    if-ltz v1, :cond_3c

    if-gez v2, :cond_2a

    goto :goto_3c

    :cond_2a
    const/4 v3, 0x1

    add-int/2addr v1, v3

    :goto_2c
    if-ge v1, v2, :cond_3c

    .line 114
    invoke-virtual {p0, v1}, Ljava/lang/String;->charAt(I)C

    move-result v4

    invoke-static {v4}, Ljava/lang/Character;->isWhitespace(C)Z

    move-result v4

    if-nez v4, :cond_39

    return v3

    :cond_39
    add-int/lit8 v1, v1, 0x1

    goto :goto_2c

    :cond_3c
    :goto_3c
    return v0
.end method

.method private static resolve(Ljava/lang/String;)[Ljava/lang/String;
    .registers 16
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 123
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "query { video(id: \""

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "\") { broadcastType seekPreviewsURL } }"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lio/github/jordanwoodson/extension/shared/twitch/TwitchVodUnlock;->gql(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x0

    if-nez v0, :cond_1d

    return-object v1

    :cond_1d
    const-string v2, "seekPreviewsURL"

    .line 127
    invoke-static {v0, v2}, Lio/github/jordanwoodson/extension/shared/twitch/TwitchVodUnlock;->stringField(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    if-nez v2, :cond_26

    return-object v1

    :cond_26
    const-string v3, "\\/"

    const-string v4, "/"

    .line 131
    invoke-virtual {v2, v3, v4}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v2

    const-string v3, "\\u002F"

    invoke-virtual {v2, v3, v4}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v2

    const-string v3, "\\u002f"

    invoke-virtual {v2, v3, v4}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v2

    const-string v3, "broadcastType"

    .line 132
    invoke-static {v0, v3}, Lio/github/jordanwoodson/extension/shared/twitch/TwitchVodUnlock;->stringField(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v3, "://"

    .line 133
    invoke-virtual {v2, v3}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v3

    const/4 v5, -0x1

    if-gez v3, :cond_4b

    move v6, v5

    goto :goto_53

    :cond_4b
    add-int/lit8 v6, v3, 0x3

    const/16 v7, 0x2f

    .line 134
    invoke-virtual {v2, v7, v6}, Ljava/lang/String;->indexOf(II)I

    move-result v6

    :goto_53
    if-gez v6, :cond_56

    goto :goto_5c

    :cond_56
    const-string v5, "/storyboards"

    .line 135
    invoke-virtual {v2, v5, v6}, Ljava/lang/String;->indexOf(Ljava/lang/String;I)I

    move-result v5

    :goto_5c
    if-ltz v3, :cond_1f9

    if-ltz v6, :cond_1f9

    if-gez v5, :cond_64

    goto/16 :goto_1f9

    :cond_64
    add-int/lit8 v3, v3, 0x3

    .line 139
    invoke-virtual {v2, v3, v6}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v3

    const/4 v7, 0x1

    add-int/2addr v6, v7

    .line 140
    invoke-virtual {v2, v6, v5}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v2

    .line 141
    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v5

    if-eqz v5, :cond_1f9

    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v5

    if-eqz v5, :cond_1f9

    const/16 v5, 0x40

    invoke-virtual {v3, v5}, Ljava/lang/String;->indexOf(I)I

    move-result v5

    if-gez v5, :cond_1f9

    const/16 v5, 0x20

    invoke-virtual {v3, v5}, Ljava/lang/String;->indexOf(I)I

    move-result v5

    if-gez v5, :cond_1f9

    const/16 v5, 0x5c

    .line 142
    invoke-virtual {v3, v5}, Ljava/lang/String;->indexOf(I)I

    move-result v6

    if-gez v6, :cond_1f9

    const-string v6, ".."

    invoke-virtual {v2, v6}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v6

    if-gez v6, :cond_1f9

    invoke-virtual {v2, v5}, Ljava/lang/String;->indexOf(I)I

    move-result v5

    if-ltz v5, :cond_a4

    goto/16 :goto_1f9

    .line 145
    :cond_a4
    new-instance v5, Ljava/lang/StringBuilder;

    const-string v6, "https://"

    invoke-direct {v5, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 146
    new-instance v3, Ljava/lang/StringBuilder;

    const-string v5, "#EXTM3U\n#EXT-X-TWITCH-INFO:ORIGIN=\"s3\",B=\"false\",REGION=\"EU\",CLUSTER=\"cloudfront_vod\",MANIFEST-CLUSTER=\"cloudfront_vod\"\n"

    invoke-direct {v3, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const/4 v5, 0x0

    if-eqz v0, :cond_d4

    .line 152
    sget-object v6, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-virtual {v0, v6}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v0

    const-string v6, "highlight"

    invoke-virtual {v0, v6}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_d4

    goto :goto_d5

    :cond_d4
    move v7, v5

    :goto_d5
    const-string v0, ".m3u8"

    const-string v6, "/highlight-"

    if-eqz v7, :cond_ed

    .line 153
    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v8, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    goto :goto_ef

    :cond_ed
    const-string v8, "/index-dvr.m3u8"

    :goto_ef
    move-object v9, v1

    .line 155
    :goto_f0
    sget-object v10, Lio/github/jordanwoodson/extension/shared/twitch/TwitchVodUnlock;->QUALITIES:[Ljava/lang/String;

    array-length v11, v10

    const/16 v12, 0xa

    if-ge v5, v11, :cond_185

    .line 156
    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v11, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v11

    invoke-virtual {v11, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v11

    aget-object v13, v10, v5

    invoke-virtual {v11, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v11

    invoke-virtual {v11, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v11

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v11

    .line 157
    invoke-static {v11}, Lio/github/jordanwoodson/extension/shared/twitch/TwitchVodUnlock;->exists(Ljava/lang/String;)Z

    move-result v13

    if-nez v13, :cond_119

    goto :goto_181

    :cond_119
    if-nez v9, :cond_11c

    move-object v9, v11

    :cond_11c
    const-string v13, "#EXT-X-MEDIA:TYPE=VIDEO,GROUP-ID=\""

    .line 163
    invoke-virtual {v3, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v13

    aget-object v14, v10, v5

    invoke-virtual {v13, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v13

    const-string v14, "\",NAME=\""

    invoke-virtual {v13, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v13

    aget-object v14, v10, v5

    invoke-virtual {v13, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v13

    const-string v14, "\",AUTOSELECT=YES,DEFAULT=YES\n#EXT-X-STREAM-INF:BANDWIDTH="

    .line 164
    invoke-virtual {v13, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 165
    sget-object v13, Lio/github/jordanwoodson/extension/shared/twitch/TwitchVodUnlock;->BANDWIDTHS:[I

    aget v13, v13, v5

    invoke-virtual {v3, v13}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v13

    const-string v14, ",CODECS=\"avc1.4D402A,mp4a.40.2\",RESOLUTION="

    .line 166
    invoke-virtual {v13, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v13

    sget-object v14, Lio/github/jordanwoodson/extension/shared/twitch/TwitchVodUnlock;->WIDTHS:[I

    aget v14, v14, v5

    invoke-virtual {v13, v14}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v13

    const/16 v14, 0x78

    invoke-virtual {v13, v14}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v13

    sget-object v14, Lio/github/jordanwoodson/extension/shared/twitch/TwitchVodUnlock;->HEIGHTS:[I

    aget v14, v14, v5

    invoke-virtual {v13, v14}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v13

    const-string v14, ",VIDEO=\""

    .line 167
    invoke-virtual {v13, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v13

    aget-object v10, v10, v5

    invoke-virtual {v13, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    const-string v13, "\",FRAME-RATE="

    invoke-virtual {v10, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    sget-object v13, Lio/github/jordanwoodson/extension/shared/twitch/TwitchVodUnlock;->FRAME_RATES:[Ljava/lang/String;

    aget-object v13, v13, v5

    invoke-virtual {v10, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v10, v12}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 168
    invoke-virtual {v3, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v10, v12}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    :goto_181
    add-int/lit8 v5, v5, 0x1

    goto/16 :goto_f0

    :cond_185
    if-nez v9, :cond_1c7

    .line 171
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, "/chunked"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    if-eqz v7, :cond_1a6

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    goto :goto_1a8

    :cond_1a6
    const-string p0, "/index-dvr"

    :goto_1a8
    invoke-virtual {v4, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    .line 172
    invoke-static {v9}, Lio/github/jordanwoodson/extension/shared/twitch/TwitchVodUnlock;->exists(Ljava/lang/String;)Z

    move-result p0

    if-nez p0, :cond_1bb

    return-object v1

    :cond_1bb
    const-string p0, "#EXT-X-MEDIA:TYPE=VIDEO,GROUP-ID=\"chunked\",NAME=\"Source\",AUTOSELECT=YES,DEFAULT=YES\n#EXT-X-STREAM-INF:BANDWIDTH=8000000,CODECS=\"avc1.4D402A,mp4a.40.2\",RESOLUTION=1920x1080,VIDEO=\"chunked\",FRAME-RATE=60.000\n"

    .line 176
    invoke-virtual {v3, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 178
    invoke-virtual {v3, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v12}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 180
    :cond_1c7
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v0, "/audio_only"

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    .line 181
    invoke-static {p0}, Lio/github/jordanwoodson/extension/shared/twitch/TwitchVodUnlock;->exists(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_1f0

    const-string v0, "#EXT-X-MEDIA:TYPE=VIDEO,GROUP-ID=\"audio_only\",NAME=\"Audio Only\",AUTOSELECT=NO,DEFAULT=NO\n#EXT-X-STREAM-INF:BANDWIDTH=209099,CODECS=\"mp4a.40.2\",VIDEO=\"audio_only\"\n"

    .line 182
    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 184
    invoke-virtual {v3, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v12}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 186
    :cond_1f0
    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    filled-new-array {p0, v9}, [Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_1f9
    :goto_1f9
    return-object v1
.end method

.method private static stringField(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .registers 8

    .line 249
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "\""

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, "\":\""

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 250
    invoke-virtual {p0, p1}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v0

    const/4 v1, 0x0

    if-gez v0, :cond_1d

    return-object v1

    .line 254
    :cond_1d
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    .line 255
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result p1

    add-int/2addr v0, p1

    :goto_27
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result p1

    if-ge v0, p1, :cond_75

    .line 256
    invoke-virtual {p0, v0}, Ljava/lang/String;->charAt(I)C

    move-result p1

    const/16 v3, 0x5c

    if-ne p1, v3, :cond_66

    add-int/lit8 v3, v0, 0x1

    .line 257
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v4

    if-ge v3, v4, :cond_66

    .line 258
    invoke-virtual {p0, v3}, Ljava/lang/String;->charAt(I)C

    move-result p1

    const/16 v4, 0x75

    if-ne p1, v4, :cond_61

    add-int/lit8 v4, v0, 0x5

    .line 259
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v5

    if-ge v4, v5, :cond_61

    add-int/lit8 p1, v0, 0x2

    add-int/lit8 v0, v0, 0x6

    .line 261
    :try_start_51
    invoke-virtual {p0, p1, v0}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p1

    const/16 v0, 0x10

    invoke-static {p1, v0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;I)I

    move-result p1

    int-to-char p1, p1

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;
    :try_end_5f
    .catch Ljava/lang/Exception; {:try_start_51 .. :try_end_5f} :catch_5f

    :catch_5f
    move v0, v4

    goto :goto_72

    .line 266
    :cond_61
    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move v0, v3

    goto :goto_72

    :cond_66
    const/16 v3, 0x22

    if-ne p1, v3, :cond_6f

    .line 272
    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 274
    :cond_6f
    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    :goto_72
    add-int/lit8 v0, v0, 0x1

    goto :goto_27

    :cond_75
    return-object v1
.end method

.method private static vodIdFromUrl(Ljava/lang/String;)Ljava/lang/String;
    .registers 6

    const-string v0, "/vod/"

    .line 88
    invoke-virtual {p0, v0}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v0

    const/4 v1, 0x0

    if-gez v0, :cond_a

    return-object v1

    :cond_a
    add-int/lit8 v0, v0, 0x5

    move v2, v0

    .line 94
    :goto_d
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v3

    if-ge v2, v3, :cond_26

    invoke-virtual {p0, v2}, Ljava/lang/String;->charAt(I)C

    move-result v3

    const/16 v4, 0x30

    if-lt v3, v4, :cond_26

    invoke-virtual {p0, v2}, Ljava/lang/String;->charAt(I)C

    move-result v3

    const/16 v4, 0x39

    if-gt v3, v4, :cond_26

    add-int/lit8 v2, v2, 0x1

    goto :goto_d

    :cond_26
    if-ne v2, v0, :cond_29

    goto :goto_2d

    .line 97
    :cond_29
    invoke-virtual {p0, v0, v2}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v1

    :goto_2d
    return-object v1
.end method

.method public static vsoFor(Ljava/lang/String;Ljava/lang/Object;)Ljava/lang/Object;
    .registers 12

    const-string v0, "VOD debloque "

    const-string v1, "pas de flux CloudFront pour "

    const-string v2, "vsoFor vid="

    const/4 v3, 0x0

    if-eqz p0, :cond_112

    if-nez p1, :cond_d

    goto/16 :goto_112

    .line 51
    :cond_d
    :try_start_d
    invoke-static {p0}, Lio/github/jordanwoodson/extension/shared/twitch/TwitchVodUnlock;->vodIdFromUrl(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 52
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v4

    const-string v5, "getToken"

    const/4 v6, 0x0

    new-array v7, v6, [Ljava/lang/Class;

    invoke-virtual {v4, v5, v7}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v4

    new-array v5, v6, [Ljava/lang/Object;

    invoke-virtual {v4, p1, v5}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    .line 53
    invoke-static {v4}, Lio/github/jordanwoodson/extension/shared/twitch/TwitchVodUnlock;->isSubOnly(Ljava/lang/String;)Z

    move-result v4

    const-string v5, "TwitchVodUnlock"

    .line 54
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v7, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v7, " subOnly="

    invoke-virtual {v2, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v5, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    if-eqz p0, :cond_fc

    if-nez v4, :cond_4c

    goto/16 :goto_fc

    .line 59
    :cond_4c
    sget-object v2, Lio/github/jordanwoodson/extension/shared/twitch/TwitchVodUnlock;->CACHE:Ljava/util/Map;

    monitor-enter v2
    :try_end_4f
    .catchall {:try_start_d .. :try_end_4f} :catchall_fd

    .line 60
    :try_start_4f
    invoke-interface {v2, p0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, [Ljava/lang/String;

    .line 61
    monitor-exit v2
    :try_end_56
    .catchall {:try_start_4f .. :try_end_56} :catchall_f9

    if-nez v4, :cond_7a

    .line 63
    :try_start_58
    invoke-static {p0}, Lio/github/jordanwoodson/extension/shared/twitch/TwitchVodUnlock;->resolve(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v4

    if-nez v4, :cond_71

    const-string p1, "TwitchVodUnlock"

    .line 65
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p1, p0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return-object v3

    .line 68
    :cond_71
    monitor-enter v2
    :try_end_72
    .catchall {:try_start_58 .. :try_end_72} :catchall_fd

    .line 69
    :try_start_72
    invoke-interface {v2, p0, v4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 70
    monitor-exit v2

    goto :goto_7a

    :catchall_77
    move-exception p0

    monitor-exit v2
    :try_end_79
    .catchall {:try_start_72 .. :try_end_79} :catchall_77

    :try_start_79
    throw p0

    .line 72
    :cond_7a
    :goto_7a
    aget-object v1, v4, v6

    const/4 v2, 0x1

    .line 73
    aget-object v4, v4, v2

    const-string v5, "hat"

    .line 74
    invoke-static {v5}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v5

    const-string v7, "m"

    new-array v8, v2, [Ljava/lang/Class;

    const-class v9, Ljava/lang/String;

    aput-object v9, v8, v6

    invoke-virtual {v5, v7, v8}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v5

    filled-new-array {v1}, [Ljava/lang/Object;

    move-result-object v7

    invoke-virtual {v5, v3, v7}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    const-string v7, "rso"

    .line 75
    invoke-static {v7}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v7

    const/4 v8, 0x4

    new-array v8, v8, [Ljava/lang/Class;

    .line 76
    const-class v9, Ljava/lang/String;

    aput-object v9, v8, v6

    const-string v6, "vgp"

    invoke-static {v6}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v6

    aput-object v6, v8, v2

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    const/4 v6, 0x2

    aput-object v2, v8, v6

    const-class v2, Ljava/lang/String;

    const/4 v6, 0x3

    aput-object v2, v8, v6

    invoke-virtual {v7, v8}, Ljava/lang/Class;->getConstructor([Ljava/lang/Class;)Ljava/lang/reflect/Constructor;

    move-result-object v2

    filled-new-array {v4, v5, p1, v1}, [Ljava/lang/Object;

    move-result-object p1

    .line 77
    invoke-virtual {v2, p1}, Ljava/lang/reflect/Constructor;->newInstance([Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    const-string v1, "vso"

    .line 78
    invoke-static {v1}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v1

    filled-new-array {v7}, [Ljava/lang/Class;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/Class;->getConstructor([Ljava/lang/Class;)Ljava/lang/reflect/Constructor;

    move-result-object v1

    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object p1

    invoke-virtual {v1, p1}, Ljava/lang/reflect/Constructor;->newInstance([Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    const-string v1, "TwitchVodUnlock"

    .line 79
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v0, " -> "

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v1, p0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_f8
    .catchall {:try_start_79 .. :try_end_f8} :catchall_fd

    return-object p1

    :catchall_f9
    move-exception p0

    .line 61
    :try_start_fa
    monitor-exit v2
    :try_end_fb
    .catchall {:try_start_fa .. :try_end_fb} :catchall_f9

    :try_start_fb
    throw p0
    :try_end_fc
    .catchall {:try_start_fb .. :try_end_fc} :catchall_fd

    :cond_fc
    :goto_fc
    return-object v3

    :catchall_fd
    move-exception p0

    const-string p1, "TwitchVodUnlock"

    .line 82
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "vsoFor: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p1, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    :cond_112
    :goto_112
    return-object v3
.end method
