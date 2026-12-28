.class public final Ltv/twitch/android/feature/discovery/feed/rn/runtime/TwitchRNHost;
.super Ljava/lang/Object;
.source "r8-map-id-e4637a39daebb90423aaab692357b3e7385f54501662202187b5e80bd61e2608"

# interfaces
.implements Ltv/twitch/android/feature/discovery/feed/rn/runtime/ITwitchRNHost;


# annotations
.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u00ae\u0001\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0002\n\u0002\u0008\u0003\n\u0002\u0010\u000b\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0002\u0008\u0004\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0007\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0002\u0008\r\n\u0002\u0018\u0002\n\u0002\u0008\u0004\n\u0002\u0010\u000e\n\u0002\u0008\u000b\n\u0002\u0018\u0002\n\u0002\u0008\u0004\n\u0002\u0018\u0002\n\u0002\u0008\u0006\n\u0002\u0018\u0002\n\u0002\u0008\t\n\u0002\u0018\u0002\n\u0002\u0008\u0006\n\u0002\u0018\u0002\n\u0002\u0008\u001b\n\u0002\u0010\u0000\n\u0002\u0008\u0006\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0008\n\u0002\u0018\u0002\n\u0002\u0008\t\u0008\u00c1\u0002\u0018\u00002\u00020\u0001B\t\u0008\u0002\u00a2\u0006\u0004\u0008\u0002\u0010\u0003J\u0017\u0010\t\u001a\u00020\u00062\u0006\u0010\u0005\u001a\u00020\u0004H\u0001\u00a2\u0006\u0004\u0008\u0007\u0010\u0008J\u0017\u0010\r\u001a\u00020\n2\u0006\u0010\u0005\u001a\u00020\u0004H\u0001\u00a2\u0006\u0004\u0008\u000b\u0010\u000cJ\u0017\u0010\u0012\u001a\u00020\n2\u0006\u0010\u000f\u001a\u00020\u000eH\u0001\u00a2\u0006\u0004\u0008\u0010\u0010\u0011J\u0017\u0010\u0014\u001a\u00020\u00062\u0006\u0010\u0005\u001a\u00020\u0013H\u0016\u00a2\u0006\u0004\u0008\u0014\u0010\u0015J1\u0010\u0014\u001a\u00020\u00062\u0006\u0010\u0005\u001a\u00020\u00132\u0006\u0010\u0012\u001a\u00020\n2\u0006\u0010\u0017\u001a\u00020\u00162\u0008\u0010\u0019\u001a\u0004\u0018\u00010\u0018H\u0001\u00a2\u0006\u0004\u0008\u001a\u0010\u001bJ\u0017\u0010\u001f\u001a\u00020\u00062\u0006\u0010\u001c\u001a\u00020\nH\u0001\u00a2\u0006\u0004\u0008\u001d\u0010\u001eJM\u0010\u001f\u001a\u00020\u00062\u0006\u0010\u001c\u001a\u00020\n2\u0008\u0010\u0019\u001a\u0004\u0018\u00010\u00182\u0006\u0010\u0017\u001a\u00020\u00162\u000e\u0010!\u001a\n\u0012\u0006\u0012\u0004\u0018\u00010\u00040 2\u0012\u0010#\u001a\u000e\u0012\u0004\u0012\u00020\u0004\u0012\u0004\u0012\u00020\u00060\"H\u0001\u00a2\u0006\u0004\u0008\u001d\u0010$J!\u0010\'\u001a\u00020\u00062\u0006\u0010\u0005\u001a\u00020\u00042\u0008\u0010&\u001a\u0004\u0018\u00010%H\u0016\u00a2\u0006\u0004\u0008\'\u0010(JS\u0010\'\u001a\u00020\u00062\u0006\u0010\u0005\u001a\u00020\u00042\u0008\u0010&\u001a\u0004\u0018\u00010%2\u0008\u0010\u0019\u001a\u0004\u0018\u00010\u00182\u000c\u0010)\u001a\u0008\u0012\u0004\u0012\u00020\u00060 2\u0008\u0008\u0002\u0010\u0012\u001a\u00020\n2\u000e\u0008\u0002\u0010*\u001a\u0008\u0012\u0004\u0012\u00020\u00060 H\u0001\u00a2\u0006\u0004\u0008+\u0010,J\u001f\u0010.\u001a\u00020\u00062\u0006\u0010\u0005\u001a\u00020\u00042\u0006\u0010-\u001a\u00020%H\u0016\u00a2\u0006\u0004\u0008.\u0010(J\u0017\u0010/\u001a\u00020\u00062\u0006\u0010-\u001a\u00020%H\u0016\u00a2\u0006\u0004\u0008/\u00100J)\u0010.\u001a\u00020\u00062\u0006\u0010\u0005\u001a\u00020\u00042\u0006\u0010-\u001a\u00020%2\u0008\u0010\u0019\u001a\u0004\u0018\u00010\u0018H\u0001\u00a2\u0006\u0004\u00081\u00102J\u0017\u00105\u001a\u00020\u00062\u0006\u00104\u001a\u000203H\u0016\u00a2\u0006\u0004\u00085\u00106J\u0019\u00107\u001a\u00020\u00062\u0008\u00104\u001a\u0004\u0018\u000103H\u0016\u00a2\u0006\u0004\u00087\u00106J\u0017\u0010<\u001a\u00020\u00062\u0006\u00109\u001a\u000208H\u0000\u00a2\u0006\u0004\u0008:\u0010;J\u0017\u0010?\u001a\u00020\n2\u0006\u00109\u001a\u000208H\u0000\u00a2\u0006\u0004\u0008=\u0010>J\u000f\u0010@\u001a\u0004\u0018\u00010\u0018\u00a2\u0006\u0004\u0008@\u0010AJ\u0019\u0010B\u001a\u0004\u0018\u00010\u00182\u0006\u0010\u000f\u001a\u00020\u000eH\u0016\u00a2\u0006\u0004\u0008B\u0010CJ/\u0010B\u001a\u0004\u0018\u00010\u00182\u000c\u0010E\u001a\u0008\u0012\u0004\u0012\u00020D0 2\u000e\u0010F\u001a\n\u0012\u0006\u0012\u0004\u0018\u00010\u00180 H\u0001\u00a2\u0006\u0004\u0008G\u0010HJ\u0017\u0010M\u001a\u00020D2\u0006\u0010J\u001a\u00020IH\u0001\u00a2\u0006\u0004\u0008K\u0010LJ\u000f\u0010O\u001a\u00020\u0006H\u0001\u00a2\u0006\u0004\u0008N\u0010\u0003JA\u0010U\u001a\u00020\u00062\u0006\u0010\u0012\u001a\u00020\n2\u000e\u0010Q\u001a\n\u0012\u0006\u0012\u0004\u0018\u00010P0 2\u0018\u0010R\u001a\u0014\u0012\n\u0012\u0008\u0012\u0004\u0012\u00020\u00060 \u0012\u0004\u0012\u00020\u00060\"H\u0001\u00a2\u0006\u0004\u0008S\u0010TJ\u0017\u0010V\u001a\u00020\n2\u0006\u0010\u000f\u001a\u00020\u000eH\u0016\u00a2\u0006\u0004\u0008V\u0010\u0011J;\u0010V\u001a\u00020\n2\u0006\u0010\u000f\u001a\u00020\u000e2\u000c\u0010W\u001a\u0008\u0012\u0004\u0012\u00020\u00060 2\u0014\u0010F\u001a\u0010\u0012\u0004\u0012\u00020\u000e\u0012\u0006\u0012\u0004\u0018\u00010\u00180\"H\u0001\u00a2\u0006\u0004\u0008X\u0010YJ\u001d\u0010^\u001a\u00020Z2\u000c\u0010[\u001a\u0008\u0012\u0004\u0012\u00020Z0 H\u0001\u00a2\u0006\u0004\u0008\\\u0010]J\u000f\u0010`\u001a\u00020\u0006H\u0001\u00a2\u0006\u0004\u0008_\u0010\u0003J/\u0010e\u001a\u00020\u00062\u0008\u0010\u0019\u001a\u0004\u0018\u00010\u00182\u0008\u0010b\u001a\u0004\u0018\u00010a2\n\u0008\u0002\u0010\u0012\u001a\u0004\u0018\u00010\nH\u0001\u00a2\u0006\u0004\u0008c\u0010dJ#\u0010i\u001a\u00020\u00062\u0012\u0010f\u001a\u000e\u0012\u0004\u0012\u000208\u0012\u0004\u0012\u00020\u00060\"H\u0001\u00a2\u0006\u0004\u0008g\u0010hJ\u0017\u0010j\u001a\u00020\n2\u0006\u0010\u000f\u001a\u00020\u000eH\u0002\u00a2\u0006\u0004\u0008j\u0010\u0011J\u0011\u0010k\u001a\u0004\u0018\u00010\u0004H\u0002\u00a2\u0006\u0004\u0008k\u0010lJ\u0017\u0010*\u001a\u00020\u00062\u0006\u0010m\u001a\u00020\u000eH\u0002\u00a2\u0006\u0004\u0008*\u0010nJ\u0017\u0010o\u001a\u00020\u00062\u0006\u0010-\u001a\u00020%H\u0002\u00a2\u0006\u0004\u0008o\u00100J-\u0010p\u001a\u00020\u00062\u0006\u0010\u0019\u001a\u00020\u00182\u0006\u0010\u0005\u001a\u00020\u00042\u000c\u0010)\u001a\u0008\u0012\u0004\u0012\u00020\u00060 H\u0002\u00a2\u0006\u0004\u0008p\u0010qJ\u0017\u0010r\u001a\u00020\u00062\u0006\u0010m\u001a\u00020\u000eH\u0002\u00a2\u0006\u0004\u0008r\u0010nJ\u001f\u0010s\u001a\u00020\u00062\u0006\u0010\u000f\u001a\u00020\u000e2\u0006\u0010\u0019\u001a\u00020\u0018H\u0002\u00a2\u0006\u0004\u0008s\u0010tJ\u0019\u0010u\u001a\u0004\u0018\u00010\u00182\u0006\u0010\u000f\u001a\u00020\u000eH\u0002\u00a2\u0006\u0004\u0008u\u0010CJ\u0017\u0010U\u001a\u00020\u00062\u0006\u0010v\u001a\u00020\u000eH\u0002\u00a2\u0006\u0004\u0008U\u0010nJ\u000f\u0010w\u001a\u00020\u0006H\u0002\u00a2\u0006\u0004\u0008w\u0010\u0003J\u0017\u0010x\u001a\u00020\u00062\u0006\u0010\u000f\u001a\u00020\u000eH\u0002\u00a2\u0006\u0004\u0008x\u0010nR\u0016\u0010y\u001a\u00020\n8\u0002@\u0002X\u0082\u000e\u00a2\u0006\u0006\n\u0004\u0008y\u0010zR\u0018\u0010{\u001a\u0004\u0018\u00010\u00188\u0002@\u0002X\u0082\u000e\u00a2\u0006\u0006\n\u0004\u0008{\u0010|R\u0014\u0010~\u001a\u00020}8\u0002X\u0082\u0004\u00a2\u0006\u0006\n\u0004\u0008~\u0010\u007fR\u001b\u0010\u0080\u0001\u001a\u0004\u0018\u00010D8\u0002@\u0002X\u0083\u000e\u00a2\u0006\u0008\n\u0006\u0008\u0080\u0001\u0010\u0081\u0001R\u001b\u0010\u0082\u0001\u001a\u0004\u0018\u00010Z8\u0002@\u0002X\u0082\u000e\u00a2\u0006\u0008\n\u0006\u0008\u0082\u0001\u0010\u0083\u0001R\u0018\u0010\u0085\u0001\u001a\u00030\u0084\u00018\u0002X\u0082\u0004\u00a2\u0006\u0008\n\u0006\u0008\u0085\u0001\u0010\u0086\u0001R\"\u0010\u0088\u0001\u001a\u000b\u0012\u0004\u0012\u00020\u0004\u0018\u00010\u0087\u00018\u0002@\u0002X\u0082\u000e\u00a2\u0006\u0008\n\u0006\u0008\u0088\u0001\u0010\u0089\u0001R\u0015\u0010\u0017\u001a\u00020\u00168\u0002X\u0082\u0004\u00a2\u0006\u0007\n\u0005\u0008\u0017\u0010\u008a\u0001R\u001b\u0010\u008b\u0001\u001a\u0004\u0018\u00010\n8\u0002@\u0002X\u0082\u000e\u00a2\u0006\u0008\n\u0006\u0008\u008b\u0001\u0010\u008c\u0001R\"\u0010\u008d\u0001\u001a\u000b\u0012\u0004\u0012\u00020%\u0018\u00010\u0087\u00018\u0002@\u0002X\u0082\u000e\u00a2\u0006\u0008\n\u0006\u0008\u008d\u0001\u0010\u0089\u0001R\u0017\u0010\u008e\u0001\u001a\u00020%8\u0002X\u0082\u0004\u00a2\u0006\u0008\n\u0006\u0008\u008e\u0001\u0010\u008f\u0001R$\u0010\u0091\u0001\u001a\u000f\u0012\u0004\u0012\u00020%\u0012\u0004\u0012\u00020%0\u0090\u00018\u0002X\u0082\u0004\u00a2\u0006\u0008\n\u0006\u0008\u0091\u0001\u0010\u0092\u0001R\u001b\u0010\u0093\u0001\u001a\u0004\u0018\u0001088\u0002@\u0002X\u0082\u000e\u00a2\u0006\u0008\n\u0006\u0008\u0093\u0001\u0010\u0094\u0001R\u001b\u0010\u0095\u0001\u001a\u0004\u0018\u00010a8\u0002@\u0002X\u0082\u000e\u00a2\u0006\u0008\n\u0006\u0008\u0095\u0001\u0010\u0096\u0001R\u0018\u0010\u0098\u0001\u001a\u0004\u0018\u00010\u00048VX\u0096\u0004\u00a2\u0006\u0007\u001a\u0005\u0008\u0097\u0001\u0010l\u00a8\u0006\u0099\u0001"
    }
    d2 = {
        "Ltv/twitch/android/feature/discovery/feed/rn/runtime/TwitchRNHost;",
        "Ltv/twitch/android/feature/discovery/feed/rn/runtime/ITwitchRNHost;",
        "<init>",
        "()V",
        "Landroid/app/Activity;",
        "activity",
        "",
        "markResumed$feature_discovery_feed_rn_release",
        "(Landroid/app/Activity;)V",
        "markResumed",
        "",
        "isCurrentHostActivity$feature_discovery_feed_rn_release",
        "(Landroid/app/Activity;)Z",
        "isCurrentHostActivity",
        "Landroid/content/Context;",
        "context",
        "observerOwnsLifecycle$feature_discovery_feed_rn_release",
        "(Landroid/content/Context;)Z",
        "observerOwnsLifecycle",
        "Landroidx/fragment/app/s;",
        "pauseHost",
        "(Landroidx/fragment/app/s;)V",
        "Ltv/twitch/android/feature/discovery/feed/rn/runtime/RNDeferredHostPause;",
        "hostPause",
        "Lrrv;",
        "host",
        "pauseHost$feature_discovery_feed_rn_release",
        "(Landroidx/fragment/app/s;ZLtv/twitch/android/feature/discovery/feed/rn/runtime/RNDeferredHostPause;Lrrv;)V",
        "foreground",
        "setForegrounded$feature_discovery_feed_rn_release",
        "(Z)V",
        "setForegrounded",
        "Lkotlin/Function0;",
        "hostOwner",
        "Lkotlin/Function1;",
        "resume",
        "(ZLrrv;Ltv/twitch/android/feature/discovery/feed/rn/runtime/RNDeferredHostPause;Lc6i;Lkotlin/jvm/functions/Function1;)V",
        "Lorc;",
        "defaultBackHandler",
        "resumeHost",
        "(Landroid/app/Activity;Lorc;)V",
        "reportRepair",
        "publishSurfaceResume",
        "resumeHost$feature_discovery_feed_rn_release",
        "(Landroid/app/Activity;Lorc;Lrrv;Lc6i;ZLc6i;)V",
        "owner",
        "claimBackHandler",
        "releaseBackHandler",
        "(Lorc;)V",
        "claimBackHandler$feature_discovery_feed_rn_release",
        "(Landroid/app/Activity;Lorc;Lrrv;)V",
        "Ltv/twitch/android/feature/discovery/feed/rn/runtime/RNDeferredHostPause$DeferPolicy;",
        "policy",
        "setPauseDeferPolicy",
        "(Ltv/twitch/android/feature/discovery/feed/rn/runtime/RNDeferredHostPause$DeferPolicy;)V",
        "releasePauseDeferral",
        "",
        "language",
        "markRuntimeLanguage$feature_discovery_feed_rn_release",
        "(Ljava/lang/String;)V",
        "markRuntimeLanguage",
        "isRuntimeLanguageStale$feature_discovery_feed_rn_release",
        "(Ljava/lang/String;)Z",
        "isRuntimeLanguageStale",
        "currentReactHost",
        "()Lrrv;",
        "reactHost",
        "(Landroid/content/Context;)Lrrv;",
        "Ljava/lang/Thread;",
        "startCookieSanitize",
        "obtainHost",
        "reactHost$feature_discovery_feed_rn_release",
        "(Lc6i;Lc6i;)Lrrv;",
        "Ljava/lang/Runnable;",
        "sanitize",
        "startCookieSanitizeOnce$feature_discovery_feed_rn_release",
        "(Ljava/lang/Runnable;)Ljava/lang/Thread;",
        "startCookieSanitizeOnce",
        "resetCookieSanitizeForTesting$feature_discovery_feed_rn_release",
        "resetCookieSanitizeForTesting",
        "Lrdn;",
        "processOwner",
        "post",
        "installForegroundObserver$feature_discovery_feed_rn_release",
        "(ZLc6i;Lkotlin/jvm/functions/Function1;)V",
        "installForegroundObserver",
        "prewarm",
        "recordHostStart",
        "prewarm$feature_discovery_feed_rn_release",
        "(Landroid/content/Context;Lc6i;Lkotlin/jvm/functions/Function1;)Z",
        "Ltv/twitch/android/feature/discovery/feed/rn/runtime/RNSourceSelection;",
        "resolve",
        "freezeSourceSelection$feature_discovery_feed_rn_release",
        "(Lc6i;)Ltv/twitch/android/feature/discovery/feed/rn/runtime/RNSourceSelection;",
        "freezeSourceSelection",
        "resetSourceSelectionForTesting$feature_discovery_feed_rn_release",
        "resetSourceSelectionForTesting",
        "Ltv/twitch/android/feature/discovery/feed/rn/runtime/RNHostForegroundObserver;",
        "observer",
        "installHostWiringForTesting$feature_discovery_feed_rn_release",
        "(Lrrv;Ltv/twitch/android/feature/discovery/feed/rn/runtime/RNHostForegroundObserver;Ljava/lang/Boolean;)V",
        "installHostWiringForTesting",
        "reportFlagsReadBeforeOverride",
        "overrideReactNativeFeatureFlags$feature_discovery_feed_rn_release",
        "(Lkotlin/jvm/functions/Function1;)V",
        "overrideReactNativeFeatureFlags",
        "resolveObserverOwnsLifecycle",
        "hostOwnerOrNull",
        "()Landroid/app/Activity;",
        "applicationContext",
        "(Landroid/content/Context;)V",
        "recordDisplacedBackHandler",
        "repairContextActivity",
        "(Lrrv;Landroid/app/Activity;Lc6i;)V",
        "reportContextActivityRepaired",
        "reloadOnLanguageChange",
        "(Landroid/content/Context;Lrrv;)V",
        "buildOrGetReactHost",
        "appContext",
        "returnPauseOwnershipToFragments",
        "ensureSoLoaderInitialized",
        "soLoaderInitialized",
        "Z",
        "cachedReactHost",
        "Lrrv;",
        "",
        "cookieSanitizeLock",
        "Ljava/lang/Object;",
        "cookieSanitize",
        "Ljava/lang/Thread;",
        "effectiveSourceSelection",
        "Ltv/twitch/android/feature/discovery/feed/rn/runtime/RNSourceSelection;",
        "Ltv/twitch/android/feature/discovery/feed/rn/runtime/RNReactHostFactory;",
        "reactHostFactory",
        "Ltv/twitch/android/feature/discovery/feed/rn/runtime/RNReactHostFactory;",
        "Ljava/lang/ref/WeakReference;",
        "resumedActivityRef",
        "Ljava/lang/ref/WeakReference;",
        "Ltv/twitch/android/feature/discovery/feed/rn/runtime/RNDeferredHostPause;",
        "observerOwnsLifecycleCached",
        "Ljava/lang/Boolean;",
        "backTargetRef",
        "forwardingBackHandler",
        "Lorc;",
        "Ljava/util/WeakHashMap;",
        "displacedBackHandlers",
        "Ljava/util/WeakHashMap;",
        "runtimeLanguage",
        "Ljava/lang/String;",
        "foregroundObserver",
        "Ltv/twitch/android/feature/discovery/feed/rn/runtime/RNHostForegroundObserver;",
        "getResumedActivity",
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

.field private static volatile backTargetRef:Ljava/lang/ref/WeakReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ref/WeakReference<",
            "Lorc;",
            ">;"
        }
    .end annotation
