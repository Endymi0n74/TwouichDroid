.class public final Ltv/twitch/android/feature/discovery/feed/rn/runtime/TwitchRNHost;
.super Ljava/lang/Object;
.source "r8-map-id-c2415808f0d10da2dc620ae45c0880ea0e7ce10e1a8864b6d34bfc54d63e5639"


# annotations
.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000~\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0004\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0010\u000b\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0002\u0008\u0004\n\u0002\u0010\u000e\n\u0002\u0008\t\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0002\u0008\u000c\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0008\u0008\u00c7\u0002\u0018\u00002\u00020\u0001B\t\u0008\u0002\u00a2\u0006\u0004\u0008\u0002\u0010\u0003J\u001f\u0010\t\u001a\u00020\u00082\u0006\u0010\u0005\u001a\u00020\u00042\u0006\u0010\u0007\u001a\u00020\u0006H\u0002\u00a2\u0006\u0004\u0008\t\u0010\nJ\u0017\u0010\u000b\u001a\u00020\u00082\u0006\u0010\u0005\u001a\u00020\u0004H\u0002\u00a2\u0006\u0004\u0008\u000b\u0010\u000cJ\u0015\u0010\u000f\u001a\u00020\u00082\u0006\u0010\u000e\u001a\u00020\r\u00a2\u0006\u0004\u0008\u000f\u0010\u0010J\u0015\u0010\u0012\u001a\u00020\u00112\u0006\u0010\u000e\u001a\u00020\r\u00a2\u0006\u0004\u0008\u0012\u0010\u0013J\u0015\u0010\u0015\u001a\u00020\u00082\u0006\u0010\u000e\u001a\u00020\u0014\u00a2\u0006\u0004\u0008\u0015\u0010\u0016J!\u0010\u0019\u001a\u00020\u00082\u0006\u0010\u000e\u001a\u00020\r2\n\u0008\u0002\u0010\u0018\u001a\u0004\u0018\u00010\u0017\u00a2\u0006\u0004\u0008\u0019\u0010\u001aJ\u0015\u0010\u001d\u001a\u00020\u00082\u0006\u0010\u001c\u001a\u00020\u001b\u00a2\u0006\u0004\u0008\u001d\u0010\u001eJ\u0017\u0010\u001f\u001a\u00020\u00082\u0008\u0010\u001c\u001a\u0004\u0018\u00010\u001b\u00a2\u0006\u0004\u0008\u001f\u0010\u001eJ\u0015\u0010\"\u001a\u00020\u00082\u0006\u0010!\u001a\u00020 \u00a2\u0006\u0004\u0008\"\u0010#J\u0015\u0010$\u001a\u00020\u00112\u0006\u0010!\u001a\u00020 \u00a2\u0006\u0004\u0008$\u0010%J\u0017\u0010&\u001a\u0004\u0018\u00010\u00062\u0006\u0010\u0005\u001a\u00020\u0004\u00a2\u0006\u0004\u0008&\u0010\'J\u0015\u0010(\u001a\u00020\u00112\u0006\u0010\u0005\u001a\u00020\u0004\u00a2\u0006\u0004\u0008(\u0010)J;\u0010(\u001a\u00020\u00112\u0006\u0010\u0005\u001a\u00020\u00042\u000c\u0010+\u001a\u0008\u0012\u0004\u0012\u00020\u00080*2\u0014\u0010-\u001a\u0010\u0012\u0004\u0012\u00020\u0004\u0012\u0006\u0012\u0004\u0018\u00010\u00060,H\u0001\u00a2\u0006\u0004\u0008.\u0010/J\u001d\u00104\u001a\u0002002\u000c\u00101\u001a\u0008\u0012\u0004\u0012\u0002000*H\u0001\u00a2\u0006\u0004\u00082\u00103J\u000f\u00106\u001a\u00020\u0008H\u0001\u00a2\u0006\u0004\u00085\u0010\u0003R\u0016\u00107\u001a\u00020\u00118\u0002@\u0002X\u0082\u000e\u00a2\u0006\u0006\n\u0004\u00087\u00108R\u0018\u00109\u001a\u0004\u0018\u00010\u00068\u0002@\u0002X\u0082\u000e\u00a2\u0006\u0006\n\u0004\u00089\u0010:R\u0018\u0010;\u001a\u0004\u0018\u0001008\u0002@\u0002X\u0082\u000e\u00a2\u0006\u0006\n\u0004\u0008;\u0010<R\u0014\u0010>\u001a\u00020=8\u0002X\u0082\u0004\u00a2\u0006\u0006\n\u0004\u0008>\u0010?R\u001e\u0010A\u001a\n\u0012\u0004\u0012\u00020\r\u0018\u00010@8\u0002@\u0002X\u0082\u000e\u00a2\u0006\u0006\n\u0004\u0008A\u0010BR\u0014\u0010D\u001a\u00020C8\u0002X\u0082\u0004\u00a2\u0006\u0006\n\u0004\u0008D\u0010ER\u0018\u0010F\u001a\u0004\u0018\u00010 8\u0002@\u0002X\u0082\u000e\u00a2\u0006\u0006\n\u0004\u0008F\u0010GR\u0013\u0010J\u001a\u0004\u0018\u00010\r8F\u00a2\u0006\u0006\u001a\u0004\u0008H\u0010I\u00a8\u0006K"
    }
    d2 = {
        "Ltv/twitch/android/feature/discovery/feed/rn/runtime/TwitchRNHost;",
        "",
        "<init>",
        "()V",
        "Landroid/content/Context;",
        "context",
        "Lqgw;",
        "host",
        "Lo760;",
        "reloadOnLanguageChange",
        "(Landroid/content/Context;Lqgw;)V",
        "ensureSoLoaderInitialized",
        "(Landroid/content/Context;)V",
        "Landroid/app/Activity;",
        "activity",
        "markResumed",
        "(Landroid/app/Activity;)V",
        "",
        "isCurrentHostActivity",
        "(Landroid/app/Activity;)Z",
        "Landroidx/fragment/app/r;",
        "pauseHost",
        "(Landroidx/fragment/app/r;)V",
        "Lc6d;",
        "defaultBackHandler",
        "resumeHost",
        "(Landroid/app/Activity;Lc6d;)V",
        "Ltv/twitch/android/feature/discovery/feed/rn/runtime/RNDeferredHostPause$DeferPolicy;",
        "policy",
        "setPauseDeferPolicy",
        "(Ltv/twitch/android/feature/discovery/feed/rn/runtime/RNDeferredHostPause$DeferPolicy;)V",
        "releasePauseDeferral",
        "",
        "language",
        "markRuntimeLanguage",
        "(Ljava/lang/String;)V",
        "isRuntimeLanguageStale",
        "(Ljava/lang/String;)Z",
        "reactHost",
        "(Landroid/content/Context;)Lqgw;",
        "prewarm",
        "(Landroid/content/Context;)Z",
        "Lkotlin/Function0;",
        "recordHostStart",
        "Lkotlin/Function1;",
        "obtainHost",
        "prewarm$feature_discovery_feed_rn_release",
        "(Landroid/content/Context;Lpqi;Lkotlin/jvm/functions/Function1;)Z",
        "Ltv/twitch/android/feature/discovery/feed/rn/runtime/RNSourceSelection;",
        "resolve",
        "freezeSourceSelection$feature_discovery_feed_rn_release",
        "(Lpqi;)Ltv/twitch/android/feature/discovery/feed/rn/runtime/RNSourceSelection;",
        "freezeSourceSelection",
        "resetSourceSelectionForTesting$feature_discovery_feed_rn_release",
        "resetSourceSelectionForTesting",
        "soLoaderInitialized",
        "Z",
        "cachedReactHost",
        "Lqgw;",
        "effectiveSourceSelection",
        "Ltv/twitch/android/feature/discovery/feed/rn/runtime/RNSourceSelection;",
        "Ltv/twitch/android/feature/discovery/feed/rn/runtime/RNReactHostFactory;",
        "reactHostFactory",
        "Ltv/twitch/android/feature/discovery/feed/rn/runtime/RNReactHostFactory;",
        "Ljava/lang/ref/WeakReference;",
        "resumedActivityRef",
        "Ljava/lang/ref/WeakReference;",
        "Ltv/twitch/android/feature/discovery/feed/rn/runtime/RNDeferredHostPause;",
        "hostPause",
        "Ltv/twitch/android/feature/discovery/feed/rn/runtime/RNDeferredHostPause;",
        "runtimeLanguage",
        "Ljava/lang/String;",
        "getResumedActivity",
        "()Landroid/app/Activity;",
        "resumedActivity",
        "feature_discovery_feed_rn_release"
    }
    k = 0x1
    mv = {
        0x2,
        0x3,
        0x0
    }
    xi = 0x30
