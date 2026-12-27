# TwouichDroid 31.7.0 (ex-« PurpleTV 31.7.0 ») — Twitch 31.7.0 patched (Lurk 1.15.0)

> **Version française / French version** : [README.md](README.md)

> **Public repository** : https://github.com/Endymi0n74/TwouichDroid — release [`v31.7.0`](https://github.com/Endymi0n74/TwouichDroid/releases/tag/v31.7.0)
> (APK `twouichdroid-31.7.0-lurk-1.15.0.apk` + `SHA256SUMS.txt`). Installation : `adb install -r twouichdroid-31.7.0-lurk-1.15.0.apk`.
> Independent project, not affiliated with Twitch Interactive, Inc.: Twitch 31.7.0 re-signed, Lurk 1.15.0
> patches (`jordanwoodson/lurk-morphe-patches`, GPLv3) and dex fixes described below. The signing key
> (`morphe.keystore`) is not published: do not distribute it.

« TwouichDroid 31.7.0 » = **Twitch 31.7.0** (original APK `tv.twitch.android.app`, versionCode 3107006, arm64-v8a)
re-signed after applying **51 patches** from the **lurk-morphe-patches 1.15.0** bundle (latest version targeting
Twitch 31.7.0) with **Morphe Desktop 2.8.0** — including **« Change app name »** (display name **TwouichDroid**) and
**« Clone app »** (package **com.twouich.droid**) — then dex fixes (27/12, see « Dex fixes 27/12 »,
« VOD and subscriber-only highlights (TwitchVodUnlock fix) » and « Seeks and quality in blocked videos»).

- TwouichDroid APK : `twouichdroid-31.7.0-lurk-1.15.0.apk` (140 539 385 o, SHA-256 `f5582d6528d4d354a97620f569b0d64b7b5f1a4f770d66238df20129c90a3964`)
  — published as asset of GitHub release `v31.7.0` : https://github.com/Endymi0n74/TwouichDroid/releases/tag/v31.7.0
  (repository : https://github.com/Endymi0n74/TwouichDroid, see « Files »). Build of 27/12 21:33 (VOD and
  subscriber-only highlights unlocked), installed via `adb install -r` on BlueStacks
  (data from 20:33 and 17:39 builds preserved, same data). Replaces builds from 17:39 (`e8470f27…`,
  140 346 873 o, without VOD unlock) and from 20:33 (`98995850…`, VOD archives unlocked but not highlights : see
  « Highlights »). The old Twitch (`tv.twitch.android.app`) had been uninstalled by the user at 18:12:31 via
  the Android uninstaller screen ; see « What's broken / limits » for the 20:14–20:29 incident. Voir « TwouichDroid :
  name and package (27/12 evening) » and « Connection, preheating and VOD (27/12 evening) ».

- Old APK (package `tv.twitch.android.app`, name « Twitch ») : `twitch-31.7.0-lurk-1.15.0.apk` (140 346 873 o,
  SHA-256 `805904fe79674309ce10ae9d4650d9d1816de85409402a9644c8f144593cf387`) — corrected version of 27/12 11:27,
  installed on BlueStacks (session `compte de test` preserved) until 27/12 18:12, time of its uninstallation via the Android
  uninstaller screen. Build with 49 patches (without Change app name nor Clone app).

- Installed only on **BlueStacks** (Android 13 ; adb `127.0.0.1:5555` or `emulator-5554` depending on session) — nothing
  has been touched on the phone. The old BlueStacks PurpleTV 31.0.0_BETA has been uninstalled (same package, different
  signature). The BlueStacks app « Twouich » (`com.s0und.s0undtv`) has not been touched.

- This is not PurpleTV code (its public source stops at Twitch 24.8 and its maintained suite PurpleTV-ReVive refuses ad
  blocking) : it is Twitch 31.7.0 + Lurk patches (ads, VOD, 7TV/BTTV/FFZ, chat, player). The old app was called
  **Twitch** ; the new build is called **TwouichDroid**, purple Lurk icon.

- Tested **without account** (guest mode) then **connected** (old package) : the session opened by the user around 11:17
  was preserved by the update ; with the corrected APK the app starts connected and works (see « Dex fixes 27/12 »).
  TwouichDroid (new package) starts **disconnected** : see its dedicated section.

## TwouichDroid : name and package (27/12 evening)

Requested change : rename the app to **TwouichDroid** (display name + package). The Lurk bundle has two patches for this,
disabled by default, activated in `twouichdroid-options.json` (51 patches total) :