.end field

.field private static volatile cachedReactHost:Lrrv;

.field private static cookieSanitize:Ljava/lang/Thread;

.field private static final cookieSanitizeLock:Ljava/lang/Object;

.field private static final displacedBackHandlers:Ljava/util/WeakHashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/WeakHashMap<",
            "Lorc;",
            "Lorc;",
            ">;"
        }
    .end annotation
.end field

.field private static volatile effectiveSourceSelection:Ltv/twitch/android/feature/discovery/feed/rn/runtime/RNSourceSelection;

.field private static volatile foregroundObserver:Ltv/twitch/android/feature/discovery/feed/rn/runtime/RNHostForegroundObserver;

.field private static final forwardingBackHandler:Lorc;

.field private static final hostPause:Ltv/twitch/android/feature/discovery/feed/rn/runtime/RNDeferredHostPause;

.field private static volatile observerOwnsLifecycleCached:Ljava/lang/Boolean;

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
    .registers 8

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
    new-instance v0, Ljava/lang/Object;

    .line 9
    .line 10
    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    .line 11
    .line 12
    .line 13
    sput-object v0, Ltv/twitch/android/feature/discovery/feed/rn/runtime/TwitchRNHost;->cookieSanitizeLock:Ljava/lang/Object;

    .line 14
    .line 15
    new-instance v1, Ltv/twitch/android/feature/discovery/feed/rn/runtime/RNReactHostFactory;

    .line 16
    .line 17
    const/16 v6, 0xf

    .line 18
    .line 19
    const/4 v7, 0x0

    .line 20
    const/4 v2, 0x0

    .line 21
    const/4 v3, 0x0

    .line 22
    const/4 v4, 0x0

    .line 23
    const/4 v5, 0x0

    .line 24
    invoke-direct/range {v1 .. v7}, Ltv/twitch/android/feature/discovery/feed/rn/runtime/RNReactHostFactory;-><init>(Lv6i;Lkotlin/jvm/functions/Function2;Lkotlin/jvm/functions/Function1;Lkotlin/jvm/functions/Function1;ILkotlin/jvm/internal/DefaultConstructorMarker;)V

    .line 25
    .line 26
    .line 27
    sput-object v1, Ltv/twitch/android/feature/discovery/feed/rn/runtime/TwitchRNHost;->reactHostFactory:Ltv/twitch/android/feature/discovery/feed/rn/runtime/RNReactHostFactory;

    .line 28
    .line 29
    new-instance v0, Ltv/twitch/android/feature/discovery/feed/rn/runtime/RNDeferredHostPause;

    .line 30
    .line 31
    invoke-direct {v0}, Ltv/twitch/android/feature/discovery/feed/rn/runtime/RNDeferredHostPause;-><init>()V

    .line 32
    .line 33
    .line 34
    sput-object v0, Ltv/twitch/android/feature/discovery/feed/rn/runtime/TwitchRNHost;->hostPause:Ltv/twitch/android/feature/discovery/feed/rn/runtime/RNDeferredHostPause;

    .line 35
    .line 36
    new-instance v0, Ljz40;

    .line 37
    .line 38
    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    .line 39
    .line 40
    .line 41
    sput-object v0, Ltv/twitch/android/feature/discovery/feed/rn/runtime/TwitchRNHost;->forwardingBackHandler:Lorc;

    .line 42
    .line 43
    new-instance v0, Ljava/util/WeakHashMap;

    .line 44
    .line 45
    invoke-direct {v0}, Ljava/util/WeakHashMap;-><init>()V

    .line 46
    .line 47
    .line 48
    sput-object v0, Ltv/twitch/android/feature/discovery/feed/rn/runtime/TwitchRNHost;->displacedBackHandlers:Ljava/util/WeakHashMap;

    .line 49
    .line 50
    const/16 v0, 0x8

    .line 51
    .line 52
    sput v0, Ltv/twitch/android/feature/discovery/feed/rn/runtime/TwitchRNHost;->$stable:I

    .line 53
    .line 54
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

.method public static synthetic a()Lkotlin/Unit;
    .registers 1

    .line 1
    invoke-static {}, Ltv/twitch/android/feature/discovery/feed/rn/runtime/TwitchRNHost;->resumeHost$lambda$2()Lkotlin/Unit;

    .line 2
    .line 3
    .line 4
    move-result-object v0

    .line 5
    return-object v0
.end method

.method public static final synthetic access$hostOwnerOrNull(Ltv/twitch/android/feature/discovery/feed/rn/runtime/TwitchRNHost;)Landroid/app/Activity;
    .registers 1

    .line 1
    invoke-direct {p0}, Ltv/twitch/android/feature/discovery/feed/rn/runtime/TwitchRNHost;->hostOwnerOrNull()Landroid/app/Activity;

    .line 2
    .line 3
    .line 4
    move-result-object p0

    .line 5
    return-object p0
.end method

.method public static synthetic b(Landroid/content/Context;)V
    .registers 1

    .line 1
    invoke-static {p0}, Ltv/twitch/android/feature/discovery/feed/rn/runtime/TwitchRNHost;->reactHost$lambda$0$0(Landroid/content/Context;)V

    .line 2
    .line 3
    .line 4
    return-void
.end method