.end annotation


# static fields
.field public static final $stable:I

.field public static final INSTANCE:Ltv/twitch/android/feature/discovery/feed/rn/runtime/TwitchRNHost;

.field private static volatile cachedReactHost:Lqgw;

.field private static volatile effectiveSourceSelection:Ltv/twitch/android/feature/discovery/feed/rn/runtime/RNSourceSelection;

.field private static final hostPause:Ltv/twitch/android/feature/discovery/feed/rn/runtime/RNDeferredHostPause;

.field private static final reactHostFactory:Ltv/twitch/android/feature/discovery/feed/rn/runtime/RNReactHostFactory;

.field private static volatile resumedActivityRef:Ljava/lang/ref/WeakReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ref/WeakReference<",
            "Landroid/app/Activity;",
            ">;"
        }
    .end annotation
.end field

.field private static volatile runtimeLanguage:Ljava/lang/String;

.field private static volatile soLoaderInitialized:Z


# direct methods
.method static constructor <clinit>()V
    .registers 3

    .line 1
    new-instance v0, Ltv/twitch/android/feature/discovery/feed/rn/runtime/TwitchRNHost;

    .line 2
    .line 3
    invoke-direct {v0}, Ltv/twitch/android/feature/discovery/feed/rn/runtime/TwitchRNHost;-><init>()V

    .line 4
    .line 5
    .line 6
    sput-object v0, Ltv/twitch/android/feature/discovery/feed/rn/runtime/TwitchRNHost;->INSTANCE:Ltv/twitch/android/feature/discovery/feed/rn/runtime/TwitchRNHost;

    .line 7
    .line 8
    new-instance v0, Ltv/twitch/android/feature/discovery/feed/rn/runtime/RNReactHostFactory;

    .line 9
    .line 10
    const/4 v1, 0x0

    .line 11
    const/4 v2, 0x3

    .line 12
    invoke-direct {v0, v1, v1, v2, v1}, Ltv/twitch/android/feature/discovery/feed/rn/runtime/RNReactHostFactory;-><init>(Liri;Lkotlin/jvm/functions/Function2;ILkotlin/jvm/internal/DefaultConstructorMarker;)V

    .line 13
    .line 14
    .line 15
    sput-object v0, Ltv/twitch/android/feature/discovery/feed/rn/runtime/TwitchRNHost;->reactHostFactory:Ltv/twitch/android/feature/discovery/feed/rn/runtime/RNReactHostFactory;

    .line 16
    .line 17
    new-instance v0, Ltv/twitch/android/feature/discovery/feed/rn/runtime/RNDeferredHostPause;

    .line 18
    .line 19
    invoke-direct {v0}, Ltv/twitch/android/feature/discovery/feed/rn/runtime/RNDeferredHostPause;-><init>()V

    .line 20
    .line 21
    .line 22
    sput-object v0, Ltv/twitch/android/feature/discovery/feed/rn/runtime/TwitchRNHost;->hostPause:Ltv/twitch/android/feature/discovery/feed/rn/runtime/RNDeferredHostPause;

    .line 23
    .line 24
    const/16 v0, 0x8

    .line 25
    .line 26
    sput v0, Ltv/twitch/android/feature/discovery/feed/rn/runtime/TwitchRNHost;->$stable:I

    .line 27
    .line 28
    return-void