- **Change app name** : `appName=TwouichDroid` → `app_name` string (name under the icon and in Android settings).
- **Clone app** : `packageName=com.twouich.droid` → manifest (package, authorities, taskAffinity, permission names) ;
  the app installs **beside** Twitch, with its own data. Compared to the old APK (`twitch-31.7.0-lurk-1.15.0.apk`),
  only `AndroidManifest.xml`, `resources.arsc` and `classes2.dex` differ (`classes2.dex` : VOD unlock and
  subscriber-only highlights fixes added at 20:33 and 21:33 ; other `classes*.dex` are identical byte for byte) and 6 constants
  `tv.twitch.android.app…` remain in the code (see « What's broken / limits »). `build.sh` uses this options file
  (`--options-file`) ; dex fixes (`fixes/apply-fixes.sh`) are applied after Morphe. Installed : `twouichdroid-31.7.0-lurk-1.15.0.apk`
  (SHA-256 `f5582d6528d4d354a97620f569b0d64b7b5f1a4f770d66238df20129c90a3964`, 140 539 385 o), same key `CN=Morphe`.
  `adb install -r` OK : `com.twouich.droid`, versionName 31.7.0, versionCode 3107006, only Twitch/TwouichDroid
  package installed (with `com.s0und.s0undtv`).

Verified on BlueStacks (27/12 17:39–17:56, 6 cold launches + navigation) :

| Point | Observation |
|---|---|
| Display name | « TwouichDroid » under the Lurk icon, in the apps drawer next to « Twitch » at that time (`preuves/capture-twouichdroid-lanceur.png`). After the old Twitch uninstallation : only Twouich and TwouichDroid (`preuves/capture-twouichdroid-lanceur-apres-desinstallation.png`). |
| Home (guest) | Tabs Live / Clips, live cards at bottom : Home / Browse / Create / Activity / Connect (`preuves/capture-twouichdroid-accueil-invite.png`). |
| Connection | Connection tab → « Join millions of viewers » → Connect → « Connect to Twitch » screen (Username, Password, Connect, Continue with Google / Amazon / Apple ; message « We couldn't find an eligible Google account on this device. »). `SECURE` window : black screenshot, text read in accessibility tree (`preuves/ui-twouichdroid-connexion.xml`). **Account connection not tested** at that moment (no credentials ; new app = session not restored) ; the user connected to account `compte de test` around 18:43 (see « Connection, preheating and VOD (27/12 evening) »). |
| Live (guest) | JLTomy live opened as guest (live preview), 0 error (`preuves/capture-twouichdroid-live-invite.png`). |
| Lurk settings | Connection → gear top right → Settings → Lurk : « Lurk settings » screen, « v1.15.0 · Twitch 31.7.0 », search OK (e.g. « VOD » → VOD chapters ON, VOD skip interval « Twitch's default (-10 s, +30 s) »). Switches seen scrolling (48) and by search, at values of a fresh installation : Block client ads, Block display ads, Avoid stitched ads, Mute stitched ads, VOD chapters, Chat appearance ON ; 7TV / BetterTTV / FrankerFaceZ emotes, Anonymous chat, Auto-claim Drops / channel points, Emote and badge info, Emotes in the picker OFF (`preuves/capture-twouichdroid-lurk-settings.png`). Lurk settings of the old app (7TV/BTTV/FFZ enabled) are **not** restored. |

| Links | **With both apps (17:56)** : `twitch://stream/mynthos` and `https://twitch.tv/mynthos` → Android selector
« Open with : Twitch / TwouichDroid » (`ResolverActivity`) ; TwouichDroid chosen (« Once only ») → Mynthos channel opened
in `com.twouich.droid` (same pid, 0 error ; `preuves/capture-twouichdroid-choix-lien.png`). **After the old Twitch
uninstallation (18:20)** : `twitch://stream/mynthos` resolves directly to TwouichDroid (`LandingActivity`, `isDefault=true`)
and opens the Mynthos channel (0 error ; `preuves/capture-twouichdroid-lien-direct-mynthos.png`) ; `https://twitch.tv/mynthos`
still goes through the selector (browser / TwouichDroid). |
| « Lurk settings » shortcut | Present for `com.twouich.droid` (id `lurk_settings`, target `…settings.SettingsActivity`) ; the BlueStacks launcher
only displays its usual menu on long press (Info / Desktop shortcut / Uninstall) : not tested from the icon. |
| React Native preheating | **Not triggered** : `rn-host-prewarm` thread absent from 5 cold launches surveyed (the 1st was not surveyed),
  `preload-holder` never seen, 0 `ReactNativeJS` line on 6, 0 error (*) in 6 logs (1459–2024 lines each). The app is
  **disconnected** : the home is the native feed (Live / Clips), the React Native feed `TwitchRNDiscoveryFeed` does not load.
  Comparison on 27/12 at 17:51, the old app still installed and connected (`tv.twitch.android.app`, pid 12771) : it loads the RN feed
  (216 `ReactNativeJS` lines, `Running \"TwitchRNDiscoveryFeed\"`, `preload-holder` thread seen at 17:51:53). Preheating and
  `libreactnative.so` crash were therefore to be re-verified after connection : **checked on 27/12 at 19:22**, RN preheating and
  Home RN OK in connected TwouichDroid (see « Connection, preheating and VOD (27/12 evening) »). |

(*) errors = `rn-host-prewarm` / `SoLoaderDSONotFound` / `FATAL EXCEPTION` / `VerifyError` /
  `libreactnative.so` / `UnsatisfiedLinkError` / `ANR in` / `Fatal signal` in logcat.

### What's broken / limits (TwouichDroid)

- **Session and settings not restored** : new package = new data. Must reconnect to account and
  redo Lurk settings (including 7TV / BTTV / FFZ emotes, OFF by default). The user reconnected to account `compte de test`
  around 18:43 ; TwouichDroid Lurk settings remained the default of a fresh installation.
- **`twitch://…` and `twitch.tv/…` links** : Android selector when both apps are installed (observed at 17:56).
  Since the old Twitch uninstallation (18:12), `twitch://stream/mynthos` goes directly to TwouichDroid ;
  `https://twitch.tv/…` still asks for the choice (browser or TwouichDroid).
- **Remaining `tv.twitch.android.app` constants in dex** (6 constants, not changed by Clone app) : device
  identifiers/ad (`AdEdgeApi`, `kg`, `vb3`), analytics « Bundle ID » (`hjx`), Firebase notification « Fix notifications »
  header (`TwitchNotifications.firebaseHeader`, which returns `tv.twitch.android.app` when Fix notifications is ON) and a
  test activity (`…consumer.TwitchPortalViewTestActivity`). No crash observed ; push notifications not tested.
- **Not tested** : Google sign-in, Amazon, Apple, push notifications. Twitch account connection in TwouichDroid
  has not been done by me : the user connected around 18:43 (see « Connection, preheating and VOD (27/12 evening) »).
  Known risks : Google sign-in linked to package + official OAuth client signature ; the « Clone app » patch warns that
  Amazon connection and verified app links may stop working after re-signature.
- **Old app uninstalled during testing** : it was installed and intact during comparison (relunched at 17:51 : connected,
  RN feed loaded, 0 error), then uninstalled on BlueStacks at 18:12:31 via the Android uninstaller screen (touch interaction ;
  not one of my commands). Its session `compte de test` is lost on this side ; the old APK remains in the project folder.
  Only `com.twouich.droid` and `com.s0und.s0undtv` remain installed.
- Journals and captures : `preuves/logcat-twouichdroid-17h39-17h56.txt` (+ captures cited above and
  `capture-twouichdroid-lanceur-apres-desinstallation.png`, `capture-twouichdroid-lien-direct-mynthos.png`) ; for 27/12 evening :
  `preuves/logcat-twouichdroid-19h22-19h31-connexion-vod.txt`,
  `preuves/logcat-twouichdroid-20h33-20h34-vod-debloquee.txt` and captures `capture-twouichdroid-19h22-…` to
  `capture-twouichdroid-20h34-…` (see « Connection, preheating and VOD (27/12 evening) »).
- **Incident during my VOD fix tests (20:14–20:29)** : an `adb install -r` mistakenly targeted the non-cloned APK
  (`tv.twitch.android.app`, Twitch 31.7.0 with Lurk patches but without renaming) and therefore reinstalled the old
  Twitch on BlueStacks ; I uninstalled it at 20:29. Final verified state (`pm list packages`) : `com.twouich.droid`
  only on the Twitch/TwouichDroid side ; the app Twouich (`com.s0und.s0undtv`) was not touched. Data from the old Twitch,
  uninstalled at 18:12, were not restored (old app session `compte de test` not retrieved).

## Connection, preheating and VOD (27/12 evening)

- **Connection** : the user connected to account `compte de test` in TwouichDroid around 18:43 (app connection screen ;
  not one of my actions).
- **React Native preheating, connected (19:22)** : cold launch (force-stop then `monkey`, pid 25650) ; scan
  `/data/local/tmp/scan_twouich.sh` (thread names read from `/proc/<pid>/task/*/comm` during 15 s) :
  `rn-host-prewarm` seen at 19:22:48, `preload-holder` at 19:22:52 (`preuves/scan-twouichdroid-19h22-threads.txt`) ;
  logcat : 199 `ReactNativeJS` lines including `Running \"TwitchRNDiscoveryFeed\"` at 19:22:49, 0 error (*) on 1973 lines ;
  `preuves/capture-twouichdroid-19h22-accueil-connecte.png`. React Native preheating and Home RN therefore work in
  connected TwouichDroid (build installed at that time : 17:39, without the VOD fix).
- **Public VOD (19:23)** : `twitch://video/v2970060393` (Mynthos archive) → playback OK + « Rediffusion du chat »
  (`preuves/capture-twouichdroid-19h23-vod-publique-mynthos.png`, `…-19h24-vod-publique-mynthos-avancee.png`),
  0 error.
- **Subscriber-only VOD before fix (19:31)** : `twitch://video/v2970076220` (kenbogard archive) → black player +
  « This video is reserved for subscribers. Subscribe to watch and support this channel. »
  (`preuves/capture-twouichdroid-19h31-vod-abonnes-kenbogard-bloquee.png`), 0 error : the 17:39 build had no
  unlock (Lurk 1.15.0 did not have it). See following section.
- **After fix (20:33–20:34, 20:33 build)** : kenbogard 2970076220 VOD plays (image, chat in video,
  « Rediffusion du chat » : `preuves/capture-twouichdroid-20h33-vod-abonnes-kenbogard-debloquee.png`,
  `preuves/capture-twouichdroid-20h34-vod-abonnes-kenbogard-debloquee-chat.png`) ; cold relaunch at 20:34 : OK again ;
  public Mynthos VOD relaunched at 20:34 : OK (`preuves/capture-twouichdroid-20h34-vod-publique-verif.png`) ;
  0 error in 3 journals (`preuves/logcat-twouichdroid-20h33-20h34-vod-debloquee.txt`).
- **Other channel, subscriber VOD (20:58–21:12, otplol_)** : `twitch://video/v2962303269` (18/12 archive, 2 h 56,
  « QUESTION POUR UN GLAÇON avec ZABOUTINE, CHIPS, NOI, TWEEKZ & GLOPO ») → it plays : the beginning countdown
  advances (25:32 → 25:22 → 24:53 → 24:45 → 24:01 → 23:51) and « Rediffusion du chat » displays « Natgame77: Dernière
  émission de l'année on est là » (`preuves/capture-twouichdroid-20h59-vod-abonnes-otplol-debloquee.png`, `…-chat.png`,
  `preuves/capture-twouichdroid-21h00-vod-abonnes-otplol-controles.png` showing the otplol_ channel and title) ;
  at 21:09 it shows the emission plateau and chat replay (`preuves/capture-twouichdroid-21h09-vod-abonnes-otplol-contenu.png`) ;
  scrolling the progress bar skips from 2:01 to 1:08 (position `media_session` 7 329 026 → 4 120 189 ms, still playing ;
  `preuves/capture-twouichdroid-21h09-vod-abonnes-otplol-controles-2h01.png` then
  `preuves/capture-twouichdroid-21h11-vod-abonnes-otplol-apres-saut.png` : question « Quelle est la question 5 ? » on screen,
  chat replay « Maveur: MAIS KEKL ») ; playback continues thereafter (4 189 238 ms at 21:12:15) ; 0 error on
  7 observations (2853–3965 lines) ; journal `vsoFor vid=2962303269 subOnly=true` then
  `VOD debloque 2962303269 -> …/720p60/index-dvr.m3u8` (`preuves/logcat-twouichdroid-20h58-21h11-vod-otplol.txt`).
- **Seeks, quality and highlights (21:17–21:42)** : see « Seeks and quality in blocked videos » and the section
  « VOD and subscriber-only highlights ». The app then switched to gotaga highlight 2962470266 (22:20–22:26) ;
  final state : Auto setting, playback (see highlights section).

### Highlights (TwitchVodUnlock fix, 21/12 21:33, build `f5582d65…`) :

The first version (build `98995850…`) built only a source `chunked/highlight-<id>.m3u8` stream for a highlight
with declared resolution 1920x1080. Tested at 21:28 on subscriber highlight kenbogard 2964005405 (« MON KIZUNA EST MALADE »,
15:08) : the URL is found and the image displays, but playback stops immediately — the actual `chunked` stream is
in 2560x1440 and the BlueStacks decoder refuses : `AmazonIVS: Player stopping playback - error Decode:2 (ErrorNotSupported code 0 - Resolution 2560x1440not decodeable)`
(`state=2`, position 0 ; `preuves/logcat-twouichdroid-21h28-highlight-avant-correctif.txt`). Twitch highlights also have
transcododed renditions, under `<qualité>/highlight-<id>.m3u8` (CDN test on 2964005405 : 1080p60, 720p60, 480p30, 360p30,
160p30, audio_only → 200 ; 936p60 → 403 ; `chunked` → 200, 1440p). The code now uses these
quality URLs (same loop as archives, `highlight-<id>.m3u8` suffix), with `chunked` only as last resort.
This fallback `chunked` declares a resolution of 1920x1080 while the actual source may be 2560x1440 (probable decode failure
on BlueStacks, as before the fix) : it is only used if no transcododed rendition is encountered, case not encountered here.
Only `classes2.dex` changes compared to build `98995850…`.

**Files** : `fixes/TwitchVodUnlock.java` (source), `fixes/TwitchVodUnlock.smali` (compiled smali, provided),
  `fixes/patch_qso.py` (hook), `fixes/apply-fixes.sh` (baksmali/smali of classes2.dex, copy of smali, reassembly),
  `fixes/rebuild_apk.py` (replaces `classes2.dex`, `classes5.dex`, `classes7.dex` in Morphe APK).

Verified (27/12 20:33–20:34, 20:58–21:12, 21:34–21:42, 22:20–22:26 and 22:35–22:43 ; builds `98995850…` for archives
and `f5582d65…` for highlights and no-regression, cold relaunches ; first version of the fix with a more verbose journal
already played the kenbogard VOD at 20:28–20:29) :

- **kenbogard 2970076220** (archive ~7 h) reads (2 captures at 20:33 and 20:34 with different images + chat replay),
  journal `D TwitchVodUnlock: vsoFor vid=2970076220 subOnly=true` then
  `D TwitchVodUnlock: VOD debloque 2970076220 -> https://d3stzm2eumvgb4.cloudfront.net/…/1080p60/index-dvr.m3u8`, 0 error ;
- **otplol_ 2962303269** (18/12 archive, 2 h 56 ; public VOD token : `restricted_bitrates` = 160p30, 360p30,
  480p30, 720p60, audio_only, chunked ; usher → 403) : CloudFront CDN responds 200 for 720p60, 480p30, 360p30, 160p30
  and audio_only, 403 for 1080p60 and 936p60 ; journal `vsoFor vid=2962303269 subOnly=true` then
  `VOD debloque 2962303269 -> …/01a8bfcadf7162f1ed54_otplol__318696159203_1797618845/720p60/index-dvr.m3u8` ;
  the VOD plays (beginning countdown advances, emission plateau, chat replay ; captures
  `capture-twouichdroid-20h59-vod-abonnes-otplol-debloquee.png`, `capture-twouichdroid-20h59-vod-abonnes-otplol-chat.png`,
  `capture-twouichdroid-21h00-vod-abonnes-otplol-controles.png`, `capture-twouichdroid-21h09-vod-abonnes-otplol-contenu.png`,
  `capture-twouichdroid-21h09-vod-abonnes-otplol-controles-2h01.png`,
  `capture-twouichdroid-21h11-vod-abonnes-otplol-apres-saut.png`) ; seeking works : progress bar slide,
  controls open, changes playback from 2:01 to 1:08 (position `media_session` 7 329 026 → 4 120 189 ms, `state=3` = playback,
  0 error) then playback continues (4 189 238 ms at 21:12:15) ; a simple tap on the bar is not sufficient,
  and a slide makes controls disappear does nothing ; 0 error on 7 observations (2853–3965 lines ;
  journal `logcat-twouichdroid-20h58-21h11-vod-otplol.txt`).
- **Subscriber highlight kenbogard 2964005405** (« MON KIZUNA EST MALADE », 15:08 ; `restricted_bitrates` = 1080p60, 160p30,
  360p30, 480p30, 720p60, audio_only, chunked ; usher → 403) : with build `f5582d65…`, journal
  `vsoFor vid=2964005405 subOnly=true` then `VOD debloque 2964005405 -> …/1080p60/highlight-2964005405.m3u8` ;
  playback starts (sharp image, `state=3`, position advances, chat replay ; `capture-twouichdroid-21h34-highlight-abonnes-kenbogard-debloque.png`),
  controls screen shows the kenbogard channel, the title and 15:08 (`capture-twouichdroid-21h35-highlight-abonnes-kenbogard-controles.png`),
  Options screen lists 1080p60, 720p60, 480p30, 360p30, 160p30 and Audio only (`capture-twouichdroid-21h36-highlight-options-qualite.png`);
  0 error, 0 AmazonIVS error (`logcat-twouichdroid-21h34-21h42-highlight-apres-correctif.txt`) ; final state at 21:56 :
  the highlight was played till the end (position 907 953 ms = 15:07 on 15:08, `state=2` at end of playback)
  (`capture-twouichdroid-21h41-highlight-abonnes-kenbogard-lecture.png`, Auto) ;
- **Subscriber highlight otplol_ 1133353924** (LEC Summer 2021 Finale FNC vs MAD) : `vsoFor vid=1133353924 subOnly=true`
  then `VOD debloque 1133353924 -> https://dgeft87wbj63p.cloudfront.net/…/720p60/highlight-1133353924.m3u8` (other
  CDN host ; no 1080p60/936p60 for this 2021 highlight, 720p60 first) ; playback starts (`state=3`, +6 s in 6 s,
  chat replay ; `capture-twouichdroid-21h40-highlight-abonnes-otplol.png`), 0 error ; Options : 720p60, 480p30, 360p30,
  160p30, Audio only ;
- **Subscriber highlight gotaga 2962470266** (« Temps fort : #KOZZYVCT ! On int sur RL puis aniimo avec Micka & Doig »,
  8:58, 18/12/2026 ; public restricted token to 7 qualities, usher → 403 ; CDN : 1080p60, 720p60, 480p30, 360p30,
  160p30, audio_only and chunked → 200, 936p60 → 403) : 3rd channel, tested cold at 22:20 with build `f5582d65…` —
  `vsoFor vid=2962470266 subOnly=true` then `VOD debloque 2962470266 -> …/599a15b6adaccd9fb2b6_gotaga_55172292240_2596752514/1080p60/highlight-2962470266.m3u8`
  ; playback starts (image, chat replay, `state=3`, 10 887 ms at 22:20:37 then +18 s in 18 s ;
  `capture-twouichdroid-22h20-highlight-abonnes-gotaga.png`) , controls screen shows Gotaga, the title, 0:29 / 8:58
  and « Subscribe » button (`capture-twouichdroid-22h20-highlight-abonnes-gotaga-controles.png`) ; Options : Auto,
  1080p60, 720p60, 480p30, 360p30, 160p30, Audio only and speeds x 0.5 to x 2.0
  (`capture-twouichdroid-22h22-highlight-gotaga-options.png`) ; progress bar slide : 79 896 → 299 290 ms
  (1:20 → 4:59, `capture-twouichdroid-22h21-highlight-abonnes-gotaga-apres-glissement.png`), then playback continues
  (301 804 ms 4 s later) ; 480p30 : 1 400 kbit/s on 20 s, selected conserved
  (`capture-twouichdroid-22h23-highlight-gotaga-options-480p30.png`) ; « Audio only » : black screen with chat replay,
  295 kbit/s on 15 s (`capture-twouichdroid-22h23-highlight-gotaga-audio-uniquement.png`), return to
  Auto = video displayed again, but playback restarts from 1:00 (see « Seeks and quality »)
  (`capture-twouichdroid-22h26-highlight-abonnes-gotaga-lecture.png`) ; 0 error, 0 AmazonIVS error on 4 observations
  (2672–3493 lines ; `logcat-twouichdroid-22h20-22h26-highlight-gotaga.txt`) ; at 22:26:32 : 2:25, Auto, playback ;
- **Playback resume after app closure (22:35–22:43, build `f5582d65…`)** : closure = `am force-stop
  com.twouich.droid` (process killed, pid empty, no `media_session` session) ; reopening by launcher icon →
  app returns to home (Live tab, `capture-twouichdroid-22h39-reouverture-app-accueil.png`) , not to the player ;
  reopening the same VOD (`twitch://video/v<id>`) , playback resumes at memorized position : subscriber archive
  otplol_ 2962303269 closed at 5 266 769 ms (1:27:46) → read position 5 256 001 ms (~1 s after playback start,
  ~1 s earlier than closure, ~1:27:35, ~11 s earlier than closure ; `capture-twouichdroid-22h39-vod-abonnes-otplol-reprise.png`),
  then playback advances normally (+19 729 ms in 19.7 s) ; subscriber highlight gotaga 2967676798 (R6, 2:20:09) closed
  at 125 434 ms (2:05) → resume towards 2:00 (121 758 ms read ~3 s after start ; `…-22h43-highlight-gotaga-avant-fermeture.png`,
  `…-22h43-highlight-gotaga-apres-reouverture.png`, same chat replay messages) ; **short test** : the same highlight
  closed at 0:37 (37 608 ms) resumes from ~0:00 on reopening (`…-22h40-highlight-gotaga-avant-fermeture.png`) — the
  position was probably not yet saved ; the few-seconds gap before closure is probably explained by the brutal closure
  (force-stop), which does not let the app save the exact position (not measured) ; 0 error, 0 AmazonIVS error on 5
  observations (1793–3994 lines ; `logcat-twouichdroid-22h35-22h43-reprise-apres-fermeture.txt`) ; final state at 22:45:06 :
  app left on gotaga 2967676798 highlight, Auto setting, playback (3:34) ;
- **All qualities from Options menu (22:56–22:59, build `f5582d65…`)** : subscriber highlight kenbogard 2970481960
  (« ASO 2 RUN 2 », 48:01 ; public restricted token to 7 qualities, 936p60 → 403 ; `vsoFor vid=2970481960 subOnly=true` then
  `VOD debloque 2970481960 -> …/1080p60/highlight-2970481960.m3u8`) ; Options : Auto (checked), 1080p60, 720p60, 480p30,
  360p30, 160p30, Audio only, speeds x 0.5 to x 2.0
  (`capture-twouichdroid-22h56-highlight-kenbogard-options-qualite.png`) ; each applied quality plays (~15 s each :
  `state=3`, position advances ~15 s, 0 error) and received bitrate drops with quality : 1080p60 10 716 kbit/s,
  720p60 4 504, 480p30 941, 360p30 454, 160p30 354, Audio only 144 (indicative CDN bitrates, average of 3 first segments =
  28 s, at the beginning of the highlight and not at the read position : 7 250 / 3 147 / 1 325 / 665 / 281 / 193 kbit/s —
  same order ; short windows and buffering, `eth0` count also chat replay ; order and captures are authoritative) ; image sharpness
  (average Laplacian on video area) also drops : 15,50 / 12,20 / 9,06 / 7,03 / 3,51
  (`capture-twouichdroid-22h57-highlight-kenbogard-1080p60.png`, `…-22h57-…-720p60.png`, `…-22h57-…-480p30.png`,
  `…-22h58-…-360p30.png`, `…-22h58-…-160p30.png`). Playback continues after each change (`state=3`, position advances,
  0 error). « Audio only » : black screen, command on, 18:53 / 48:01, chat replay
  (`…-22h59-highlight-kenbogard-audio-uniquement.png`). Return to Auto : video displayed again, Auto checked
  (`…-22h59-highlight-kenbogard-options-auto.png`), but playback restarts from 5:15 instead of 18:53 (3rd trial of
  this behavior, cause not established) ; 0 error, 0 AmazonIVS error on 2 observations (2603 and 3390 lines ;
  `logcat-twouichdroid-22h56-22h59-highlight-kenbogard-qualites.txt`) ; final state at 23:00:50 : 6:57, Auto, playback ;

- **Public VOD Mynthos 2970060393** : `subOnly=false` → normal usher path, playback OK ;
- **No-regression on build `f5582d65…`** : subscriber archive otplol_ 2962303269 → `…/720p60/index-dvr.m3u8`, playback OK
  (+6 s in 6 s) ; public VOD Mynthos 2970060393 → `subOnly=false`, playback OK (+6 s in 6 s) ; 0 error.

The journal never contains theusher URL (it carries the session `nauth` token).

**Not tested / limits** : other subscriber VOD/highlight chains (three chains tested : kenbogard, otplol_, gotaga) ;
  double-tap simulated without effect (not conclusive, see following section) ; « Audio only » return to Auto :
  playback restarts from 1:00, 1:04 or 5:15 instead of current position (3 trials, cause not established) ; playback resume
  after closure : works for archive and highlight (see above), but tested only with `am force-stop` closure (gliding out of
  recent apps, Back button : not tested) and by reopening the VOD via `twitch://video/v<id>` link (not via the app history) ;
  the resumed position is probably a periodic save point a few seconds before closure (not measured), and a highlight watched
  only ~37 s before closure resumes from ~0:00 ; opening the app alone does not return to the player (home) ;
  deleted VODs (not managed) ; if Twitch changes the CDN key, rendition names or the GQL API, the fix falls back to
  the subscriber message. This is a restriction bypass (like VODHunter), outside Lurk patches.

## Seeks and quality in blocked videos (27/12 21 h–22 h)

Tested on subscriber VOD archive otplol_ 2962303269 (build `98995850…`, same manifest code in `f5582d65…` ; options
and +30 button re-verified on `f5582d65…` at 21:42), on subscriber highlight kenbogard 2964005405 (build
`f5582d65…`), on subscriber highlight gotaga 2962470266 (build `f5582d65…`, 22:20–22:26) and, for all qualities from the
menu, on subscriber highlight kenbogard 2970481960 (build `f5582d65…`, 22:56–22:59). Positions read from
`dumpsys media_session` (session `androidx.media3.session.id.Twitch`, `state=3` = playback) ; received bitrate measured on
`eth0` of BlueStacks (bytes received / duration). `media_session`, `rx_bytes` and `uiautomator dump` archives were not
kept as-is : their values are transcribed in this table and in log excerpts
`preuves/logcat-twouichdroid-21h17-21h28-vod-archive-saut-qualite.txt`,
`preuves/logcat-twouichdroid-21h34-21h42-highlight-apres-correctif.txt` and
`preuves/logcat-twouichdroid-22h20-22h26-highlight-gotaga.txt` and
`preuves/logcat-twouichdroid-22h56-22h59-highlight-kenbogard-qualites.txt` (which also contain raw log counters) ;
0 crash error and 0 AmazonIVS error in these raw logs.

| Action | Result |
|---|---|
| Drag progress bar (controls open) | **Works.** Archive : 7 329 026 → 4 120 189 ms (2:01 → 1:08), then playback continues (+6 s in 6 s). Capture `…-21h11-vod-abonnes-otplol-apres-saut.png` (question on screen + chat replay at 1:08:40). Highlight gotaga 2962470266 : 79 896 → 299 290 ms (1:20 → 4:59), then 301 804 ms 4 s later (`…-22h21-highlight-abonnes-gotaga-apres-glissement.png`). A slide making controls disappear does nothing (re-verified on this highlight). |
| Simple tap on progress bar | **Nothing** : playback continues at same position. |
| Drag bar with controls hidden | **Nothing** (gesture captured by video screen). |
| −10 s button | **Works.** Archive : 4 534 453 → 4 528 001 ms. Highlight : 76 001 → 67 000 ms. |
| +30 s button | **Works.** Archive : 4 547 347 → 4 579 646 ms, and on `f5582d65…` 5 173 670 → 5 206 000 ms. Highlight : 43 416 → 76 001 ms. |
| Double-tap on video side (2 × `input tap` simulated, controls hidden) | **No measured effect** (+3 012 ms in 3 s, +3 008 ms in 3 s) : not conclusive, simulated adb taps do not make a real double-tap ; not otherwise re-tested. |
| Options menu (gear top right of player) | Lists manifest-rebuilt qualities : archive otplol_ = Auto, 720p60, 480p30, 360p30, 160p30, Audio only ;
  highlight kenbogard = Auto, 1080p60, 720p60, 480p30, 360p30, 160p30, Audio only ;
  highlight otplol_ = Auto, 720p60, 480p30, 360p30, 160p30, Audio only ;
  highlight gotaga = Auto, 1080p60, 720p60, 480p30, 360p30, 160p30, Audio only and speeds x 0.5 to x 2.0
  (`…-21h20-vod-archive-options-qualite.png`, `…-21h36-highlight-options-qualite.png`, `…-22h22-highlight-gotaga-options.png`) ;
  highlight kenbogard 2970481960 = Auto, 1080p60, 720p60, 480p30, 360p30, 160p30, Audio only and speeds x 0.5 to x 2.0
  (`capture-twouichdroid-22h56-highlight-kenbogard-options-qualite.png`). No 936p60 (refused by CDN : 403, for these videos). |
| Choose a quality + « Apply » | **Works.** The selection persists (Options reopened : line 480p30 is checked, `…-22h23-highlight-gotaga-options-480p30.png`). Measured effect : archive 160p30 = **307 kbit/s**, 480p30 = **1 630 kbit/s**, 720p60 = **3 684 kbit/s** ; highlight kenbogard 480p30 = **1 274 kbit/s**, 720p60 = **3 379 kbit/s** ; highlight gotaga 480p30 = **1 400 kbit/s**. Images : `…-21h26-vod-archive-160p30.png` (blurry) and `…-21h27-vod-archive-720p60.png` (sharp). **Full series** on highlight kenbogard 2970481960 (~15 s per quality, 16 s for 360p30 ; Options → line → Apply, in order 1080p60, 720p60, 480p30, 360p30, 160p30, Audio only) : received bitrate = **10 716 / 4 504 / 941 / 454 / 354 / 144 kbit/s** ; indicative CDN bitrate (average of 3 first segments = 28 s, at the beginning of the highlight : 7 250 / 3 147 / 1 325 / 665 / 281 / 193 kbit/s (same order ; indicative bitrates : short windows and buffering, `eth0` also counts chat replay ; order and captures are authoritative) ; image sharpness (average Laplacian of video area) = 15,50 / 12,20 / 9,06 / 7,03 / 3,51
  (`…-22h57-highlight-kenbogard-1080p60.png`, `…-22h57-highlight-kenbogard-720p60.png`, `…-22h57-highlight-kenbogard-480p30.png`,
  `…-22h58-highlight-kenbogard-360p30.png`, `…-22h58-highlight-kenbogard-160p30.png`). Playback continues after each change
  (`state=3`, position advances, 0 error). |
| Quality change during playback | When switching to 480p30 (archive), the player re-requests the manifest : `vsoFor` called at 21:23:46 and its 2 journal lines appear in the same millisecond (sign probable of a cache-mem service : a full resolution takes ~0.7–0.9 s ; not measured). For 720p60, no new call ; reason for this difference not established. |
| « Audio only » | **Works.** Tested on gotaga highlight : black screen, playback continues without restarting from zero (373 299 ms at 22:23:05 → 405 965 ms at 22:23:37, then 411 961 ms 7 s later ; 295 kbit/s on 15 s), chat replay, « Audio only » button on
  (`…-22h23-highlight-gotaga-audio-uniquement.png`). **Return to Auto** : video displayed again, but playback restarts from 1:00
  (from 7:22 at 1st trial, from 1:42 at 2nd ; from 18:53 at 3rd, kenbogard 2970481960) ; cause not established. Re-verified on
  kenbogard 2970481960 : black screen, command on, 18:53 / 48:01, chat replay, 144 kbit/s on 15 s, position +15 s in 15 s
  (`…-22h59-highlight-kenbogard-audio-uniquement.png`). |

### Speed (x 0.5 … x 2.0)

Tested by the user on highlight kenbogard 2970481960 : speeds x 0.5, x 1.0, x 1.5 and x 2.0 work, playback advances at the chosen speed, nothing breaks.

## Open settings

Twitch (or TwouichDroid) → **Connection** tab → gear top right → **Settings** → **Lurk** line (bottom, after
« Privacy notice »). The **Lurk settings** screen (v1.15.0 · Twitch 31.7.0) has search and all options. A « Lurk settings »
shortcut is also published on the icon (according to launcher).

## Ads and VOD

**Verified switches on screen** in Lurk settings after installation (old `tv.twitch.android.app` build ; for TwouichDroid,
same screens, detailed default states in the TwouichDroid section) :

| Switch | Observed state | Effect |
|---|---|---|
| Block client ads | ON | refuses Twitch-client-requested ads |
| Block display ads | ON | banner/squeezeback, audio ads, headliner, feed and probes (native + React Native) |
| Avoid stitched ads | ON | during a live screen, switches to « picture-by-picture » stream without ads (≤ 360p) then returns |
| Mute stitched ads | ON | if ad is unavoidable : cuts sound and masks video in black until resumption |
| VOD chapters | ON | « Chapters » button in VOD player (game/category changes) |
| VOD skip interval (Player gestures) | -10 s / +30 s | VOD rewind/forward button interval, double-tap, brightness/volume gestures in landscape |

| 7TV + BetterTTV + FrankerFaceZ emotes (Third-party emotes) | OFF at start, turned ON in the app (must redo after each `pm clear`, see « Not tested / limits ») | third-party emotes in chat ; Lurk settings screen has search (type « 7TV », « BetterTTV », « FrankerFaceZ ») |

Lurk 1.15.0 has no VODHunter patch : the subscriber-only VOD and highlights unlock comes from the dex fix
`TwitchVodUnlock` (TwouichDroid build of 27/12 20:33, extended to highlights at 21:33 ; see « VOD and subscriber-only highlights »).

Other applied patches (49 total for old build, 0 failure — see `patch-result.json` ; for TwouichDroid : 51 patches,
+ Change app name and Clone app, see `patch-result-twouichdroid.json`) : Disable analytics, Block cookie notice,
Clean share links, Remove tracking permissions, Watch without signing in, Anonymous chat, Use native player,
Show video stats, Refresh stream (long press on player wheel), Force ExoPlayer*, Normal latency*, Latency badge*,
Sleep timer*, Fill screen*, Force landscape*, Background audio, Tablet layout, Navigation bar position,
AMOLED black, Fix notifications, Fix stuck start screen, Disable autoplay, Default startup tab, Chat timestamps,
Chat keywords, Chat appearance, Chat overlay, Compact chat, Show deleted messages, Highlight first-time chatters,
Emote and badge info, Hide mature content warning, Hide Bits tipping, Hide subscription upsells, Hide Home
sections, Hide chat highlights, Hide player buttons, Auto-claim channel points, Auto-claim Drops, Clip download,
Third-party badges, Lurk icon.

* Each patch adds its switches/options in Lurk settings ; initial state varies : the 4 ad blocks, VOD chapters,
  VOD skip interval, Chat timestamps are ON ; Force ExoPlayer, Normal latency, Latency badge, Sleep timer,
  Fill screen, Force landscape, Show video stats, Hide mature content warning, Hide Bits tipping, Hide
  subscription upsells, Third-party badges, Emote and badge info, Emotes in the picker, Hide Clip/Share button,
  Hide Continue watching/offline/recommended and 7TV/BetterTTV/FrankerFaceZ emotes are OFF at start (must activate
  in Lurk settings). Not applied (old build) : Playlist proxy, Change app name, Hide Clips, Clone app, Default
  video quality ; for TwouichDroid, Change app name and Clone app are applied.

## Verified on BlueStacks (27/12/2026)

- Installation and launch OK (ARM64 libs via BlueStacks ARM translation, libhoudini).
- **Lurk** line in Settings → Lurk settings screen OK, with the above switches at indicated states.
- Live (Mynthos, otplol_) in native player : video OK + chat with message timestamps (Chat timestamps).
- Stitched ad at live opening : black image + « Ad » (Mute stitched ads cuts and masks the ad).
- VOD (Mynthos 2970060393 archive) : playback OK, chat replay OK, Chapters button present → « This video has no
  chapters » (this VOD has no chapters on Twitch side).
- VOD with chapters (alexby11, video 2956740523) : Chapters button lists « 0:00 Just Chatting »,
  « 1:54:32 Grand Theft Auto VI », « 3:16:57 Just Chatting » ; tap on 1:54:32 brings player to 1:54:40
  (GTA VI game) and tap on 3:16:57 to 3:17:06 (Just Chatting) — seeking to chosen chapter works. This VOD is
  classified mature : the app first displays « A second… » screen with « Watch » button (Hide mature content warning
  is OFF at start).
- 7TV emote in Mynthos live chat (27/12 ~10:31, active chat) : the raw IRC message
  `NinNin79: c'est la batterie qui s'use non ?` displays in the app as « c'est la batterie qui s'use [émote] [émote] »
  , i.e. the 7TV image `non` (blue/green character) then the 7TV image `?` (red animated question mark), instead of
  the text. Same for `Herve_Le_Vrai: Tu vas Ropeindre ?` (« ? » red image). These two codes are in the channel's
  7TV set (set « AZ », 714 emotes, IDs `01HBBYCBC8000BY5AAK49PRDNV` and `01GTPEZZRR000E0XCKB736GR9V`)
  and absent from native Twitch emotes of the message (IRC tag `emotes`). Comparison : without 7TV extension, the
  official Twitch chat remains plain text « non ? » (7tv.app chat not opened). With 7TV options disabled, data
  cleared from the app, before reactivating them : `00Ante00: OMG` — a 7TV emote code from the channel — remained
  displayed as text « OMG » ; once 7TV activated (then force-stop + relaunch), subsequent captures show the images.
- BTTV emote in Mynthos live chat (27/12 11:01, active chat) : the raw IRC message
  `bibicloud: pugPls dancer` (received at 11:01:38) gives `pugPls[bttv] dancer[7tv]`, without native Twitch emote
  (IRC tag `emotes` absent). On screen (capture `preuves/capture-11h02-bttv-pugPls.png`, 11:02:23) : « 11:01 bibicloud :
  [image] [image] » — first the BTTV emote `pugPls` image (carolin in a bowl, identical to BetterTTV reference,
  see `preuves/compare-bttv-pugPls.png`), then the 7TV emote `dancer` (`01M0SX2SQ9BT7TN2NQQQ8M01KN`, dancing silhouette).
  `pugPls` is a shared BTTV emote from the channel (`sharedEmotes`, id `5de88ccef6e95977b50e6eb1`) ; it is neither in the
  7TV set (714 emotes) nor in the FFZ set (29), nor in the global 7TV/BTTV/FFZ sets, so only the BetterTTV switch can display it.
- FFZ emote in Mynthos live chat (27/12 11:02, active chat) : the raw IRC message `00Ante00: KEKW` (received at
  11:02:30) gives `KEKW[ffz]`, without native Twitch emote (IRC tag `emotes` absent). On screen (capture
  `preuves/capture-11h03-ffz-KEKW.png`, 11:03:13) : « 11:02 00Ante00 : [image] » — the laughing face of the FFZ
  emote `KEKW`, identical to the FrankerFaceZ reference CDN (id `381875`, set « Channel: Mynthos » ; see
  `preuves/compare-ffz-KEKW.png`). `KEKW` is neither in the 7TV set nor in the BTTV set of the channel (nor in the
  global 7TV/BTTV/FFZ sets), so only the FrankerFaceZ switch can display it. Other message, IRC only :
  `Ithendyr: … se marrer KEKW` (11:01:07) → `KEKW[ffz]`. IRC lines : `preuves/irc-mynthos-11h01-11h11.txt`.

## Dex fixes 27/12 (connection crash, React Native, subscriber VOD)

- **Connection crash** : `java.lang.VerifyError: Verifier rejected class qv70: java.lang.Object qv70.emit(java.lang.Object, eia): [0xFFFFFFFF] invalid branch target -340 (-> 0x9) at 0x15d`
  (logcat 11:17:10, pid 22925, after connection opened at 11:15:59). The Lurk 1.15.0 **Chat overlay** patch
  injects into `Lqv70;->emit` (classes7.dex) a false branch target `if-eqz` (-340 instead of +6).
  Lurk corrected it upstream (main branch : comment « issue 49 », `addInstructionsWithLabels` ; CHANGELOG 1.16.0
  « stop dual-format streams from crashing the app ») but no 1.15.x/1.16 version targets Twitch 31.7.0.
  Dex fix applied : the offset changes from -340 to +6, the target becomes
  `invoke-static ... TwitchChatOverlay->channel` (code unit 0x163). File : `fixes/patch_classes7.py`.
- **`rn-host-prewarm` / `SoLoaderDSONotFoundError: couldn't find DSO to load: libreactnative.so`** (relapse
  after crash, Home React Native) : SoLoader (`DirectApkSoSource`) looks for libs in `base.apk!/lib/x86_64`
  (BlueStacks x86_64 ABI) while the APK has only `lib/arm64-v8a`. Fix : in
  `TwitchRNHost.ensureSoLoaderInitialized(Context)` (classes5.dex), after `SoLoader.init(...)` and before
  `DefaultNewArchitectureEntryPoint.load()`, adding a `DirectApkSoSource` built on
  `sourceDir + "!/lib/arm64-v8a"` then `SoLoader.prependSoSource(...)` (smali : `fixes/TwitchRNHost.smali`,
  reassembled with smali 3.0.10 by `fixes/apply-fixes.sh`).
- **Installation (old build `tv.twitch.android.app`)** : `adb install -r` (same key `morphe.keystore`, signature v2, zipalign)
  → data and session preserved (no reset ; Lurk settings not verified one by one). Verified from 11:27 to 11:30 :
  app starts **connected** on home (« Follows / Live / Clips », « From channels you follow » ; `preuves/capture-11h28-accueil-connecte.png`),
  Home React Native loads (`ReactNativeJS: Lurk Twitch: chat consumers installed`, `Running \"TwitchRNDiscoveryFeed\"`),
  a live (Mynthos, 11:29) opens in vertical player with active chat
  (`preuves/capture-11h29-live-mynthos-chat.png`, « Chat reserved for followers » so connected). Logcat checks :
  no `FATAL EXCEPTION` / `VerifyError` / `SoLoaderDSONotFound` at launch (around 11:28) or at live opening (around 11:29) ;
  buffer read at 11:30 (only goes up to 11:29:15) : 0 occurrence (`preuves/logcat-11h27-11h29-correctif.txt`).
- Not done by me : entering credentials (user session preserved) ; Amazon/Google connection.
- **Subscriber-only VOD and highlights unlock** (classes2.dex) : addition of `TwitchVodUnlock` class and hook in `qso.b`
  (`fixes/patch_qso.py`) — see « VOD and subscriber-only highlights ».

## Not tested / limits

For TwouichDroid (`com.twouich.droid`) : see « What's broken / limits (TwouichDroid) » above. The points below
concern the old build (`tv.twitch.android.app`, name « Twitch »).

- **Account connection** : the session opened by the user (11:17) is preserved and works with the corrected APK ;
  entering credentials/password after fix and Amazon/Google connection have not been re-done.
- Third-party emotes : one emote from each source — 7TV (`non`, `?`), BTTV (`pugPls`), FFZ (`KEKW`) — has been verified on screen
  with its IRC message (see above) ; other codes have not been verified one by one.
- `rn-host-prewarm` / `SoLoaderDSONotFoundError: libreactnative.so` crash (observed between 10:20 and 10:23 then around 10:57
  before the 27/12 fix ; `pm clear` served as a workaround) : not produced after the `DirectApkSoSource` fix on tested launches
  (11:27–11:30 ; then 15:12–15:17 : app left open 60 s on Mynthos live, then 4 cold relaunches of 30 s each). On these 4 relaunches :
  0 `rn-host-prewarm` line in logcat, 0 `SoLoaderDSONotFound`, 0 `FATAL EXCEPTION`, 0 `VerifyError` ; Home React Native loads
  each time and app stays connected (`preuves/logcat-15h12-15h17-relances.txt`, `preuves/capture-15h17-accueil-connecte-relance4.png`). Preheating
  does not write anything in logcat when it succeeds ; it was verified otherwise, by the thread name `rn-host-prewarm` read
  in `/proc/<pid>/task/*/comm` during 15 s after each launch : seen 6 times on 6 cold launches (15:29–15:31), followed by
  `preload-holder`, with 0 `libreactnative.so` / `FATAL` / `VerifyError` error. Then navigation session (Follows/Live/Clips tabs,
  Browse, Profile, Activity, return home, clip, `twitch://stream/mynthos`, 15:32–15:34) : 0 error, same pid. See
  `preuves/logcat-15h29-15h34-prewarm.txt` and `preuves/capture-15h34-accueil-connecte-apres-prewarm.png`. The
  `libreactnative.so` crash does not return on these tests ; the `rn-host-prewarm` thread was only seen at cold start
  (not during navigation), so these tests cover only 6 cold launches.
- A non-avoidable stitched ad still plays (sound cut + black screen) ; « Avoid stitched ads » depends on picture-by-picture
  streams offered by Twitch.

- At a live opening without account, Twitch displays its « Sign up to watch the vertical video » screen : touch above or
  Back arrow to close it.

## Rebuild (Git Bash)

```bash
BASE_APK=/chemin/twitch-31.7.0.apk ./build.sh
```

- `BASE_APK` : original Twitch 31.7.0 APK, versionCode 3107006, arm64 (the one used comes from `assets/lspatch/origin.apk`
  of PurpleTV-ReVive 1.9.3 : GitHub release `alienware377/PurpleTV-ReVive` tag `v1.9.3-twitch31.7.0`,
  file `twitch-31.7.0-purpletv-revive-1.9.3-patched.apk` ; the APKMirror « 31.7.0 BUNDLE 4 arm64-v8a + armeabi-v7a »
  is a splits bundle, not used here).