.method private final buildOrGetReactHost(Landroid/content/Context;)Lrrv;
    .registers 9

    .line 1
    sget-object v0, Ltv/twitch/android/feature/discovery/feed/rn/runtime/TwitchRNHost;->cachedReactHost:Lrrv;

    .line 2
    .line 3
    if-eqz v0, :cond_5

    .line 4
    .line 5
    return-object v0

    .line 6
    :cond_5
    monitor-enter p0

    .line 7
    :try_start_6
    sget-object v0, Ltv/twitch/android/feature/discovery/feed/rn/runtime/TwitchRNHost;->cachedReactHost:Lrrv;
    :try_end_8
    .catchall {:try_start_6 .. :try_end_8} :catchall_a6

    .line 8
    .line 9
    if-eqz v0, :cond_c

    .line 10
    .line 11
    monitor-exit p0

    .line 12
    return-object v0

    .line 13
    :cond_c
    :try_start_c
    invoke-virtual {p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    .line 14
    .line 15
    .line 16
    move-result-object p1

    .line 17
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 18
    .line 19
    .line 20
    const-class v0, Ltv/twitch/android/feature/discovery/feed/rn/runtime/RNHostSourceEntryPoint;

    .line 21
    .line 22
    invoke-static {p1, v0}, Lss60;->p(Landroid/content/Context;Ljava/lang/Class;)Ljava/lang/Object;

    .line 23
    .line 24
    .line 25
    move-result-object v0

    .line 26
    check-cast v0, Ltv/twitch/android/feature/discovery/feed/rn/runtime/RNHostSourceEntryPoint;

    .line 27
    .line 28
    sget-object v1, Ltv/twitch/android/feature/discovery/feed/rn/runtime/TwitchRNHost;->INSTANCE:Ltv/twitch/android/feature/discovery/feed/rn/runtime/TwitchRNHost;

    .line 29
    .line 30
    new-instance v2, Lsl40;

    .line 31
    .line 32
    const/16 v3, 0x8

    .line 33
    .line 34
    invoke-direct {v2, v0, v3}, Lsl40;-><init>(Ljava/lang/Object;I)V

    .line 35
    .line 36
    .line 37
    invoke-virtual {v1, v2}, Ltv/twitch/android/feature/discovery/feed/rn/runtime/TwitchRNHost;->freezeSourceSelection$feature_discovery_feed_rn_release(Lc6i;)Ltv/twitch/android/feature/discovery/feed/rn/runtime/RNSourceSelection;

    .line 38
    .line 39
    .line 40
    move-result-object v2

    .line 41
    invoke-interface {v0}, Ltv/twitch/android/feature/discovery/feed/rn/runtime/RNHostSourceEntryPoint;->playerSpeedup()Ltv/twitch/android/feature/discovery/feed/rn/runtime/TwitchRNPlayerSpeedup;

    .line 42
    .line 43
    .line 44
    move-result-object v0

    .line 45
    invoke-virtual {v0}, Ltv/twitch/android/feature/discovery/feed/rn/runtime/TwitchRNPlayerSpeedup;->applyOnce()V

    .line 46
    .line 47
    .line 48
    invoke-direct {v1, p1}, Ltv/twitch/android/feature/discovery/feed/rn/runtime/TwitchRNHost;->ensureSoLoaderInitialized(Landroid/content/Context;)V

    .line 49
    .line 50
    .line 51
    new-instance v0, Ltv/twitch/android/feature/discovery/feed/rn/runtime/TwitchRNOkHttpClientFactory;

    .line 52
    .line 53
    invoke-direct {v0, p1}, Ltv/twitch/android/feature/discovery/feed/rn/runtime/TwitchRNOkHttpClientFactory;-><init>(Landroid/content/Context;)V

    .line 54
    .line 55
    .line 56
    sput-object v0, Ll03;->m:Ltv/twitch/android/feature/discovery/feed/rn/runtime/TwitchRNOkHttpClientFactory;

    .line 57
    .line 58
    sget-object v0, Lcom/twitchrn/player/TwitchVideoAdViewRegistry;->INSTANCE:Lcom/twitchrn/player/TwitchVideoAdViewRegistry;

    .line 59
    .line 60
    new-instance v3, Ltv/twitch/android/feature/discovery/feed/rn/runtime/TwitchRNVideoAdProvider;

    .line 61
    .line 62
    invoke-direct {v3, p1}, Ltv/twitch/android/feature/discovery/feed/rn/runtime/TwitchRNVideoAdProvider;-><init>(Landroid/content/Context;)V

    .line 63
    .line 64
    .line 65
    invoke-virtual {v0, v3}, Lcom/twitchrn/player/TwitchVideoAdViewRegistry;->setProvider(Lcom/twitchrn/player/TwitchVideoAdView$Provider;)V

    .line 66
    .line 67
    .line 68
    sget-object v0, Lcom/twitchrn/player/SwitchStillSpinnerRegistry;->INSTANCE:Lcom/twitchrn/player/SwitchStillSpinnerRegistry;

    .line 69
    .line 70
    sget-object v3, Ltv/twitch/android/feature/discovery/feed/rn/runtime/TwitchRNSwitchStillSpinnerProvider;->INSTANCE:Ltv/twitch/android/feature/discovery/feed/rn/runtime/TwitchRNSwitchStillSpinnerProvider;

    .line 71
    .line 72
    invoke-virtual {v0, v3}, Lcom/twitchrn/player/SwitchStillSpinnerRegistry;->setProvider(Lcom/twitchrn/player/SwitchStillSpinnerRegistry$Provider;)V

    .line 73
    .line 74
    .line 75
    new-instance v0, Ltv/twitch/android/feature/discovery/feed/rn/runtime/TwitchRNFrescoPackage;

    .line 76
    .line 77
    invoke-direct {v0}, Ltv/twitch/android/feature/discovery/feed/rn/runtime/TwitchRNFrescoPackage;-><init>()V

    .line 78
    .line 79
    .line 80
    new-instance v3, Ltv/twitch/android/feature/discovery/feed/rn/runtime/TwitchRNScrollViewPackage;

    .line 81
    .line 82
    const/4 v4, 0x3

    .line 83
    const/4 v5, 0x0

    .line 84
    invoke-direct {v3, v5, v5, v4, v5}, Ltv/twitch/android/feature/discovery/feed/rn/runtime/TwitchRNScrollViewPackage;-><init>(Lc6i;Lc6i;ILkotlin/jvm/internal/DefaultConstructorMarker;)V

    .line 85
    .line 86
    .line 87
    const/4 v4, 0x2

    .line 88
    new-array v4, v4, [Lec2;

    .line 89
    .line 90
    const/4 v6, 0x0

    .line 91
    aput-object v0, v4, v6

    .line 92
    .line 93
    const/4 v0, 0x1

    .line 94
    aput-object v3, v4, v0

    .line 95
    .line 96
    invoke-static {v4}, Lnda;->A([Ljava/lang/Object;)Ljava/util/List;

    .line 97
    .line 98
    .line 99
    move-result-object v0

    .line 100
    new-instance v3, Lcom/facebook/react/PackageList;

    .line 101
    .line 102
    move-object v4, p1

    .line 103
    check-cast v4, Landroid/app/Application;

    .line 104
    .line 105
    invoke-direct {v3, v4}, Lcom/facebook/react/PackageList;-><init>(Landroid/app/Application;)V

    .line 106
    .line 107
    .line 108
    invoke-virtual {v3}, Lcom/facebook/react/PackageList;->getPackages()Ljava/util/ArrayList;

    .line 109
    .line 110
    .line 111
    move-result-object v3

    .line 112
    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 113
    .line 114
    .line 115
    invoke-static {v0, v3}, Lda8;->L0(Ljava/util/Collection;Ljava/lang/Iterable;)Ljava/util/ArrayList;

    .line 116
    .line 117
    .line 118
    move-result-object v0

    .line 119
    new-instance v3, Ltv/twitch/android/feature/discovery/feed/rn/runtime/TwitchRNHostModulesPackage;

    .line 120
    .line 121
    invoke-direct {v3, v1}, Ltv/twitch/android/feature/discovery/feed/rn/runtime/TwitchRNHostModulesPackage;-><init>(Ltv/twitch/android/feature/discovery/feed/rn/runtime/ITwitchRNHost;)V

    .line 122
    .line 123
    .line 124
    invoke-static {v0, v3}, Lda8;->M0(Ljava/util/Collection;Ljava/lang/Object;)Ljava/util/ArrayList;

    .line 125
    .line 126
    .line 127
    move-result-object v0

    .line 128
    sget-object v3, Ltv/twitch/android/feature/discovery/feed/rn/runtime/TwitchRNHost;->reactHostFactory:Ltv/twitch/android/feature/discovery/feed/rn/runtime/RNReactHostFactory;

    .line 129
    .line 130
    invoke-virtual {v3, p1, v0, v2}, Ltv/twitch/android/feature/discovery/feed/rn/runtime/RNReactHostFactory;->create(Landroid/content/Context;Ljava/util/List;Ltv/twitch/android/feature/discovery/feed/rn/runtime/RNSourceSelection;)Lrrv;

    .line 131
    .line 132
    .line 133
    move-result-object v0
    :try_end_85
    .catchall {:try_start_c .. :try_end_85} :catchall_a6

    .line 134
    if-nez v0, :cond_89

    .line 135
    .line 136
    monitor-exit p0

    .line 137
    return-object v5

    .line 138
    :cond_89
    :try_start_89
    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    .line 139
    .line 140
    .line 141
    move-result-object v2

    .line 142
    invoke-virtual {v2}, Ljava/util/Locale;->getLanguage()Ljava/lang/String;

    .line 143
    .line 144
    .line 145
    move-result-object v2

    .line 146
    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 147
    .line 148
    .line 149
    invoke-virtual {v1, v2}, Ltv/twitch/android/feature/discovery/feed/rn/runtime/TwitchRNHost;->markRuntimeLanguage$feature_discovery_feed_rn_release(Ljava/lang/String;)V

    .line 150
    .line 151
    .line 152
    invoke-direct {v1, p1, v0}, Ltv/twitch/android/feature/discovery/feed/rn/runtime/TwitchRNHost;->reloadOnLanguageChange(Landroid/content/Context;Lrrv;)V

    .line 153
    .line 154
    .line 155
    sget-object v2, Ltv/twitch/android/feature/discovery/feed/rn/runtime/RNDevMenuShake;->INSTANCE:Ltv/twitch/android/feature/discovery/feed/rn/runtime/RNDevMenuShake;

    .line 156
    .line 157
    invoke-virtual {v2, v0, p1}, Ltv/twitch/android/feature/discovery/feed/rn/runtime/RNDevMenuShake;->applyTo$feature_discovery_feed_rn_release(Lrrv;Landroid/content/Context;)V

    .line 158
    .line 159
    .line 160
    sput-object v0, Ltv/twitch/android/feature/discovery/feed/rn/runtime/TwitchRNHost;->cachedReactHost:Lrrv;

    .line 161
    .line 162
    invoke-direct {v1, p1}, Ltv/twitch/android/feature/discovery/feed/rn/runtime/TwitchRNHost;->installForegroundObserver(Landroid/content/Context;)V
    :try_end_a4
    .catchall {:try_start_89 .. :try_end_a4} :catchall_a6

    .line 163
    .line 164
    .line 165
    monitor-exit p0

    .line 166
    return-object v0

    .line 167
    :catchall_a6
    move-exception p1

    .line 168
    monitor-exit p0

    .line 169
    throw p1
.end method

.method private static final buildOrGetReactHost$lambda$1$1(Ltv/twitch/android/feature/discovery/feed/rn/runtime/RNHostSourceEntryPoint;)Ltv/twitch/android/feature/discovery/feed/rn/runtime/RNSourceSelection;
    .registers 1

    .line 1
    invoke-interface {p0}, Ltv/twitch/android/feature/discovery/feed/rn/runtime/RNHostSourceEntryPoint;->sourcePreparer()Ltv/twitch/android/feature/discovery/feed/rn/runtime/RNHostSourcePreparer;

    .line 2
    .line 3
    .line 4
    move-result-object p0

    .line 5
    invoke-virtual {p0}, Ltv/twitch/android/feature/discovery/feed/rn/runtime/RNHostSourcePreparer;->prepare()Ltv/twitch/android/feature/discovery/feed/rn/runtime/RNSourceSelection;

    .line 6
    .line 7
    .line 8
    move-result-object p0

    .line 9
    return-object p0
.end method

.method public static synthetic c(Landroid/content/Context;Ljava/lang/String;)Lkotlin/Unit;
    .registers 2

    .line 1
    invoke-static {p0, p1}, Ltv/twitch/android/feature/discovery/feed/rn/runtime/TwitchRNHost;->ensureSoLoaderInitialized$lambda$0(Landroid/content/Context;Ljava/lang/String;)Lkotlin/Unit;

    .line 2
    .line 3
    .line 4
    move-result-object p0

    .line 5
    return-object p0
.end method

.method private static final claimBackHandler$lambda$0()Lkotlin/Unit;
    .registers 1

    .line 1
    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    .line 2
    .line 3
    return-object v0
.end method

.method public static synthetic d(Lc6i;)Lkotlin/Unit;
    .registers 1

    .line 1
    invoke-static {p0}, Ltv/twitch/android/feature/discovery/feed/rn/runtime/TwitchRNHost;->installForegroundObserver$lambda$1(Lc6i;)Lkotlin/Unit;

    .line 2
    .line 3
    .line 4
    move-result-object p0

    .line 5
    return-object p0
.end method

.method public static synthetic e(Lc6i;)V
    .registers 1

    .line 1
    invoke-static {p0}, Ltv/twitch/android/feature/discovery/feed/rn/runtime/TwitchRNHost;->installForegroundObserver$lambda$1$0(Lc6i;)V

    .line 2
    .line 3
    .line 4
    return-void
.end method

.method private final ensureSoLoaderInitialized(Landroid/content/Context;)V
    .registers 6

    .line 1
    sget-boolean v0, Ltv/twitch/android/feature/discovery/feed/rn/runtime/TwitchRNHost;->soLoaderInitialized:Z

    .line 2
    .line 3
    if-eqz v0, :cond_5

    .line 4
    .line 5
    return-void

    .line 6
    :cond_5
    sget-object v0, Lcom/facebook/react/soloader/OpenSourceMergedSoMapping;->a:Lcom/facebook/react/soloader/OpenSourceMergedSoMapping;

    .line 7
    .line 8
    invoke-static {p1, v0}, Lcom/facebook/soloader/SoLoader;->init(Landroid/content/Context;Lcom/facebook/soloader/ExternalSoMapping;)V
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
    new-instance v0, Lsr0;

    .line 15
    .line 16
    const/4 v1, 0x1

    .line 17
    invoke-direct {v0, p1, v1}, Lsr0;-><init>(Landroid/content/Context;I)V

    .line 18
    .line 19
    .line 20
    invoke-virtual {p0, v0}, Ltv/twitch/android/feature/discovery/feed/rn/runtime/TwitchRNHost;->overrideReactNativeFeatureFlags$feature_discovery_feed_rn_release(Lkotlin/jvm/functions/Function1;)V

    .line 21
    .line 22
    .line 23
    sput-boolean v1, Ltv/twitch/android/feature/discovery/feed/rn/runtime/TwitchRNHost;->soLoaderInitialized:Z

    .line 24
    .line 25
    return-void
.end method

.method private static final ensureSoLoaderInitialized$lambda$0(Landroid/content/Context;Ljava/lang/String;)Lkotlin/Unit;
    .registers 3

    .line 1
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 2
    .line 3
    .line 4
    :try_start_3
    const-class v0, Ltv/twitch/android/feature/discovery/feed/rn/runtime/UltralightCrashContextEntryPoint;

    .line 5
    .line 6
    invoke-static {p0, v0}, Lss60;->p(Landroid/content/Context;Ljava/lang/Class;)Ljava/lang/Object;

    .line 7
    .line 8
    .line 9
    move-result-object p0

    .line 10
    check-cast p0, Ltv/twitch/android/feature/discovery/feed/rn/runtime/UltralightCrashContextEntryPoint;

    .line 11
    .line 12
    invoke-interface {p0}, Ltv/twitch/android/feature/discovery/feed/rn/runtime/UltralightCrashContextEntryPoint;->ultralightCrashContextReporter()Ltv/twitch/android/feature/discovery/feed/rn/runtime/UltralightCrashContextReporter;

    .line 13
    .line 14
    .line 15
    move-result-object p0
    :try_end_f
    .catchall {:try_start_3 .. :try_end_f} :catchall_10

    .line 16
    goto :goto_17

    .line 17
    :catchall_10
    move-exception p0

    .line 18
    new-instance v0, Lw1x;

    .line 19
    .line 20
    invoke-direct {v0, p0}, Lw1x;-><init>(Ljava/lang/Throwable;)V

    .line 21
    .line 22
    .line 23
    move-object p0, v0

    .line 24
    :goto_17
    nop

    .line 25
    instance-of v0, p0, Lw1x;

    .line 26
    .line 27
    if-eqz v0, :cond_1d

    .line 28
    .line 29
    const/4 p0, 0x0

    .line 30
    :cond_1d
    check-cast p0, Ltv/twitch/android/feature/discovery/feed/rn/runtime/UltralightCrashContextReporter;

    .line 31
    .line 32
    if-eqz p0, :cond_24

    .line 33
    .line 34
    invoke-virtual {p0, p1}, Ltv/twitch/android/feature/discovery/feed/rn/runtime/UltralightCrashContextReporter;->featureFlagsReadBeforeOverride(Ljava/lang/String;)V

    .line 35
    .line 36
    .line 37
    :cond_24
    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    .line 38
    .line 39
    return-object p0
.end method

.method public static synthetic f()Lkotlin/Unit;
    .registers 1

    .line 1
    invoke-static {}, Ltv/twitch/android/feature/discovery/feed/rn/runtime/TwitchRNHost;->prewarm$lambda$0()Lkotlin/Unit;

    .line 2
    .line 3
    .line 4
    move-result-object v0

    .line 5
    return-object v0
.end method

.method private static final forwardingBackHandler$lambda$0()V
    .registers 1

    .line 1
    sget-object v0, Ltv/twitch/android/feature/discovery/feed/rn/runtime/TwitchRNHost;->backTargetRef:Ljava/lang/ref/WeakReference;

    .line 2
    .line 3
    if-eqz v0, :cond_f

    .line 4
    .line 5
    invoke-virtual {v0}, Ljava/lang/ref/Reference;->get()Ljava/lang/Object;

    .line 6
    .line 7
    .line 8
    move-result-object v0

    .line 9
    check-cast v0, Lorc;

    .line 10
    .line 11
    if-eqz v0, :cond_f

    .line 12
    .line 13
    invoke-interface {v0}, Lorc;->a()V

    .line 14
    .line 15
    .line 16
    :cond_f
    return-void
.end method

.method public static synthetic g(Lrrv;)Lkotlin/Unit;
    .registers 1

    .line 1
    invoke-static {p0}, Ltv/twitch/android/feature/discovery/feed/rn/runtime/TwitchRNHost;->setForegrounded$lambda$1(Lrrv;)Lkotlin/Unit;

    .line 2
    .line 3
    .line 4
    move-result-object p0

    .line 5
    return-object p0
.end method

.method public static synthetic h()V
    .registers 0

    .line 1
    invoke-static {}, Ltv/twitch/android/feature/discovery/feed/rn/runtime/TwitchRNHost;->forwardingBackHandler$lambda$0()V

    .line 2
    .line 3
    .line 4
    return-void
.end method

.method private final hostOwnerOrNull()Landroid/app/Activity;
    .registers 3

    .line 1
    sget-object p0, Ltv/twitch/android/feature/discovery/feed/rn/runtime/TwitchRNHost;->resumedActivityRef:Ljava/lang/ref/WeakReference;

    .line 2
    .line 3
    const/4 v0, 0x0

    .line 4
    if-eqz p0, :cond_1b

    .line 5
    .line 6
    invoke-virtual {p0}, Ljava/lang/ref/Reference;->get()Ljava/lang/Object;

    .line 7
    .line 8
    .line 9
    move-result-object p0

    .line 10
    check-cast p0, Landroid/app/Activity;

    .line 11
    .line 12
    if-eqz p0, :cond_1b

    .line 13
    .line 14
    invoke-virtual {p0}, Landroid/app/Activity;->isDestroyed()Z

    .line 15
    .line 16
    .line 17
    move-result v1

    .line 18
    if-nez v1, :cond_1b

    .line 19
    .line 20
    invoke-virtual {p0}, Landroid/app/Activity;->isFinishing()Z

    .line 21
    .line 22
    .line 23
    move-result v1

    .line 24
    if-eqz v1, :cond_1a

    .line 25
    .line 26
    goto :goto_1b

    .line 27
    :cond_1a
    return-object p0

    .line 28
    :cond_1b
    :goto_1b
    return-object v0
.end method

.method public static synthetic i()Lkotlin/Unit;
    .registers 1

    .line 1
    invoke-static {}, Ltv/twitch/android/feature/discovery/feed/rn/runtime/TwitchRNHost;->claimBackHandler$lambda$0()Lkotlin/Unit;

    .line 2
    .line 3
    .line 4
    move-result-object v0

    .line 5
    return-object v0
.end method

.method private final installForegroundObserver(Landroid/content/Context;)V
    .registers 5

    .line 1
    invoke-virtual {p0, p1}, Ltv/twitch/android/feature/discovery/feed/rn/runtime/TwitchRNHost;->observerOwnsLifecycle$feature_discovery_feed_rn_release(Landroid/content/Context;)Z

    .line 2
    .line 3
    .line 4
    move-result v0

    .line 5
    new-instance v1, Lgff;

    .line 6
    .line 7
    const/16 v2, 0xc

    .line 8
    .line 9
    invoke-direct {v1, p1, v2}, Lgff;-><init>(Landroid/content/Context;I)V

    .line 10
    .line 11
    .line 12
    new-instance p1, Lcn40;

    .line 13
    .line 14
    const/16 v2, 0x13

    .line 15
    .line 16
    invoke-direct {p1, v2}, Lcn40;-><init>(I)V

    .line 17
    .line 18
    .line 19
    invoke-virtual {p0, v0, v1, p1}, Ltv/twitch/android/feature/discovery/feed/rn/runtime/TwitchRNHost;->installForegroundObserver$feature_discovery_feed_rn_release(ZLc6i;Lkotlin/jvm/functions/Function1;)V

    .line 20
    .line 21
    .line 22
    return-void
.end method

.method private static final installForegroundObserver$lambda$0(Landroid/content/Context;)Lrdn;
    .registers 2

    .line 1
    :try_start_0
    const-class v0, Ltv/twitch/android/feature/discovery/feed/rn/runtime/RNHostProcessLifecycleEntryPoint;

    .line 2
    .line 3
    invoke-static {p0, v0}, Lss60;->p(Landroid/content/Context;Ljava/lang/Class;)Ljava/lang/Object;

    .line 4
    .line 5
    .line 6
    move-result-object p0

    .line 7
    check-cast p0, Ltv/twitch/android/feature/discovery/feed/rn/runtime/RNHostProcessLifecycleEntryPoint;

    .line 8
    .line 9
    invoke-interface {p0}, Ltv/twitch/android/feature/discovery/feed/rn/runtime/RNHostProcessLifecycleEntryPoint;->processLifecycleOwner()Lrdn;

    .line 10
    .line 11
    .line 12
    move-result-object p0
    :try_end_c
    .catchall {:try_start_0 .. :try_end_c} :catchall_d

    .line 13
    goto :goto_14

    .line 14
    :catchall_d
    move-exception p0

    .line 15
    new-instance v0, Lw1x;

    .line 16
    .line 17
    invoke-direct {v0, p0}, Lw1x;-><init>(Ljava/lang/Throwable;)V

    .line 18
    .line 19
    .line 20
    move-object p0, v0

    .line 21
    :goto_14
    nop

    .line 22
    instance-of v0, p0, Lw1x;

    .line 23
    .line 24
    if-eqz v0, :cond_1a

    .line 25
    .line 26
    const/4 p0, 0x0

    .line 27
    :cond_1a
    check-cast p0, Lrdn;

    .line 28
    .line 29
    return-object p0
.end method

.method private static final installForegroundObserver$lambda$1(Lc6i;)Lkotlin/Unit;
    .registers 4

    .line 1
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 2
    .line 3
    .line 4
    new-instance v0, Landroid/os/Handler;

    .line 5
    .line 6
    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    .line 7
    .line 8
    .line 9
    move-result-object v1

    .line 10
    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    .line 11
    .line 12
    .line 13
    new-instance v1, Lzl0;

    .line 14
    .line 15
    const/16 v2, 0x1a

    .line 16
    .line 17
    invoke-direct {v1, p0, v2}, Lzl0;-><init>(Lc6i;I)V

    .line 18
    .line 19
    .line 20
    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 21
    .line 22
    .line 23
    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    .line 24
    .line 25
    return-object p0
.end method

.method private static final installForegroundObserver$lambda$1$0(Lc6i;)V
    .registers 1

    .line 1
    invoke-interface {p0}, Lc6i;->invoke()Ljava/lang/Object;

    .line 2
    .line 3
    .line 4
    return-void
.end method

.method private static final installForegroundObserver$lambda$2(Lrdn;Ltv/twitch/android/feature/discovery/feed/rn/runtime/RNHostForegroundObserver;)Lkotlin/Unit;
    .registers 2

    .line 1
    invoke-interface {p0}, Lrdn;->getLifecycle()Lzcn;

    .line 2
    .line 3
    .line 4
    move-result-object p0

    .line 5
    invoke-virtual {p0, p1}, Lzcn;->a(Lqdn;)V

    .line 6
    .line 7
    .line 8
    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    .line 9
    .line 10
    return-object p0
.end method

.method public static synthetic installHostWiringForTesting$feature_discovery_feed_rn_release$default(Ltv/twitch/android/feature/discovery/feed/rn/runtime/TwitchRNHost;Lrrv;Ltv/twitch/android/feature/discovery/feed/rn/runtime/RNHostForegroundObserver;Ljava/lang/Boolean;ILjava/lang/Object;)V
    .registers 6

    .line 1
    and-int/lit8 p4, p4, 0x4

    .line 2
    .line 3
    if-eqz p4, :cond_5

    .line 4
    .line 5
    const/4 p3, 0x0

    .line 6
    :cond_5
    invoke-virtual {p0, p1, p2, p3}, Ltv/twitch/android/feature/discovery/feed/rn/runtime/TwitchRNHost;->installHostWiringForTesting$feature_discovery_feed_rn_release(Lrrv;Ltv/twitch/android/feature/discovery/feed/rn/runtime/RNHostForegroundObserver;Ljava/lang/Boolean;)V

    .line 7
    .line 8
    .line 9
    return-void
.end method

.method public static synthetic j(Ltv/twitch/android/feature/discovery/feed/rn/runtime/RNHostSourceEntryPoint;)Ltv/twitch/android/feature/discovery/feed/rn/runtime/RNSourceSelection;
    .registers 1

    .line 1
    invoke-static {p0}, Ltv/twitch/android/feature/discovery/feed/rn/runtime/TwitchRNHost;->buildOrGetReactHost$lambda$1$1(Ltv/twitch/android/feature/discovery/feed/rn/runtime/RNHostSourceEntryPoint;)Ltv/twitch/android/feature/discovery/feed/rn/runtime/RNSourceSelection;

    .line 2
    .line 3
    .line 4
    move-result-object p0

    .line 5
    return-object p0
.end method

.method public static synthetic k(Landroid/app/Activity;)Lkotlin/Unit;
    .registers 1

    .line 1
    invoke-static {p0}, Ltv/twitch/android/feature/discovery/feed/rn/runtime/TwitchRNHost;->resumeHost$lambda$0(Landroid/app/Activity;)Lkotlin/Unit;

    .line 2
    .line 3
    .line 4
    move-result-object p0

    .line 5
    return-object p0
.end method

.method public static synthetic l(Landroid/app/Activity;)Lkotlin/Unit;
    .registers 1

    .line 1
    invoke-static {p0}, Ltv/twitch/android/feature/discovery/feed/rn/runtime/TwitchRNHost;->setForegrounded$lambda$0$0(Landroid/app/Activity;)Lkotlin/Unit;

    .line 2
    .line 3
    .line 4
    move-result-object p0

    .line 5
    return-object p0
.end method

.method public static synthetic m(Landroid/app/Activity;)Lkotlin/Unit;
    .registers 1

    .line 1
    invoke-static {p0}, Ltv/twitch/android/feature/discovery/feed/rn/runtime/TwitchRNHost;->setForegrounded$lambda$0(Landroid/app/Activity;)Lkotlin/Unit;

    .line 2
    .line 3
    .line 4
    move-result-object p0

    .line 5
    return-object p0
.end method

.method public static synthetic n(Landroid/content/Context;)Ljava/lang/Thread;
    .registers 1

    .line 1
    invoke-static {p0}, Ltv/twitch/android/feature/discovery/feed/rn/runtime/TwitchRNHost;->reactHost$lambda$0(Landroid/content/Context;)Ljava/lang/Thread;

    .line 2
    .line 3
    .line 4
    move-result-object p0

    .line 5
    return-object p0
.end method

.method public static synthetic o(Landroid/app/Activity;)Lkotlin/Unit;
    .registers 1

    .line 1
    invoke-static {p0}, Ltv/twitch/android/feature/discovery/feed/rn/runtime/TwitchRNHost;->resumeHost$lambda$1(Landroid/app/Activity;)Lkotlin/Unit;

    .line 2
    .line 3
    .line 4
    move-result-object p0

    .line 5
    return-object p0
.end method

.method public static synthetic p(Landroid/content/Context;)Lrrv;
    .registers 1

    .line 1
    invoke-static {p0}, Ltv/twitch/android/feature/discovery/feed/rn/runtime/TwitchRNHost;->reactHost$lambda$1(Landroid/content/Context;)Lrrv;

    .line 2
    .line 3
    .line 4
    move-result-object p0

    .line 5
    return-object p0
.end method

.method private static final pauseHost$lambda$0(Landroidx/fragment/app/s;Lrrv;)Lkotlin/Unit;
    .registers 4

    .line 1
    invoke-virtual {p0}, Lsh9;->getLifecycle()Lzcn;

    .line 2
    .line 3
    .line 4
    move-result-object v0

    .line 5
    invoke-virtual {v0}, Lzcn;->b()Lxcn;

    .line 6
    .line 7
    .line 8
    move-result-object v0

    .line 9
    sget-object v1, Lxcn;->STARTED:Lxcn;

    .line 10
    .line 11
    invoke-virtual {v0, v1}, Lxcn;->isAtLeast(Lxcn;)Z

    .line 12
    .line 13
    .line 14
    move-result v0

    .line 15
    if-nez v0, :cond_1d

    .line 16
    .line 17
    sget-object v0, Ltv/twitch/android/feature/discovery/feed/rn/runtime/TwitchRNHost;->INSTANCE:Ltv/twitch/android/feature/discovery/feed/rn/runtime/TwitchRNHost;

    .line 18
    .line 19
    invoke-virtual {v0, p0}, Ltv/twitch/android/feature/discovery/feed/rn/runtime/TwitchRNHost;->isCurrentHostActivity$feature_discovery_feed_rn_release(Landroid/app/Activity;)Z

    .line 20
    .line 21
    .line 22
    move-result v0

    .line 23
    if-eqz v0, :cond_1d

    .line 24
    .line 25
    if-eqz p1, :cond_1d

    .line 26
    .line 27
    invoke-interface {p1, p0}, Lrrv;->onHostPause(Landroid/app/Activity;)V

    .line 28
    .line 29
    .line 30
    :cond_1d
    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    .line 31
    .line 32
    return-object p0
.end method

.method private static final prewarm$lambda$0()Lkotlin/Unit;
    .registers 1

    .line 1
    sget-object v0, Lcom/twitchrn/applaunch/AppLaunchTimestampProvider;->INSTANCE:Lcom/twitchrn/applaunch/AppLaunchTimestampProvider;

    .line 2
    .line 3
    invoke-virtual {v0}, Lcom/twitchrn/applaunch/AppLaunchTimestampProvider;->recordReactHostStart()V

    .line 4
    .line 5
    .line 6
    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    .line 7
    .line 8
    return-object v0
.end method

.method private final publishSurfaceResume(Landroid/content/Context;)V
    .registers 2

    .line 1
    :try_start_0
    const-class p0, Ltv/twitch/android/feature/discovery/feed/rn/runtime/SurfaceResumeEntryPoint;

    .line 2
    .line 3
    invoke-static {p1, p0}, Lss60;->p(Landroid/content/Context;Ljava/lang/Class;)Ljava/lang/Object;

    .line 4
    .line 5
    .line 6
    move-result-object p0

    .line 7
    check-cast p0, Ltv/twitch/android/feature/discovery/feed/rn/runtime/SurfaceResumeEntryPoint;

    .line 8
    .line 9
    invoke-interface {p0}, Ltv/twitch/android/feature/discovery/feed/rn/runtime/SurfaceResumeEntryPoint;->surfaceResumeHostEvents()Ltv/twitch/android/feature/discovery/feed/rn/runtime/SurfaceResumeHostEvents;

    .line 10
    .line 11
    .line 12
    move-result-object p0
    :try_end_c
    .catchall {:try_start_0 .. :try_end_c} :catchall_d

    .line 13
    goto :goto_14

    .line 14
    :catchall_d
    move-exception p0

    .line 15
    new-instance p1, Lw1x;

    .line 16
    .line 17
    invoke-direct {p1, p0}, Lw1x;-><init>(Ljava/lang/Throwable;)V

    .line 18
    .line 19
    .line 20
    move-object p0, p1

    .line 21
    :goto_14
    nop

    .line 22
    instance-of p1, p0, Lw1x;

    .line 23
    .line 24
    if-eqz p1, :cond_1a

    .line 25
    .line 26
    const/4 p0, 0x0

    .line 27
    :cond_1a
    check-cast p0, Ltv/twitch/android/feature/discovery/feed/rn/runtime/SurfaceResumeHostEvents;

    .line 28
    .line 29
    if-eqz p0, :cond_23

    .line 30
    .line 31
    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    .line 32
    .line 33
    invoke-virtual {p0, p1}, Ltv/twitch/android/feature/discovery/feed/rn/runtime/RNHostEventBus;->emit(Ljava/lang/Object;)Z

    .line 34
    .line 35
    .line 36
    :cond_23
    return-void
.end method

.method public static synthetic q(Landroid/content/Context;)Lrdn;
    .registers 1

    .line 1
    invoke-static {p0}, Ltv/twitch/android/feature/discovery/feed/rn/runtime/TwitchRNHost;->installForegroundObserver$lambda$0(Landroid/content/Context;)Lrdn;

    .line 2
    .line 3
    .line 4
    move-result-object p0

    .line 5
    return-object p0
.end method

.method public static synthetic r(Lrdn;Ltv/twitch/android/feature/discovery/feed/rn/runtime/RNHostForegroundObserver;)Lkotlin/Unit;
    .registers 2

    .line 1
    invoke-static {p0, p1}, Ltv/twitch/android/feature/discovery/feed/rn/runtime/TwitchRNHost;->installForegroundObserver$lambda$2(Lrdn;Ltv/twitch/android/feature/discovery/feed/rn/runtime/RNHostForegroundObserver;)Lkotlin/Unit;

    .line 2
    .line 3
    .line 4
    move-result-object p0

    .line 5
    return-object p0
.end method

.method private static final reactHost$lambda$0(Landroid/content/Context;)Ljava/lang/Thread;
    .registers 4

    .line 1
    sget-object v0, Ltv/twitch/android/feature/discovery/feed/rn/runtime/TwitchRNHost;->INSTANCE:Ltv/twitch/android/feature/discovery/feed/rn/runtime/TwitchRNHost;

    .line 2
    .line 3
    new-instance v1, Lw51;

    .line 4
    .line 5
    const/4 v2, 0x1

    .line 6
    invoke-direct {v1, p0, v2}, Lw51;-><init>(Landroid/content/Context;I)V

    .line 7
    .line 8
    .line 9
    invoke-virtual {v0, v1}, Ltv/twitch/android/feature/discovery/feed/rn/runtime/TwitchRNHost;->startCookieSanitizeOnce$feature_discovery_feed_rn_release(Ljava/lang/Runnable;)Ljava/lang/Thread;

    .line 10
    .line 11
    .line 12
    move-result-object p0

    .line 13
    return-object p0
.end method

.method private static final reactHost$lambda$0$0(Landroid/content/Context;)V
    .registers 2

    .line 1
    sget-object v0, Ltv/twitch/android/feature/discovery/feed/rn/runtime/TwilightCookieSanitizer;->INSTANCE:Ltv/twitch/android/feature/discovery/feed/rn/runtime/TwilightCookieSanitizer;

    .line 2
    .line 3
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 4
    .line 5
    .line 6
    invoke-virtual {v0, p0}, Ltv/twitch/android/feature/discovery/feed/rn/runtime/TwilightCookieSanitizer;->sanitize(Landroid/content/Context;)V

    .line 7
    .line 8
    .line 9
    return-void
.end method

.method private static final reactHost$lambda$1(Landroid/content/Context;)Lrrv;
    .registers 2

    .line 1
    sget-object v0, Ltv/twitch/android/feature/discovery/feed/rn/runtime/TwitchRNHost;->INSTANCE:Ltv/twitch/android/feature/discovery/feed/rn/runtime/TwitchRNHost;

    .line 2
    .line 3
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 4
    .line 5
    .line 6
    invoke-direct {v0, p0}, Ltv/twitch/android/feature/discovery/feed/rn/runtime/TwitchRNHost;->buildOrGetReactHost(Landroid/content/Context;)Lrrv;

    .line 7
    .line 8
    .line 9
    move-result-object p0

    .line 10
    return-object p0
.end method

.method private final recordDisplacedBackHandler(Lorc;)V
    .registers 3

    .line 1
    sget-object p0, Ltv/twitch/android/feature/discovery/feed/rn/runtime/TwitchRNHost;->backTargetRef:Ljava/lang/ref/WeakReference;

    .line 2
    .line 3
    if-eqz p0, :cond_16

    .line 4
    .line 5
    invoke-virtual {p0}, Ljava/lang/ref/Reference;->get()Ljava/lang/Object;

    .line 6
    .line 7
    .line 8
    move-result-object p0

    .line 9
    check-cast p0, Lorc;

    .line 10
    .line 11
    if-eqz p0, :cond_16

    .line 12
    .line 13
    if-ne p0, p1, :cond_f

    .line 14
    .line 15
    const/4 p0, 0x0

    .line 16
    :cond_f
    if-eqz p0, :cond_16

    .line 17
    .line 18
    sget-object v0, Ltv/twitch/android/feature/discovery/feed/rn/runtime/TwitchRNHost;->displacedBackHandlers:Ljava/util/WeakHashMap;

    .line 19
    .line 20
    invoke-interface {v0, p1, p0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 21
    .line 22
    .line 23
    :cond_16
    return-void
.end method

.method private final reloadOnLanguageChange(Landroid/content/Context;Lrrv;)V
    .registers 4

    .line 1
    new-instance p0, Ltv/twitch/android/feature/discovery/feed/rn/runtime/TwitchRNHost$reloadOnLanguageChange$receiver$1;

    .line 2
    .line 3
    invoke-direct {p0, p2}, Ltv/twitch/android/feature/discovery/feed/rn/runtime/TwitchRNHost$reloadOnLanguageChange$receiver$1;-><init>(Lrrv;)V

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

.method private final repairContextActivity(Lrrv;Landroid/app/Activity;Lc6i;)V
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lrrv;",
            "Landroid/app/Activity;",
            "Lc6i;",
            ")V"
        }
    .end annotation

    .line 1
    invoke-interface {p1}, Lrrv;->getCurrentReactContext()Lcom/facebook/react/bridge/ReactContext;

    .line 2
    .line 3
    .line 4
    move-result-object p0

    .line 5
    if-nez p0, :cond_7

    .line 6
    .line 7
    goto :goto_d

    .line 8
    :cond_7
    invoke-virtual {p0}, Lcom/facebook/react/bridge/ReactContext;->getCurrentActivity()Landroid/app/Activity;

    .line 9
    .line 10
    .line 11
    move-result-object p1

    .line 12
    if-ne p1, p2, :cond_e

    .line 13
    .line 14
    :goto_d
    return-void

    .line 15
    :cond_e
    invoke-virtual {p0, p2}, Lcom/facebook/react/bridge/ReactContext;->onHostResume(Landroid/app/Activity;)V

    .line 16
    .line 17
    .line 18
    invoke-interface {p3}, Lc6i;->invoke()Ljava/lang/Object;

    .line 19
    .line 20
    .line 21
    return-void
.end method

.method private final reportContextActivityRepaired(Landroid/content/Context;)V
    .registers 2

    .line 1
    :try_start_0
    const-class p0, Ltv/twitch/android/feature/discovery/feed/rn/runtime/UltralightCrashContextEntryPoint;

    .line 2
    .line 3
    invoke-static {p1, p0}, Lss60;->p(Landroid/content/Context;Ljava/lang/Class;)Ljava/lang/Object;

    .line 4
    .line 5
    .line 6
    move-result-object p0

    .line 7
    check-cast p0, Ltv/twitch/android/feature/discovery/feed/rn/runtime/UltralightCrashContextEntryPoint;

    .line 8
    .line 9
    invoke-interface {p0}, Ltv/twitch/android/feature/discovery/feed/rn/runtime/UltralightCrashContextEntryPoint;->ultralightCrashContextReporter()Ltv/twitch/android/feature/discovery/feed/rn/runtime/UltralightCrashContextReporter;

    .line 10
    .line 11
    .line 12
    move-result-object p0
    :try_end_c
    .catchall {:try_start_0 .. :try_end_c} :catchall_d

    .line 13
    goto :goto_14

    .line 14
    :catchall_d
    move-exception p0

    .line 15
    new-instance p1, Lw1x;

    .line 16
    .line 17
    invoke-direct {p1, p0}, Lw1x;-><init>(Ljava/lang/Throwable;)V

    .line 18
    .line 19
    .line 20
    move-object p0, p1

    .line 21
    :goto_14
    nop

    .line 22
    instance-of p1, p0, Lw1x;

    .line 23
    .line 24
    if-eqz p1, :cond_1a

    .line 25
    .line 26
    const/4 p0, 0x0

    .line 27
    :cond_1a
    check-cast p0, Ltv/twitch/android/feature/discovery/feed/rn/runtime/UltralightCrashContextReporter;

    .line 28
    .line 29
    if-eqz p0, :cond_21

    .line 30
    .line 31
    invoke-virtual {p0}, Ltv/twitch/android/feature/discovery/feed/rn/runtime/UltralightCrashContextReporter;->contextActivityRepaired()V

    .line 32
    .line 33
    .line 34
    :cond_21
    return-void
.end method

.method private final resolveObserverOwnsLifecycle(Landroid/content/Context;)Z
    .registers 3

    .line 1
    :try_start_0
    invoke-virtual {p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    .line 2
    .line 3
    .line 4
    move-result-object p0

    .line 5
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 6
    .line 7
    .line 8
    const-class p1, Ltv/twitch/android/feature/discovery/feed/rn/runtime/RNHostLifecycleObserverEntryPoint;

    .line 9
    .line 10
    invoke-static {p0, p1}, Lss60;->p(Landroid/content/Context;Ljava/lang/Class;)Ljava/lang/Object;

    .line 11
    .line 12
    .line 13
    move-result-object p0

    .line 14
    check-cast p0, Ltv/twitch/android/feature/discovery/feed/rn/runtime/RNHostLifecycleObserverEntryPoint;

    .line 15
    .line 16
    invoke-interface {p0}, Ltv/twitch/android/feature/discovery/feed/rn/runtime/RNHostLifecycleObserverEntryPoint;->rnHostLifecycleObserverExperiment()Lnjv;

    .line 17
    .line 18
    .line 19
    move-result-object p0

    .line 20
    check-cast p0, Lojv;

    .line 21
    .line 22
    invoke-virtual {p0}, Ls0;->a()Ljava/lang/Object;

    .line 23
    .line 24
    .line 25
    move-result-object p0

    .line 26
    check-cast p0, Ljava/lang/Boolean;

    .line 27
    .line 28
    invoke-virtual {p0}, Ljava/lang/Boolean;->booleanValue()Z
    :try_end_1e
    .catchall {:try_start_0 .. :try_end_1e} :catchall_1f

    .line 29
    .line 30
    .line 31
    goto :goto_26

    .line 32
    :catchall_1f
    move-exception p0

    .line 33
    new-instance p1, Lw1x;

    .line 34
    .line 35
    invoke-direct {p1, p0}, Lw1x;-><init>(Ljava/lang/Throwable;)V

    .line 36
    .line 37
    .line 38
    move-object p0, p1

    .line 39
    :goto_26
    sget-object p1, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    .line 40
    .line 41
    instance-of v0, p0, Lw1x;

    .line 42
    .line 43
    if-eqz v0, :cond_2d

    .line 44
    .line 45
    move-object p0, p1

    .line 46
    :cond_2d
    check-cast p0, Ljava/lang/Boolean;

    .line 47
    .line 48
    invoke-virtual {p0}, Ljava/lang/Boolean;->booleanValue()Z

    .line 49
    .line 50
    .line 51
    move-result p0

    .line 52
    return p0
.end method

.method public static synthetic resumeHost$feature_discovery_feed_rn_release$default(Ltv/twitch/android/feature/discovery/feed/rn/runtime/TwitchRNHost;Landroid/app/Activity;Lorc;Lrrv;Lc6i;ZLc6i;ILjava/lang/Object;)V
    .registers 16

    .line 1
    and-int/lit8 p8, p7, 0x10

    .line 2
    .line 3
    if-eqz p8, :cond_5

    .line 4
    .line 5
    const/4 p5, 0x0

    .line 6
    :cond_5
    move v5, p5

    .line 7
    and-int/lit8 p5, p7, 0x20

    .line 8
    .line 9
    if-eqz p5, :cond_11

    .line 10
    .line 11
    new-instance p6, Lzs30;

    .line 12
    .line 13
    const/16 p5, 0xb

    .line 14
    .line 15
    invoke-direct {p6, p5}, Lzs30;-><init>(I)V

    .line 16
    .line 17
    .line 18
    :cond_11
    move-object v0, p0

    .line 19
    move-object v1, p1

    .line 20
    move-object v2, p2

    .line 21
    move-object v3, p3

    .line 22
    move-object v4, p4

    .line 23
    move-object v6, p6

    .line 24
    invoke-virtual/range {v0 .. v6}, Ltv/twitch/android/feature/discovery/feed/rn/runtime/TwitchRNHost;->resumeHost$feature_discovery_feed_rn_release(Landroid/app/Activity;Lorc;Lrrv;Lc6i;ZLc6i;)V

    .line 25
    .line 26
    .line 27
    return-void
.end method

.method private static final resumeHost$lambda$0(Landroid/app/Activity;)Lkotlin/Unit;
    .registers 2

    .line 1
    sget-object v0, Ltv/twitch/android/feature/discovery/feed/rn/runtime/TwitchRNHost;->INSTANCE:Ltv/twitch/android/feature/discovery/feed/rn/runtime/TwitchRNHost;

    .line 2
    .line 3
    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    .line 4
    .line 5
    .line 6
    move-result-object p0

    .line 7
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 8
    .line 9
    .line 10
    invoke-direct {v0, p0}, Ltv/twitch/android/feature/discovery/feed/rn/runtime/TwitchRNHost;->reportContextActivityRepaired(Landroid/content/Context;)V

    .line 11
    .line 12
    .line 13
    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    .line 14
    .line 15
    return-object p0
.end method

.method private static final resumeHost$lambda$1(Landroid/app/Activity;)Lkotlin/Unit;
    .registers 2

    .line 1
    sget-object v0, Ltv/twitch/android/feature/discovery/feed/rn/runtime/TwitchRNHost;->INSTANCE:Ltv/twitch/android/feature/discovery/feed/rn/runtime/TwitchRNHost;

    .line 2
    .line 3
    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    .line 4
    .line 5
    .line 6
    move-result-object p0

    .line 7
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 8
    .line 9
    .line 10
    invoke-direct {v0, p0}, Ltv/twitch/android/feature/discovery/feed/rn/runtime/TwitchRNHost;->publishSurfaceResume(Landroid/content/Context;)V

    .line 11
    .line 12
    .line 13
    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    .line 14
    .line 15
    return-object p0
.end method

.method private static final resumeHost$lambda$2()Lkotlin/Unit;
    .registers 1

    .line 1
    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    .line 2
    .line 3
    return-object v0
.end method

.method private final returnPauseOwnershipToFragments()V
    .registers 1

    .line 1
    sget-object p0, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    .line 2
    .line 3
    sput-object p0, Ltv/twitch/android/feature/discovery/feed/rn/runtime/TwitchRNHost;->observerOwnsLifecycleCached:Ljava/lang/Boolean;

    .line 4
    .line 5
    return-void
.end method

.method public static synthetic s(Landroidx/fragment/app/s;Lrrv;)Lkotlin/Unit;
    .registers 2

    .line 1
    invoke-static {p0, p1}, Ltv/twitch/android/feature/discovery/feed/rn/runtime/TwitchRNHost;->pauseHost$lambda$0(Landroidx/fragment/app/s;Lrrv;)Lkotlin/Unit;

    .line 2
    .line 3
    .line 4
    move-result-object p0

    .line 5
    return-object p0
.end method

.method private static final setForegrounded$lambda$0(Landroid/app/Activity;)Lkotlin/Unit;
    .registers 10

    .line 1
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 2
    .line 3
    .line 4
    sget-object v0, Ltv/twitch/android/feature/discovery/feed/rn/runtime/TwitchRNHost;->INSTANCE:Ltv/twitch/android/feature/discovery/feed/rn/runtime/TwitchRNHost;

    .line 5
    .line 6
    sget-object v3, Ltv/twitch/android/feature/discovery/feed/rn/runtime/TwitchRNHost;->cachedReactHost:Lrrv;

    .line 7
    .line 8
    new-instance v4, Lbjv;

    .line 9
    .line 10
    const/4 v1, 0x1

    .line 11
    invoke-direct {v4, p0, v1}, Lbjv;-><init>(Landroid/app/Activity;I)V

    .line 12
    .line 13
    .line 14
    const/16 v7, 0x30

    .line 15
    .line 16
    const/4 v8, 0x0

    .line 17
    const/4 v2, 0x0

    .line 18
    const/4 v5, 0x0

    .line 19
    const/4 v6, 0x0

    .line 20
    move-object v1, p0

    .line 21
    invoke-static/range {v0 .. v8}, Ltv/twitch/android/feature/discovery/feed/rn/runtime/TwitchRNHost;->resumeHost$feature_discovery_feed_rn_release$default(Ltv/twitch/android/feature/discovery/feed/rn/runtime/TwitchRNHost;Landroid/app/Activity;Lorc;Lrrv;Lc6i;ZLc6i;ILjava/lang/Object;)V

    .line 22
    .line 23
    .line 24
    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    .line 25
    .line 26
    return-object p0
.end method

.method private static final setForegrounded$lambda$0$0(Landroid/app/Activity;)Lkotlin/Unit;
    .registers 2

    .line 1
    sget-object v0, Ltv/twitch/android/feature/discovery/feed/rn/runtime/TwitchRNHost;->INSTANCE:Ltv/twitch/android/feature/discovery/feed/rn/runtime/TwitchRNHost;

    .line 2
    .line 3
    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    .line 4
    .line 5
    .line 6
    move-result-object p0

    .line 7
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 8
    .line 9
    .line 10
    invoke-direct {v0, p0}, Ltv/twitch/android/feature/discovery/feed/rn/runtime/TwitchRNHost;->reportContextActivityRepaired(Landroid/content/Context;)V

    .line 11
    .line 12
    .line 13
    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    .line 14
    .line 15
    return-object p0
.end method

.method private static final setForegrounded$lambda$1(Lrrv;)Lkotlin/Unit;
    .registers 3

    .line 1
    invoke-interface {p0}, Lrrv;->getLifecycleState()Lcom/facebook/react/common/LifecycleState;

    .line 2
    .line 3
    .line 4
    move-result-object v0

    .line 5
    sget-object v1, Lcom/facebook/react/common/LifecycleState;->RESUMED:Lcom/facebook/react/common/LifecycleState;

    .line 6
    .line 7
    if-eq v0, v1, :cond_b

    .line 8
    .line 9
    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    .line 10
    .line 11
    return-object p0

    .line 12
    :cond_b
    invoke-interface {p0}, Lrrv;->onHostPause()V

    .line 13
    .line 14
    .line 15
    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    .line 16
    .line 17
    return-object p0
.end method


# virtual methods
.method public claimBackHandler(Landroid/app/Activity;Lorc;)V
    .registers 3

    .line 1
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 2
    .line 3
    .line 4
    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 5
    .line 6
    .line 7
    invoke-direct {p0, p2}, Ltv/twitch/android/feature/discovery/feed/rn/runtime/TwitchRNHost;->recordDisplacedBackHandler(Lorc;)V

    .line 8
    .line 9
    .line 10
    invoke-virtual {p0, p1, p2}, Ltv/twitch/android/feature/discovery/feed/rn/runtime/TwitchRNHost;->resumeHost(Landroid/app/Activity;Lorc;)V

    .line 11
    .line 12
    .line 13
    return-void
.end method

.method public final claimBackHandler$feature_discovery_feed_rn_release(Landroid/app/Activity;Lorc;Lrrv;)V
    .registers 13

    .line 1
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 2
    .line 3
    .line 4
    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 5
    .line 6
    .line 7
    invoke-direct {p0, p2}, Ltv/twitch/android/feature/discovery/feed/rn/runtime/TwitchRNHost;->recordDisplacedBackHandler(Lorc;)V

    .line 8
    .line 9
    .line 10
    new-instance v4, Lzs30;

    .line 11
    .line 12
    const/16 v0, 0xc

    .line 13
    .line 14
    invoke-direct {v4, v0}, Lzs30;-><init>(I)V

    .line 15
    .line 16
    .line 17
    const/16 v7, 0x30

    .line 18
    .line 19
    const/4 v8, 0x0

    .line 20
    const/4 v5, 0x0

    .line 21
    const/4 v6, 0x0

    .line 22
    move-object v0, p0

    .line 23
    move-object v1, p1

    .line 24
    move-object v2, p2

    .line 25
    move-object v3, p3

    .line 26
    invoke-static/range {v0 .. v8}, Ltv/twitch/android/feature/discovery/feed/rn/runtime/TwitchRNHost;->resumeHost$feature_discovery_feed_rn_release$default(Ltv/twitch/android/feature/discovery/feed/rn/runtime/TwitchRNHost;Landroid/app/Activity;Lorc;Lrrv;Lc6i;ZLc6i;ILjava/lang/Object;)V

    .line 27
    .line 28
    .line 29
    return-void
.end method

.method public final currentReactHost()Lrrv;
    .registers 1

    .line 1
    sget-object p0, Ltv/twitch/android/feature/discovery/feed/rn/runtime/TwitchRNHost;->cachedReactHost:Lrrv;

    .line 2
    .line 3
    return-object p0
.end method

.method public final freezeSourceSelection$feature_discovery_feed_rn_release(Lc6i;)Ltv/twitch/android/feature/discovery/feed/rn/runtime/RNSourceSelection;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lc6i;",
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
    invoke-interface {p1}, Lc6i;->invoke()Ljava/lang/Object;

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

.method public getResumedActivity()Landroid/app/Activity;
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

.method public final installForegroundObserver$feature_discovery_feed_rn_release(ZLc6i;Lkotlin/jvm/functions/Function1;)V
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(Z",
            "Lc6i;",
            "Lkotlin/jvm/functions/Function1;",
            ")V"
        }
    .end annotation

    .line 1
    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 2
    .line 3
    .line 4
    invoke-virtual {p3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 5
    .line 6
    .line 7
    sget-object v0, Ltv/twitch/android/feature/discovery/feed/rn/runtime/TwitchRNHost;->foregroundObserver:Ltv/twitch/android/feature/discovery/feed/rn/runtime/RNHostForegroundObserver;

    .line 8
    .line 9
    if-eqz v0, :cond_b

    .line 10
    .line 11
    goto :goto_d

    .line 12
    :cond_b
    if-nez p1, :cond_e

    .line 13
    .line 14
    :goto_d
    return-void

    .line 15
    :cond_e
    invoke-interface {p2}, Lc6i;->invoke()Ljava/lang/Object;

    .line 16
    .line 17
    .line 18
    move-result-object p1

    .line 19
    check-cast p1, Lrdn;

    .line 20
    .line 21
    if-nez p1, :cond_1a

    .line 22
    .line 23
    invoke-direct {p0}, Ltv/twitch/android/feature/discovery/feed/rn/runtime/TwitchRNHost;->returnPauseOwnershipToFragments()V

    .line 24
    .line 25
    .line 26
    return-void

    .line 27
    :cond_1a
    new-instance p2, Ltv/twitch/android/feature/discovery/feed/rn/runtime/RNHostForegroundObserver;

    .line 28
    .line 29
    new-instance v0, Ltv/twitch/android/feature/discovery/feed/rn/runtime/TwitchRNHost$installForegroundObserver$observer$1;

    .line 30
    .line 31
    invoke-direct {v0, p0}, Ltv/twitch/android/feature/discovery/feed/rn/runtime/TwitchRNHost$installForegroundObserver$observer$1;-><init>(Ljava/lang/Object;)V

    .line 32
    .line 33
    .line 34
    const/4 p0, 0x2

    .line 35
    const/4 v1, 0x0

    .line 36
    invoke-direct {p2, v0, v1, p0, v1}, Ltv/twitch/android/feature/discovery/feed/rn/runtime/RNHostForegroundObserver;-><init>(Lkotlin/jvm/functions/Function1;Lkotlin/jvm/functions/Function1;ILkotlin/jvm/internal/DefaultConstructorMarker;)V

    .line 37
    .line 38
    .line 39
    sput-object p2, Ltv/twitch/android/feature/discovery/feed/rn/runtime/TwitchRNHost;->foregroundObserver:Ltv/twitch/android/feature/discovery/feed/rn/runtime/RNHostForegroundObserver;

    .line 40
    .line 41
    new-instance p0, Lcf20;

    .line 42
    .line 43
    const/16 v0, 0x15

    .line 44
    .line 45
    invoke-direct {p0, v0, p1, p2}, Lcf20;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    .line 46
    .line 47
    .line 48
    invoke-interface {p3, p0}, Lkotlin/jvm/functions/Function1;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    .line 49
    .line 50
    .line 51
    return-void
.end method

.method public final installHostWiringForTesting$feature_discovery_feed_rn_release(Lrrv;Ltv/twitch/android/feature/discovery/feed/rn/runtime/RNHostForegroundObserver;Ljava/lang/Boolean;)V
    .registers 4

    .line 1
    sput-object p1, Ltv/twitch/android/feature/discovery/feed/rn/runtime/TwitchRNHost;->cachedReactHost:Lrrv;

    .line 2
    .line 3
    sput-object p2, Ltv/twitch/android/feature/discovery/feed/rn/runtime/TwitchRNHost;->foregroundObserver:Ltv/twitch/android/feature/discovery/feed/rn/runtime/RNHostForegroundObserver;

    .line 4
    .line 5
    const/4 p0, 0x0

    .line 6
    sput-object p0, Ltv/twitch/android/feature/discovery/feed/rn/runtime/TwitchRNHost;->resumedActivityRef:Ljava/lang/ref/WeakReference;

    .line 7
    .line 8
    sput-object p3, Ltv/twitch/android/feature/discovery/feed/rn/runtime/TwitchRNHost;->observerOwnsLifecycleCached:Ljava/lang/Boolean;

    .line 9
    .line 10
    return-void
.end method

.method public final isCurrentHostActivity$feature_discovery_feed_rn_release(Landroid/app/Activity;)Z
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

.method public final isRuntimeLanguageStale$feature_discovery_feed_rn_release(Ljava/lang/String;)Z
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

.method public final markResumed$feature_discovery_feed_rn_release(Landroid/app/Activity;)V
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

.method public final markRuntimeLanguage$feature_discovery_feed_rn_release(Ljava/lang/String;)V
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

.method public final observerOwnsLifecycle$feature_discovery_feed_rn_release(Landroid/content/Context;)Z
    .registers 3

    .line 1
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 2
    .line 3
    .line 4
    sget-object v0, Ltv/twitch/android/feature/discovery/feed/rn/runtime/TwitchRNHost;->observerOwnsLifecycleCached:Ljava/lang/Boolean;

    .line 5
    .line 6
    if-eqz v0, :cond_c

    .line 7
    .line 8
    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    .line 9
    .line 10
    .line 11
    move-result p0

    .line 12
    return p0

    .line 13
    :cond_c
    invoke-direct {p0, p1}, Ltv/twitch/android/feature/discovery/feed/rn/runtime/TwitchRNHost;->resolveObserverOwnsLifecycle(Landroid/content/Context;)Z

    .line 14
    .line 15
    .line 16
    move-result p0

    .line 17
    invoke-static {p0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    .line 18
    .line 19
    .line 20
    move-result-object p1

    .line 21
    sput-object p1, Ltv/twitch/android/feature/discovery/feed/rn/runtime/TwitchRNHost;->observerOwnsLifecycleCached:Ljava/lang/Boolean;

    .line 22
    .line 23
    return p0
.end method

.method public final overrideReactNativeFeatureFlags$feature_discovery_feed_rn_release(Lkotlin/jvm/functions/Function1;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lkotlin/jvm/functions/Function1;",
            ")V"
        }
    .end annotation

    .line 1
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 2
    .line 3
    .line 4
    new-instance p0, Ltv/twitch/android/feature/discovery/feed/rn/runtime/TwitchRNFeatureFlags;

    .line 5
    .line 6
    invoke-direct {p0}, Ltv/twitch/android/feature/discovery/feed/rn/runtime/TwitchRNFeatureFlags;-><init>()V

    .line 7
    .line 8
    .line 9
    new-instance v0, Lhtv;

    .line 10
    .line 11
    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    .line 12
    .line 13
    .line 14
    invoke-static {p0}, Lcom/facebook/react/internal/featureflags/ReactNativeFeatureFlagsCxxInterop;->dangerouslyForceOverride(Ljava/lang/Object;)Ljava/lang/String;

    .line 15
    .line 16
    .line 17
    move-result-object p0

    .line 18
    sput-object v0, Lphs;->b:Lhtv;

    .line 19
    .line 20
    if-eqz p0, :cond_18

    .line 21
    .line 22
    invoke-interface {p1, p0}, Lkotlin/jvm/functions/Function1;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    .line 23
    .line 24
    .line 25
    :cond_18
    return-void
.end method

.method public pauseHost(Landroidx/fragment/app/s;)V
    .registers 5

    .line 1
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 2
    .line 3
    .line 4
    invoke-virtual {p0, p1}, Ltv/twitch/android/feature/discovery/feed/rn/runtime/TwitchRNHost;->observerOwnsLifecycle$feature_discovery_feed_rn_release(Landroid/content/Context;)Z

    .line 5
    .line 6
    .line 7
    move-result v0

    .line 8
    sget-object v1, Ltv/twitch/android/feature/discovery/feed/rn/runtime/TwitchRNHost;->hostPause:Ltv/twitch/android/feature/discovery/feed/rn/runtime/RNDeferredHostPause;

    .line 9
    .line 10
    sget-object v2, Ltv/twitch/android/feature/discovery/feed/rn/runtime/TwitchRNHost;->cachedReactHost:Lrrv;

    .line 11
    .line 12
    invoke-virtual {p0, p1, v0, v1, v2}, Ltv/twitch/android/feature/discovery/feed/rn/runtime/TwitchRNHost;->pauseHost$feature_discovery_feed_rn_release(Landroidx/fragment/app/s;ZLtv/twitch/android/feature/discovery/feed/rn/runtime/RNDeferredHostPause;Lrrv;)V

    .line 13
    .line 14
    .line 15
    return-void
.end method

.method public final pauseHost$feature_discovery_feed_rn_release(Landroidx/fragment/app/s;ZLtv/twitch/android/feature/discovery/feed/rn/runtime/RNDeferredHostPause;Lrrv;)V
    .registers 5

    .line 1
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 2
    .line 3
    .line 4
    invoke-virtual {p3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 5
    .line 6
    .line 7
    if-eqz p2, :cond_9

    .line 8
    .line 9
    return-void

    .line 10
    :cond_9
    new-instance p0, Lcf20;

    .line 11
    .line 12
    const/16 p2, 0x16

    .line 13
    .line 14
    invoke-direct {p0, p2, p1, p4}, Lcf20;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    .line 15
    .line 16
    .line 17
    invoke-virtual {p3, p0}, Ltv/twitch/android/feature/discovery/feed/rn/runtime/RNDeferredHostPause;->pauseOrDefer(Lc6i;)V

    .line 18
    .line 19
    .line 20
    return-void
.end method

.method public prewarm(Landroid/content/Context;)Z
    .registers 4

    .line 1
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 2
    .line 3
    .line 4
    new-instance v0, Lez30;

    .line 5
    .line 6
    const/4 v1, 0x4

    .line 7
    invoke-direct {v0, v1}, Lez30;-><init>(I)V

    .line 8
    .line 9
    .line 10
    new-instance v1, Ltv/twitch/android/feature/discovery/feed/rn/runtime/TwitchRNHost$prewarm$2;

    .line 11
    .line 12
    invoke-direct {v1, p0}, Ltv/twitch/android/feature/discovery/feed/rn/runtime/TwitchRNHost$prewarm$2;-><init>(Ljava/lang/Object;)V

    .line 13
    .line 14
    .line 15
    invoke-virtual {p0, p1, v0, v1}, Ltv/twitch/android/feature/discovery/feed/rn/runtime/TwitchRNHost;->prewarm$feature_discovery_feed_rn_release(Landroid/content/Context;Lc6i;Lkotlin/jvm/functions/Function1;)Z

    .line 16
    .line 17
    .line 18
    move-result p0

    .line 19
    return p0
.end method

.method public final prewarm$feature_discovery_feed_rn_release(Landroid/content/Context;Lc6i;Lkotlin/jvm/functions/Function1;)Z
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Lc6i;",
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
    check-cast p0, Lrrv;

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
    invoke-interface {p2}, Lc6i;->invoke()Ljava/lang/Object;

    .line 21
    .line 22
    .line 23
    invoke-interface {p0}, Lrrv;->start()Lcom/facebook/react/interfaces/TaskInterface;

    .line 24
    .line 25
    .line 26
    const/4 p0, 0x1

    .line 27
    return p0
.end method

.method public reactHost(Landroid/content/Context;)Lrrv;
    .registers 5

    .line 1
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 2
    .line 3
    .line 4
    invoke-virtual {p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    .line 5
    .line 6
    .line 7
    move-result-object p1

    .line 8
    new-instance v0, Lg5h;

    .line 9
    .line 10
    const/4 v1, 0x2

    .line 11
    invoke-direct {v0, p1, v1}, Lg5h;-><init>(Landroid/content/Context;I)V

    .line 12
    .line 13
    .line 14
    new-instance v1, Lg5h;

    .line 15
    .line 16
    const/4 v2, 0x3

    .line 17
    invoke-direct {v1, p1, v2}, Lg5h;-><init>(Landroid/content/Context;I)V

    .line 18
    .line 19
    .line 20
    invoke-virtual {p0, v0, v1}, Ltv/twitch/android/feature/discovery/feed/rn/runtime/TwitchRNHost;->reactHost$feature_discovery_feed_rn_release(Lc6i;Lc6i;)Lrrv;

    .line 21
    .line 22
    .line 23
    move-result-object p0

    .line 24
    return-object p0
.end method

.method public final reactHost$feature_discovery_feed_rn_release(Lc6i;Lc6i;)Lrrv;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lc6i;",
            "Lc6i;",
            ")",
            "Lrrv;"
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
    invoke-interface {p1}, Lc6i;->invoke()Ljava/lang/Object;

    .line 8
    .line 9
    .line 10
    move-result-object p0

    .line 11
    check-cast p0, Ljava/lang/Thread;

    .line 12
    .line 13
    invoke-interface {p2}, Lc6i;->invoke()Ljava/lang/Object;

    .line 14
    .line 15
    .line 16
    move-result-object p1

    .line 17
    check-cast p1, Lrrv;

    .line 18
    .line 19
    invoke-virtual {p0}, Ljava/lang/Thread;->join()V

    .line 20
    .line 21
    .line 22
    return-object p1
.end method

.method public releaseBackHandler(Lorc;)V
    .registers 4

    .line 1
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 2
    .line 3
    .line 4
    sget-object p0, Ltv/twitch/android/feature/discovery/feed/rn/runtime/TwitchRNHost;->displacedBackHandlers:Ljava/util/WeakHashMap;

    .line 5
    .line 6
    invoke-virtual {p0, p1}, Ljava/util/WeakHashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 7
    .line 8
    .line 9
    move-result-object p0

    .line 10
    check-cast p0, Lorc;

    .line 11
    .line 12
    sget-object v0, Ltv/twitch/android/feature/discovery/feed/rn/runtime/TwitchRNHost;->backTargetRef:Ljava/lang/ref/WeakReference;

    .line 13
    .line 14
    const/4 v1, 0x0

    .line 15
    if-eqz v0, :cond_17

    .line 16
    .line 17
    invoke-virtual {v0}, Ljava/lang/ref/Reference;->get()Ljava/lang/Object;

    .line 18
    .line 19
    .line 20
    move-result-object v0

    .line 21
    check-cast v0, Lorc;

    .line 22
    .line 23
    goto :goto_18

    .line 24
    :cond_17
    move-object v0, v1

    .line 25
    :goto_18
    if-ne v0, p1, :cond_23

    .line 26
    .line 27
    if-eqz p0, :cond_21

    .line 28
    .line 29
    new-instance v1, Ljava/lang/ref/WeakReference;

    .line 30
    .line 31
    invoke-direct {v1, p0}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    .line 32
    .line 33
    .line 34
    :cond_21
    sput-object v1, Ltv/twitch/android/feature/discovery/feed/rn/runtime/TwitchRNHost;->backTargetRef:Ljava/lang/ref/WeakReference;

    .line 35
    .line 36
    :cond_23
    return-void
.end method

.method public releasePauseDeferral(Ltv/twitch/android/feature/discovery/feed/rn/runtime/RNDeferredHostPause$DeferPolicy;)V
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

.method public final resetCookieSanitizeForTesting$feature_discovery_feed_rn_release()V
    .registers 2

    .line 1
    sget-object p0, Ltv/twitch/android/feature/discovery/feed/rn/runtime/TwitchRNHost;->cookieSanitizeLock:Ljava/lang/Object;

    .line 2
    .line 3
    monitor-enter p0

    .line 4
    const/4 v0, 0x0

    .line 5
    :try_start_4
    sput-object v0, Ltv/twitch/android/feature/discovery/feed/rn/runtime/TwitchRNHost;->cookieSanitize:Ljava/lang/Thread;
    :try_end_6
    .catchall {:try_start_4 .. :try_end_6} :catchall_8

    .line 6
    .line 7
    monitor-exit p0

    .line 8
    return-void

    .line 9
    :catchall_8
    move-exception v0

    .line 10
    monitor-exit p0

    .line 11
    throw v0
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

.method public resumeHost(Landroid/app/Activity;Lorc;)V
    .registers 10

    .line 1
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 2
    .line 3
    .line 4
    sget-object v3, Ltv/twitch/android/feature/discovery/feed/rn/runtime/TwitchRNHost;->cachedReactHost:Lrrv;

    .line 5
    .line 6
    new-instance v4, Liz40;

    .line 7
    .line 8
    const/4 v0, 0x0

    .line 9
    invoke-direct {v4, p1, v0}, Liz40;-><init>(Landroid/app/Activity;I)V

    .line 10
    .line 11
    .line 12
    invoke-virtual {p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    .line 13
    .line 14
    .line 15
    move-result-object v0

    .line 16
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 17
    .line 18
    .line 19
    invoke-virtual {p0, v0}, Ltv/twitch/android/feature/discovery/feed/rn/runtime/TwitchRNHost;->observerOwnsLifecycle$feature_discovery_feed_rn_release(Landroid/content/Context;)Z

    .line 20
    .line 21
    .line 22
    move-result v5

    .line 23
    new-instance v6, Liz40;

    .line 24
    .line 25
    const/4 v0, 0x1

    .line 26
    invoke-direct {v6, p1, v0}, Liz40;-><init>(Landroid/app/Activity;I)V

    .line 27
    .line 28
    .line 29
    move-object v0, p0

    .line 30
    move-object v1, p1

    .line 31
    move-object v2, p2

    .line 32
    invoke-virtual/range {v0 .. v6}, Ltv/twitch/android/feature/discovery/feed/rn/runtime/TwitchRNHost;->resumeHost$feature_discovery_feed_rn_release(Landroid/app/Activity;Lorc;Lrrv;Lc6i;ZLc6i;)V

    .line 33
    .line 34
    .line 35
    return-void
.end method

.method public final resumeHost$feature_discovery_feed_rn_release(Landroid/app/Activity;Lorc;Lrrv;Lc6i;ZLc6i;)V
    .registers 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/app/Activity;",
            "Lorc;",
            "Lrrv;",
            "Lc6i;",
            "Z",
            "Lc6i;",
            ")V"
        }
    .end annotation

    .line 1
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 2
    .line 3
    .line 4
    invoke-virtual {p4}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 5
    .line 6
    .line 7
    invoke-virtual {p6}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 8
    .line 9
    .line 10
    sget-object v0, Ltv/twitch/android/feature/discovery/feed/rn/runtime/TwitchRNHost;->hostPause:Ltv/twitch/android/feature/discovery/feed/rn/runtime/RNDeferredHostPause;

    .line 11
    .line 12
    invoke-virtual {v0}, Ltv/twitch/android/feature/discovery/feed/rn/runtime/RNDeferredHostPause;->discardDeferred()V

    .line 13
    .line 14
    .line 15
    if-nez p3, :cond_11

    .line 16
    .line 17
    goto :goto_2e

    .line 18
    :cond_11
    invoke-virtual {p0, p1}, Ltv/twitch/android/feature/discovery/feed/rn/runtime/TwitchRNHost;->markResumed$feature_discovery_feed_rn_release(Landroid/app/Activity;)V

    .line 19
    .line 20
    .line 21
    if-eqz p2, :cond_23

    .line 22
    .line 23
    new-instance v0, Ljava/lang/ref/WeakReference;

    .line 24
    .line 25
    invoke-direct {v0, p2}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    .line 26
    .line 27
    .line 28
    sput-object v0, Ltv/twitch/android/feature/discovery/feed/rn/runtime/TwitchRNHost;->backTargetRef:Ljava/lang/ref/WeakReference;

    .line 29
    .line 30
    sget-object p2, Ltv/twitch/android/feature/discovery/feed/rn/runtime/TwitchRNHost;->forwardingBackHandler:Lorc;

    .line 31
    .line 32
    invoke-interface {p3, p1, p2}, Lrrv;->onHostResume(Landroid/app/Activity;Lorc;)V

    .line 33
    .line 34
    .line 35
    goto :goto_26

    .line 36
    :cond_23
    invoke-interface {p3, p1}, Lrrv;->onHostResume(Landroid/app/Activity;)V

    .line 37
    .line 38
    .line 39
    :goto_26
    invoke-direct {p0, p3, p1, p4}, Ltv/twitch/android/feature/discovery/feed/rn/runtime/TwitchRNHost;->repairContextActivity(Lrrv;Landroid/app/Activity;Lc6i;)V

    .line 40
    .line 41
    .line 42
    if-eqz p5, :cond_2e

    .line 43
    .line 44
    invoke-interface {p6}, Lc6i;->invoke()Ljava/lang/Object;

    .line 45
    .line 46
    .line 47
    :cond_2e
    :goto_2e
    return-void
.end method

.method public final setForegrounded$feature_discovery_feed_rn_release(Z)V
    .registers 8

    .line 58
    sget-object v2, Ltv/twitch/android/feature/discovery/feed/rn/runtime/TwitchRNHost;->cachedReactHost:Lrrv;

    .line 59
    sget-object v3, Ltv/twitch/android/feature/discovery/feed/rn/runtime/TwitchRNHost;->hostPause:Ltv/twitch/android/feature/discovery/feed/rn/runtime/RNDeferredHostPause;

    .line 60
    new-instance v4, Ltv/twitch/android/feature/discovery/feed/rn/runtime/TwitchRNHost$setForegrounded$1;

    invoke-direct {v4, p0}, Ltv/twitch/android/feature/discovery/feed/rn/runtime/TwitchRNHost$setForegrounded$1;-><init>(Ljava/lang/Object;)V

    new-instance v5, Lcn40;

    const/16 v0, 0x14

    invoke-direct {v5, v0}, Lcn40;-><init>(I)V

    move-object v0, p0

    move v1, p1

    .line 61
    invoke-virtual/range {v0 .. v5}, Ltv/twitch/android/feature/discovery/feed/rn/runtime/TwitchRNHost;->setForegrounded$feature_discovery_feed_rn_release(ZLrrv;Ltv/twitch/android/feature/discovery/feed/rn/runtime/RNDeferredHostPause;Lc6i;Lkotlin/jvm/functions/Function1;)V

    return-void
.end method

.method public final setForegrounded$feature_discovery_feed_rn_release(ZLrrv;Ltv/twitch/android/feature/discovery/feed/rn/runtime/RNDeferredHostPause;Lc6i;Lkotlin/jvm/functions/Function1;)V
    .registers 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(Z",
            "Lrrv;",
            "Ltv/twitch/android/feature/discovery/feed/rn/runtime/RNDeferredHostPause;",
            "Lc6i;",
            "Lkotlin/jvm/functions/Function1;",
            ")V"
        }
    .end annotation

    .line 1
    invoke-virtual {p3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 2
    .line 3
    .line 4
    invoke-virtual {p4}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 5
    .line 6
    .line 7
    invoke-virtual {p5}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 8
    .line 9
    .line 10
    if-nez p2, :cond_c

    .line 11
    .line 12
    goto :goto_2e

    .line 13
    :cond_c
    invoke-interface {p2}, Lrrv;->getLifecycleState()Lcom/facebook/react/common/LifecycleState;

    .line 14
    .line 15
    .line 16
    move-result-object p0

    .line 17
    sget-object v0, Lcom/facebook/react/common/LifecycleState;->RESUMED:Lcom/facebook/react/common/LifecycleState;

    .line 18
    .line 19
    if-ne p0, v0, :cond_16

    .line 20
    .line 21
    const/4 p0, 0x1

    .line 22
    goto :goto_17

    .line 23
    :cond_16
    const/4 p0, 0x0

    .line 24
    :goto_17
    if-eqz p1, :cond_2c

    .line 25
    .line 26
    if-eqz p0, :cond_1f

    .line 27
    .line 28
    invoke-virtual {p3}, Ltv/twitch/android/feature/discovery/feed/rn/runtime/RNDeferredHostPause;->discardDeferred()V

    .line 29
    .line 30
    .line 31
    return-void

    .line 32
    :cond_1f
    invoke-interface {p4}, Lc6i;->invoke()Ljava/lang/Object;

    .line 33
    .line 34
    .line 35
    move-result-object p0

    .line 36
    check-cast p0, Landroid/app/Activity;

    .line 37
    .line 38
    if-nez p0, :cond_28

    .line 39
    .line 40
    goto :goto_2e

    .line 41
    :cond_28
    invoke-interface {p5, p0}, Lkotlin/jvm/functions/Function1;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    .line 42
    .line 43
    .line 44
    return-void

    .line 45
    :cond_2c
    if-nez p0, :cond_2f

    .line 46
    .line 47
    :goto_2e
    return-void

    .line 48
    :cond_2f
    new-instance p0, Lsl40;

    .line 49
    .line 50
    const/4 p1, 0x7

    .line 51
    invoke-direct {p0, p2, p1}, Lsl40;-><init>(Ljava/lang/Object;I)V

    .line 52
    .line 53
    .line 54
    invoke-virtual {p3, p0}, Ltv/twitch/android/feature/discovery/feed/rn/runtime/RNDeferredHostPause;->pauseOrDefer(Lc6i;)V

    .line 55
    .line 56
    .line 57
    return-void
.end method

.method public setPauseDeferPolicy(Ltv/twitch/android/feature/discovery/feed/rn/runtime/RNDeferredHostPause$DeferPolicy;)V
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

.method public final startCookieSanitizeOnce$feature_discovery_feed_rn_release(Ljava/lang/Runnable;)Ljava/lang/Thread;
    .registers 4

    .line 1
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 2
    .line 3
    .line 4
    sget-object p0, Ltv/twitch/android/feature/discovery/feed/rn/runtime/TwitchRNHost;->cookieSanitizeLock:Ljava/lang/Object;

    .line 5
    .line 6
    monitor-enter p0

    .line 7
    :try_start_6
    sget-object v0, Ltv/twitch/android/feature/discovery/feed/rn/runtime/TwitchRNHost;->cookieSanitize:Ljava/lang/Thread;

    .line 8
    .line 9
    if-nez v0, :cond_19

    .line 10
    .line 11
    new-instance v0, Ljava/lang/Thread;

    .line 12
    .line 13
    const-string v1, "rn-cookie-sanitize"

    .line 14
    .line 15
    invoke-direct {v0, p1, v1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    .line 16
    .line 17
    .line 18
    sput-object v0, Ltv/twitch/android/feature/discovery/feed/rn/runtime/TwitchRNHost;->cookieSanitize:Ljava/lang/Thread;

    .line 19
    .line 20
    invoke-virtual {v0}, Ljava/lang/Thread;->start()V
    :try_end_16
    .catchall {:try_start_6 .. :try_end_16} :catchall_17

    .line 21
    .line 22
    .line 23
    goto :goto_19

    .line 24
    :catchall_17
    move-exception p1

    .line 25
    goto :goto_1b

    .line 26
    :cond_19
    :goto_19
    monitor-exit p0

    .line 27
    return-object v0

    .line 28
    :goto_1b
    monitor-exit p0

    .line 29
    throw p1
.end method