.end method

.method private constructor <init>()V
    .registers 1

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    return-void
.end method

.method public static synthetic a(Landroidx/fragment/app/r;)Lo760;
    .registers 1

    .line 1
    invoke-static {p0}, Ltv/twitch/android/feature/discovery/feed/rn/runtime/TwitchRNHost;->pauseHost$lambda$0(Landroidx/fragment/app/r;)Lo760;

    .line 2
    .line 3
    .line 4
    move-result-object p0

    .line 5
    return-object p0
.end method

.method public static synthetic b()Lo760;
    .registers 1

    .line 1
    invoke-static {}, Ltv/twitch/android/feature/discovery/feed/rn/runtime/TwitchRNHost;->prewarm$lambda$0()Lo760;

    .line 2
    .line 3
    .line 4
    move-result-object v0

    .line 5
    return-object v0
.end method

.method public static synthetic c(Landroid/content/Context;)Ltv/twitch/android/feature/discovery/feed/rn/runtime/RNSourceSelection;
    .registers 1

    .line 1
    invoke-static {p0}, Ltv/twitch/android/feature/discovery/feed/rn/runtime/TwitchRNHost;->reactHost$lambda$1$1(Landroid/content/Context;)Ltv/twitch/android/feature/discovery/feed/rn/runtime/RNSourceSelection;

    .line 2
    .line 3
    .line 4
    move-result-object p0

    .line 5
    return-object p0
.end method

.method private final ensureSoLoaderInitialized(Landroid/content/Context;)V
    .registers 6

    .line 1
    sget-boolean p0, Ltv/twitch/android/feature/discovery/feed/rn/runtime/TwitchRNHost;->soLoaderInitialized:Z

    .line 2
    .line 3
    if-eqz p0, :cond_5

    .line 4
    .line 5
    return-void

    .line 6
    :cond_5
    sget-object p0, Lcom/facebook/react/soloader/OpenSourceMergedSoMapping;->a:Lcom/facebook/react/soloader/OpenSourceMergedSoMapping;

    .line 7
    .line 8
    invoke-static {p1, p0}, Lcom/facebook/soloader/SoLoader;->init(Landroid/content/Context;Lcom/facebook/soloader/ExternalSoMapping;)V

    new-instance v0, Ljava/util/HashSet;
    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V
    invoke-virtual {p1}, Landroid/content/Context;->getApplicationInfo()Landroid/content/pm/ApplicationInfo;
    move-result-object v1
    iget-object v1, v1, Landroid/content/pm/ApplicationInfo;->sourceDir:Ljava/lang/String;
    new-instance v2, Ljava/lang/StringBuilder;
    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V
    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    const-string v1, "!/lib/arm64-v8a"
    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v1
    invoke-virtual {v0, v1}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z
    new-instance v1, Lcom/facebook/soloader/DirectApkSoSource;
    invoke-direct {v1, v0}, Lcom/facebook/soloader/DirectApkSoSource;-><init>(Ljava/util/Set;)V
    invoke-static {v1}, Lcom/facebook/soloader/SoLoader;->prependSoSource(Lcom/facebook/soloader/SoSource;)V

    .line 9
    .line 10
    .line 11
    invoke-static {}, Lcom/facebook/react/defaults/DefaultNewArchitectureEntryPoint;->load()V

    .line 12
    .line 13
    .line 14
    const/4 p0, 0x1

    .line 15
    sput-boolean p0, Ltv/twitch/android/feature/discovery/feed/rn/runtime/TwitchRNHost;->soLoaderInitialized:Z

    .line 16
    .line 17
    return-void
.end method

.method private static final pauseHost$lambda$0(Landroidx/fragment/app/r;)Lo760;
    .registers 3

    .line 1
    invoke-virtual {p0}, Lyx9;->getLifecycle()Lt0o;

    .line 2
    .line 3
    .line 4
    move-result-object v0

    .line 5
    invoke-virtual {v0}, Lt0o;->b()Lr0o;

    .line 6
    .line 7
    .line 8
    move-result-object v0

    .line 9
    sget-object v1, Lr0o;->STARTED:Lr0o;

    .line 10
    .line 11
    invoke-virtual {v0, v1}, Lr0o;->isAtLeast(Lr0o;)Z

    .line 12
    .line 13
    .line 14
    move-result v0

    .line 15
    if-nez v0, :cond_1f

    .line 16
    .line 17
    sget-object v0, Ltv/twitch/android/feature/discovery/feed/rn/runtime/TwitchRNHost;->INSTANCE:Ltv/twitch/android/feature/discovery/feed/rn/runtime/TwitchRNHost;

    .line 18
    .line 19
    invoke-virtual {v0, p0}, Ltv/twitch/android/feature/discovery/feed/rn/runtime/TwitchRNHost;->isCurrentHostActivity(Landroid/app/Activity;)Z

    .line 20
    .line 21
    .line 22
    move-result v0

    .line 23
    if-eqz v0, :cond_1f

    .line 24
    .line 25
    sget-object v0, Ltv/twitch/android/feature/discovery/feed/rn/runtime/TwitchRNHost;->cachedReactHost:Lqgw;

    .line 26
    .line 27
    if-eqz v0, :cond_1f

    .line 28
    .line 29
    invoke-interface {v0, p0}, Lqgw;->onHostPause(Landroid/app/Activity;)V

    .line 30
    .line 31
    .line 32
    :cond_1f
    sget-object p0, Lo760;->a:Lo760;

    .line 33
    .line 34
    return-object p0
.end method

.method private static final prewarm$lambda$0()Lo760;
    .registers 1

    .line 1
    sget-object v0, Lcom/twitchrn/applaunch/AppLaunchTimestampProvider;->INSTANCE:Lcom/twitchrn/applaunch/AppLaunchTimestampProvider;

    .line 2
    .line 3
    invoke-virtual {v0}, Lcom/twitchrn/applaunch/AppLaunchTimestampProvider;->recordReactHostStart()V

    .line 4
    .line 5
    .line 6
    sget-object v0, Lo760;->a:Lo760;

    .line 7
    .line 8
    return-object v0
.end method

.method private static final reactHost$lambda$1$1(Landroid/content/Context;)Ltv/twitch/android/feature/discovery/feed/rn/runtime/RNSourceSelection;
    .registers 2

    .line 1
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 2
    .line 3
    .line 4
    const-class v0, Ltv/twitch/android/feature/discovery/feed/rn/runtime/RNHostSourceEntryPoint;

    .line 5
    .line 6
    invoke-static {p0, v0}, Lua3;->s(Landroid/content/Context;Ljava/lang/Class;)Ljava/lang/Object;

    .line 7
    .line 8
    .line 9
    move-result-object p0

    .line 10
    check-cast p0, Ltv/twitch/android/feature/discovery/feed/rn/runtime/RNHostSourceEntryPoint;

    .line 11
    .line 12
    invoke-interface {p0}, Ltv/twitch/android/feature/discovery/feed/rn/runtime/RNHostSourceEntryPoint;->sourcePreparer()Ltv/twitch/android/feature/discovery/feed/rn/runtime/RNHostSourcePreparer;

    .line 13
    .line 14
    .line 15
    move-result-object p0

    .line 16
    invoke-virtual {p0}, Ltv/twitch/android/feature/discovery/feed/rn/runtime/RNHostSourcePreparer;->prepare()Ltv/twitch/android/feature/discovery/feed/rn/runtime/RNSourceSelection;

    .line 17
    .line 18
    .line 19
    move-result-object p0

    .line 20
    return-object p0
.end method

.method private final reloadOnLanguageChange(Landroid/content/Context;Lqgw;)V
    .registers 4

    .line 1
    new-instance p0, Ltv/twitch/android/feature/discovery/feed/rn/runtime/TwitchRNHost$reloadOnLanguageChange$receiver$1;

    .line 2
    .line 3
    invoke-direct {p0, p2}, Ltv/twitch/android/feature/discovery/feed/rn/runtime/TwitchRNHost$reloadOnLanguageChange$receiver$1;-><init>(Lqgw;)V

    .line 4
    .line 5
    .line 6
    new-instance p2, Landroid/content/IntentFilter;

    .line 7
    .line 8
    const-string v0, "android.intent.action.LOCALE_CHANGED"

    .line 9
    .line 10
    invoke-direct {p2, v0}, Landroid/content/IntentFilter;-><init>(Ljava/lang/String;)V

    .line 11
    .line 12
    .line 13
    const/4 v0, 0x0

    .line 14
    invoke-static {p1, p0, p2, v0}, Ltv/twitch/android/util/BroadcastReceiverExtKt;->a(Landroid/content/Context;Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;Z)Landroid/content/Intent;

    .line 15
    .line 16
    .line 17
    return-void
.end method

.method public static synthetic resumeHost$default(Ltv/twitch/android/feature/discovery/feed/rn/runtime/TwitchRNHost;Landroid/app/Activity;Lc6d;ILjava/lang/Object;)V
    .registers 5

    .line 1
    and-int/lit8 p3, p3, 0x2

    .line 2
    .line 3
    if-eqz p3, :cond_5

    .line 4
    .line 5
    const/4 p2, 0x0

    .line 6
    :cond_5
    invoke-virtual {p0, p1, p2}, Ltv/twitch/android/feature/discovery/feed/rn/runtime/TwitchRNHost;->resumeHost(Landroid/app/Activity;Lc6d;)V

    .line 7
    .line 8
    .line 9
    return-void
.end method


# virtual methods
.method public final freezeSourceSelection$feature_discovery_feed_rn_release(Lpqi;)Ltv/twitch/android/feature/discovery/feed/rn/runtime/RNSourceSelection;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lpqi;",
            ")",
            "Ltv/twitch/android/feature/discovery/feed/rn/runtime/RNSourceSelection;"
        }
    .end annotation

    .line 1
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 2
    .line 3
    .line 4
    sget-object v0, Ltv/twitch/android/feature/discovery/feed/rn/runtime/TwitchRNHost;->effectiveSourceSelection:Ltv/twitch/android/feature/discovery/feed/rn/runtime/RNSourceSelection;

    .line 5
    .line 6
    if-eqz v0, :cond_8

    .line 7
    .line 8
    return-object v0

    .line 9
    :cond_8
    monitor-enter p0

    .line 10
    :try_start_9
    sget-object v0, Ltv/twitch/android/feature/discovery/feed/rn/runtime/TwitchRNHost;->effectiveSourceSelection:Ltv/twitch/android/feature/discovery/feed/rn/runtime/RNSourceSelection;
    :try_end_b
    .catchall {:try_start_9 .. :try_end_b} :catchall_1c

    .line 11
    .line 12
    if-eqz v0, :cond_f

    .line 13
    .line 14
    monitor-exit p0

    .line 15
    return-object v0

    .line 16
    :cond_f
    :try_start_f
    invoke-interface {p1}, Lpqi;->invoke()Ljava/lang/Object;

    .line 17
    .line 18
    .line 19
    move-result-object p1

    .line 20
    move-object v0, p1

    .line 21
    check-cast v0, Ltv/twitch/android/feature/discovery/feed/rn/runtime/RNSourceSelection;

    .line 22
    .line 23
    sput-object v0, Ltv/twitch/android/feature/discovery/feed/rn/runtime/TwitchRNHost;->effectiveSourceSelection:Ltv/twitch/android/feature/discovery/feed/rn/runtime/RNSourceSelection;

    .line 24
    .line 25
    check-cast p1, Ltv/twitch/android/feature/discovery/feed/rn/runtime/RNSourceSelection;
    :try_end_1a
    .catchall {:try_start_f .. :try_end_1a} :catchall_1c

    .line 26
    .line 27
    monitor-exit p0

    .line 28
    return-object p1

    .line 29
    :catchall_1c
    move-exception p1

    .line 30
    monitor-exit p0

    .line 31
    throw p1
.end method

.method public final getResumedActivity()Landroid/app/Activity;
    .registers 1

    .line 1
    sget-object p0, Ltv/twitch/android/feature/discovery/feed/rn/runtime/TwitchRNHost;->resumedActivityRef:Ljava/lang/ref/WeakReference;

    .line 2
    .line 3
    if-eqz p0, :cond_b

    .line 4
    .line 5
    invoke-virtual {p0}, Ljava/lang/ref/Reference;->get()Ljava/lang/Object;

    .line 6
    .line 7
    .line 8
    move-result-object p0

    .line 9
    check-cast p0, Landroid/app/Activity;

    .line 10
    .line 11
    return-object p0

    .line 12
    :cond_b
    const/4 p0, 0x0

    .line 13
    return-object p0
.end method

.method public final isCurrentHostActivity(Landroid/app/Activity;)Z
    .registers 2

    .line 1
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 2
    .line 3
    .line 4
    sget-object p0, Ltv/twitch/android/feature/discovery/feed/rn/runtime/TwitchRNHost;->resumedActivityRef:Ljava/lang/ref/WeakReference;

    .line 5
    .line 6
    if-eqz p0, :cond_e

    .line 7
    .line 8
    invoke-virtual {p0}, Ljava/lang/ref/Reference;->get()Ljava/lang/Object;

    .line 9
    .line 10
    .line 11
    move-result-object p0

    .line 12
    check-cast p0, Landroid/app/Activity;

    .line 13
    .line 14
    goto :goto_f

    .line 15
    :cond_e
    const/4 p0, 0x0

    .line 16
    :goto_f
    if-ne p0, p1, :cond_13

    .line 17
    .line 18
    const/4 p0, 0x1

    .line 19
    return p0

    .line 20
    :cond_13
    const/4 p0, 0x0

    .line 21
    return p0
.end method

.method public final isRuntimeLanguageStale(Ljava/lang/String;)Z
    .registers 2

    .line 1
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 2
    .line 3
    .line 4
    sget-object p0, Ltv/twitch/android/feature/discovery/feed/rn/runtime/TwitchRNHost;->runtimeLanguage:Ljava/lang/String;

    .line 5
    .line 6
    if-nez p0, :cond_9

    .line 7
    .line 8
    const/4 p0, 0x0

    .line 9
    return p0

    .line 10
    :cond_9
    invoke-virtual {p0, p1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    .line 11
    .line 12
    .line 13
    move-result p0

    .line 14
    xor-int/lit8 p0, p0, 0x1

    .line 15
    .line 16
    return p0
.end method

.method public final markResumed(Landroid/app/Activity;)V
    .registers 2

    .line 1
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 2
    .line 3
    .line 4
    new-instance p0, Ljava/lang/ref/WeakReference;

    .line 5
    .line 6
    invoke-direct {p0, p1}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    .line 7
    .line 8
    .line 9
    sput-object p0, Ltv/twitch/android/feature/discovery/feed/rn/runtime/TwitchRNHost;->resumedActivityRef:Ljava/lang/ref/WeakReference;

    .line 10
    .line 11
    return-void
.end method

.method public final markRuntimeLanguage(Ljava/lang/String;)V
    .registers 2

    .line 1
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 2
    .line 3
    .line 4
    sput-object p1, Ltv/twitch/android/feature/discovery/feed/rn/runtime/TwitchRNHost;->runtimeLanguage:Ljava/lang/String;

    .line 5
    .line 6
    return-void
.end method

.method public final pauseHost(Landroidx/fragment/app/r;)V
    .registers 4

    .line 1
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 2
    .line 3
    .line 4
    sget-object p0, Ltv/twitch/android/feature/discovery/feed/rn/runtime/TwitchRNHost;->hostPause:Ltv/twitch/android/feature/discovery/feed/rn/runtime/RNDeferredHostPause;

    .line 5
    .line 6
    new-instance v0, Lz58;

    .line 7
    .line 8
    const/4 v1, 0x1

    .line 9
    invoke-direct {v0, p1, v1}, Lz58;-><init>(Landroidx/fragment/app/r;I)V

    .line 10
    .line 11
    .line 12
    invoke-virtual {p0, v0}, Ltv/twitch/android/feature/discovery/feed/rn/runtime/RNDeferredHostPause;->pauseOrDefer(Lpqi;)V

    .line 13
    .line 14
    .line 15
    return-void
.end method

.method public final prewarm(Landroid/content/Context;)Z
    .registers 4

    .line 1
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 2
    .line 3
    .line 4
    new-instance v0, Lsf30;

    .line 5
    .line 6
    const/16 v1, 0x16

    .line 7
    .line 8
    invoke-direct {v0, v1}, Lsf30;-><init>(I)V

    .line 9
    .line 10
    .line 11
    new-instance v1, Ltv/twitch/android/feature/discovery/feed/rn/runtime/TwitchRNHost$prewarm$2;

    .line 12
    .line 13
    invoke-direct {v1, p0}, Ltv/twitch/android/feature/discovery/feed/rn/runtime/TwitchRNHost$prewarm$2;-><init>(Ljava/lang/Object;)V

    .line 14
    .line 15
    .line 16
    invoke-virtual {p0, p1, v0, v1}, Ltv/twitch/android/feature/discovery/feed/rn/runtime/TwitchRNHost;->prewarm$feature_discovery_feed_rn_release(Landroid/content/Context;Lpqi;Lkotlin/jvm/functions/Function1;)Z

    .line 17
    .line 18
    .line 19
    move-result p0

    .line 20
    return p0
.end method

.method public final prewarm$feature_discovery_feed_rn_release(Landroid/content/Context;Lpqi;Lkotlin/jvm/functions/Function1;)Z
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Lpqi;",
            "Lkotlin/jvm/functions/Function1;",
            ")Z"
        }
    .end annotation

    .line 1
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 2
    .line 3
    .line 4
    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 5
    .line 6
    .line 7
    invoke-virtual {p3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 8
    .line 9
    .line 10
    invoke-interface {p3, p1}, Lkotlin/jvm/functions/Function1;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    .line 11
    .line 12
    .line 13
    move-result-object p0

    .line 14
    check-cast p0, Lqgw;

    .line 15
    .line 16
    if-nez p0, :cond_13

    .line 17
    .line 18
    const/4 p0, 0x0

    .line 19
    return p0

    .line 20
    :cond_13
    invoke-interface {p2}, Lpqi;->invoke()Ljava/lang/Object;

    .line 21
    .line 22
    .line 23
    invoke-interface {p0}, Lqgw;->start()Lcom/facebook/react/interfaces/TaskInterface;

    .line 24
    .line 25
    .line 26
    const/4 p0, 0x1

    .line 27
    return p0
.end method

.method public final reactHost(Landroid/content/Context;)Lqgw;
    .registers 6

    .line 1
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 2
    .line 3
    .line 4
    sget-object v0, Ltv/twitch/android/feature/discovery/feed/rn/runtime/TwitchRNHost;->cachedReactHost:Lqgw;

    .line 5
    .line 6
    if-eqz v0, :cond_8

    .line 7
    .line 8
    return-object v0

    .line 9
    :cond_8
    monitor-enter p0

    .line 10
    :try_start_9
    sget-object v0, Ltv/twitch/android/feature/discovery/feed/rn/runtime/TwitchRNHost;->cachedReactHost:Lqgw;
    :try_end_b
    .catchall {:try_start_9 .. :try_end_b} :catchall_68

    .line 11
    .line 12
    if-eqz v0, :cond_f

    .line 13
    .line 14
    monitor-exit p0

    .line 15
    return-object v0

    .line 16
    :cond_f
    :try_start_f
    invoke-virtual {p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    .line 17
    .line 18
    .line 19
    move-result-object p1

    .line 20
    sget-object v0, Ltv/twitch/android/feature/discovery/feed/rn/runtime/TwitchRNHost;->INSTANCE:Ltv/twitch/android/feature/discovery/feed/rn/runtime/TwitchRNHost;

    .line 21
    .line 22
    new-instance v1, Lmxf;

    .line 23
    .line 24
    const/16 v2, 0x8

    .line 25
    .line 26
    invoke-direct {v1, p1, v2}, Lmxf;-><init>(Landroid/content/Context;I)V

    .line 27
    .line 28
    .line 29
    invoke-virtual {v0, v1}, Ltv/twitch/android/feature/discovery/feed/rn/runtime/TwitchRNHost;->freezeSourceSelection$feature_discovery_feed_rn_release(Lpqi;)Ltv/twitch/android/feature/discovery/feed/rn/runtime/RNSourceSelection;

    .line 30
    .line 31
    .line 32
    move-result-object v1

    .line 33
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 34
    .line 35
    .line 36
    invoke-direct {v0, p1}, Ltv/twitch/android/feature/discovery/feed/rn/runtime/TwitchRNHost;->ensureSoLoaderInitialized(Landroid/content/Context;)V

    .line 37
    .line 38
    .line 39
    sget-object v2, Ltv/twitch/android/feature/discovery/feed/rn/runtime/TwilightCookieSanitizer;->INSTANCE:Ltv/twitch/android/feature/discovery/feed/rn/runtime/TwilightCookieSanitizer;

    .line 40
    .line 41
    invoke-virtual {v2, p1}, Ltv/twitch/android/feature/discovery/feed/rn/runtime/TwilightCookieSanitizer;->sanitize(Landroid/content/Context;)V

    .line 42
    .line 43
    .line 44
    sget-object v2, Lcom/twitchrn/player/TwitchVideoAdViewRegistry;->INSTANCE:Lcom/twitchrn/player/TwitchVideoAdViewRegistry;

    .line 45
    .line 46
    new-instance v3, Ltv/twitch/android/feature/discovery/feed/rn/runtime/TwitchRNVideoAdProvider;

    .line 47
    .line 48
    invoke-direct {v3, p1}, Ltv/twitch/android/feature/discovery/feed/rn/runtime/TwitchRNVideoAdProvider;-><init>(Landroid/content/Context;)V

    .line 49
    .line 50
    .line 51
    invoke-virtual {v2, v3}, Lcom/twitchrn/player/TwitchVideoAdViewRegistry;->setProvider(Lcom/twitchrn/player/TwitchVideoAdView$Provider;)V

    .line 52
    .line 53
    .line 54
    new-instance v2, Lcom/facebook/react/PackageList;

    .line 55
    .line 56
    move-object v3, p1

    .line 57
    check-cast v3, Landroid/app/Application;

    .line 58
    .line 59
    invoke-direct {v2, v3}, Lcom/facebook/react/PackageList;-><init>(Landroid/app/Application;)V

    .line 60
    .line 61
    .line 62
    invoke-virtual {v2}, Lcom/facebook/react/PackageList;->getPackages()Ljava/util/ArrayList;

    .line 63
    .line 64
    .line 65
    move-result-object v2

    .line 66
    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 67
    .line 68
    .line 69
    new-instance v3, Ltv/twitch/android/feature/discovery/feed/rn/runtime/TwitchRNHostModulesPackage;

    .line 70
    .line 71
    invoke-direct {v3}, Ltv/twitch/android/feature/discovery/feed/rn/runtime/TwitchRNHostModulesPackage;-><init>()V

    .line 72
    .line 73
    .line 74
    invoke-static {v2, v3}, Lup8;->T0(Ljava/util/Collection;Ljava/lang/Object;)Ljava/util/ArrayList;

    .line 75
    .line 76
    .line 77
    move-result-object v2

    .line 78
    sget-object v3, Ltv/twitch/android/feature/discovery/feed/rn/runtime/TwitchRNHost;->reactHostFactory:Ltv/twitch/android/feature/discovery/feed/rn/runtime/RNReactHostFactory;

    .line 79
    .line 80
    invoke-virtual {v3, p1, v2, v1}, Ltv/twitch/android/feature/discovery/feed/rn/runtime/RNReactHostFactory;->create(Landroid/content/Context;Ljava/util/List;Ltv/twitch/android/feature/discovery/feed/rn/runtime/RNSourceSelection;)Lqgw;

    .line 81
    .line 82
    .line 83
    move-result-object v1

    .line 84
    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    .line 85
    .line 86
    .line 87
    move-result-object v2

    .line 88
    invoke-virtual {v2}, Ljava/util/Locale;->getLanguage()Ljava/lang/String;

    .line 89
    .line 90
    .line 91
    move-result-object v2

    .line 92
    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 93
    .line 94
    .line 95
    invoke-virtual {v0, v2}, Ltv/twitch/android/feature/discovery/feed/rn/runtime/TwitchRNHost;->markRuntimeLanguage(Ljava/lang/String;)V

    .line 96
    .line 97
    .line 98
    invoke-direct {v0, p1, v1}, Ltv/twitch/android/feature/discovery/feed/rn/runtime/TwitchRNHost;->reloadOnLanguageChange(Landroid/content/Context;Lqgw;)V

    .line 99
    .line 100
    .line 101
    sput-object v1, Ltv/twitch/android/feature/discovery/feed/rn/runtime/TwitchRNHost;->cachedReactHost:Lqgw;
    :try_end_66
    .catchall {:try_start_f .. :try_end_66} :catchall_68

    .line 102
    .line 103
    monitor-exit p0

    .line 104
    return-object v1

    .line 105
    :catchall_68
    move-exception p1

    .line 106
    monitor-exit p0

    .line 107
    throw p1
.end method

.method public final releasePauseDeferral(Ltv/twitch/android/feature/discovery/feed/rn/runtime/RNDeferredHostPause$DeferPolicy;)V
    .registers 2

    .line 1
    if-eqz p1, :cond_7

    .line 2
    .line 3
    sget-object p0, Ltv/twitch/android/feature/discovery/feed/rn/runtime/TwitchRNHost;->hostPause:Ltv/twitch/android/feature/discovery/feed/rn/runtime/RNDeferredHostPause;

    .line 4
    .line 5
    invoke-virtual {p0, p1}, Ltv/twitch/android/feature/discovery/feed/rn/runtime/RNDeferredHostPause;->clearDeferPolicy(Ltv/twitch/android/feature/discovery/feed/rn/runtime/RNDeferredHostPause$DeferPolicy;)V

    .line 6
    .line 7
    .line 8
    :cond_7
    sget-object p0, Ltv/twitch/android/feature/discovery/feed/rn/runtime/TwitchRNHost;->hostPause:Ltv/twitch/android/feature/discovery/feed/rn/runtime/RNDeferredHostPause;

    .line 9
    .line 10
    invoke-virtual {p0}, Ltv/twitch/android/feature/discovery/feed/rn/runtime/RNDeferredHostPause;->runDeferred()V

    .line 11
    .line 12
    .line 13
    return-void
.end method

.method public final resetSourceSelectionForTesting$feature_discovery_feed_rn_release()V
    .registers 1

    .line 1
    const/4 p0, 0x0

    .line 2
    sput-object p0, Ltv/twitch/android/feature/discovery/feed/rn/runtime/TwitchRNHost;->effectiveSourceSelection:Ltv/twitch/android/feature/discovery/feed/rn/runtime/RNSourceSelection;

    .line 3
    .line 4
    return-void
.end method

.method public final resumeHost(Landroid/app/Activity;Lc6d;)V
    .registers 4

    .line 1
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 2
    .line 3
    .line 4
    sget-object v0, Ltv/twitch/android/feature/discovery/feed/rn/runtime/TwitchRNHost;->hostPause:Ltv/twitch/android/feature/discovery/feed/rn/runtime/RNDeferredHostPause;

    .line 5
    .line 6
    invoke-virtual {v0}, Ltv/twitch/android/feature/discovery/feed/rn/runtime/RNDeferredHostPause;->discardDeferred()V

    .line 7
    .line 8
    .line 9
    sget-object v0, Ltv/twitch/android/feature/discovery/feed/rn/runtime/TwitchRNHost;->cachedReactHost:Lqgw;

    .line 10
    .line 11
    if-nez v0, :cond_d

    .line 12
    .line 13
    return-void

    .line 14
    :cond_d
    invoke-virtual {p0, p1}, Ltv/twitch/android/feature/discovery/feed/rn/runtime/TwitchRNHost;->markResumed(Landroid/app/Activity;)V

    .line 15
    .line 16
    .line 17
    if-eqz p2, :cond_16

    .line 18
    .line 19
    invoke-interface {v0, p1, p2}, Lqgw;->onHostResume(Landroid/app/Activity;Lc6d;)V

    .line 20
    .line 21
    .line 22
    return-void

    .line 23
    :cond_16
    invoke-interface {v0, p1}, Lqgw;->onHostResume(Landroid/app/Activity;)V

    .line 24
    .line 25
    .line 26
    return-void
.end method

.method public final setPauseDeferPolicy(Ltv/twitch/android/feature/discovery/feed/rn/runtime/RNDeferredHostPause$DeferPolicy;)V
    .registers 2

    .line 1
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 2
    .line 3
    .line 4
    sget-object p0, Ltv/twitch/android/feature/discovery/feed/rn/runtime/TwitchRNHost;->hostPause:Ltv/twitch/android/feature/discovery/feed/rn/runtime/RNDeferredHostPause;

    .line 5
    .line 6
    invoke-virtual {p0, p1}, Ltv/twitch/android/feature/discovery/feed/rn/runtime/RNDeferredHostPause;->setDeferPolicy(Ltv/twitch/android/feature/discovery/feed/rn/runtime/RNDeferredHostPause$DeferPolicy;)V

    .line 7
    .line 8
    .line 9
    return-void
.end method
