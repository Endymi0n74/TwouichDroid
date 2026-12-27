
<<<<<<< HEAD
=======
> **Version anglaise / English version** : [README.en.md](README.en.md)

> **Dépôt public** : https://github.com/Endymi0n74/TwouichDroid — release [`v31.7.0`](https://github.com/Endymi0n74/TwouichDroid/releases/tag/v31.7.0)
> (APK `twouichdroid-31.7.0-lurk-1.15.0.apk` + `SHA256SUMS.txt`). Installation : `adb install -r twouichdroid-31.7.0-lurk-1.15.0.apk`.
> Projet indépendant, sans affiliation avec Twitch Interactive, Inc. : APK Twitch 31.7.0 re-signé, patches Lurk 1.15.0
> (`jordanwoodson/lurk-morphe-patches`, GPLv3) et correctifs dex décrits ci-dessous. La clé de signature
> (`morphe.keystore`) n'est pas publiée : ne pas la diffuser.

« TwouichDroid 31.7.0 » = **Twitch 31.7.0** (APK d'origine `tv.twitch.android.app`, versionCode 3107006, arm64-v8a)
re-signé après application de **51 patches** du bundle **lurk-morphe-patches 1.15.0** (dernière version qui cible
Twitch 31.7.0) avec **Morphe Desktop 2.8.0** — dont **« Change app name »** (nom affiché **TwouichDroid**) et
**« Clone app »** (package **com.twouich.droid**) — puis correctifs dex (27/12, voir « Correctifs du 27/12 »,
« VOD et highlights réservés aux abonnés (correctif TwitchVodUnlock) » et « Sauts et qualité dans les vidéos débloquées »).

- APK TwouichDroid : `twouichdroid-31.7.0-lurk-1.15.0.apk` (140 539 385 o, SHA-256 `f5582d6528d4d354a97620f569b0d64b7b5f1a4f770d66238df20129c90a3964`)
  — publié en asset de la release GitHub `v31.7.0` : https://github.com/Endymi0n74/TwouichDroid/releases/tag/v31.7.0
  (dépôt : https://github.com/Endymi0n74/TwouichDroid, voir « Fichiers »). Build du 27/12 21:33 (VOD et highlights
  réservés aux abonnés débloqués), installé par `adb install -r` sur BlueStacks
  (mises à jour des builds de 20:33 et 17:39, mêmes données conservées). Remplace les builds du 17:39 (`e8470f27…`,
  140 346 873 o, sans déblocage VOD) et du 20:33 (`98995850…`, VOD archives débloquées mais pas les highlights : voir
  « Highlights »). L'ancienne Twitch (`tv.twitch.android.app`) avait été désinstallée par l'utilisateur à 18:12:31 via
  l'écran du désinstallateur Android ; voir « Ce qui ne marche plus / limites » pour l'incident d'installation de
  20:14–20:29. Voir « TwouichDroid : nom et package (27/12 soir) » et « Connexion, préchauffage et VOD (27/12 soir) ».
- Ancien APK (package `tv.twitch.android.app`, nom « Twitch ») : `twitch-31.7.0-lurk-1.15.0.apk` (140 346 873 o,
  SHA-256 `805904fe79674309ce10ae9d4650d9d1816de85409402a9644c8f144593cf387`) — version corrigée du 27/12 11:27,
  installée sur BlueStacks (session `compte de test` conservée) jusqu'au 27/12 18:12, heure de sa désinstallation via l'écran
  du désinstallateur Android. Build à 49 patches (sans Change app name ni Clone app).
- Installé uniquement sur **BlueStacks** (Android 13 ; adb `127.0.0.1:5555` ou `emulator-5554` selon la session) — rien n'a été touché sur le téléphone.
  L'ancienne Twitch 31.0.0_BETA de BlueStacks a été désinstallée (même package, signature différente).
  L'app « Twouich » (`com.s0und.s0undtv`) de BlueStacks n'a pas été touchée.
- Ce n'est pas le code de PurpleTV (sa source publique s'arrête à Twitch 24.8 et sa suite maintenue PurpleTV-ReVive
  refuse le blocage des pubs) : c'est Twitch 31.7.0 + les patches Lurk (pubs, VOD, 7TV/BTTV/FFZ, chat, lecteur).
  L'ancienne app s'appelle **Twitch** ; le nouveau build s'appelle **TwouichDroid**, icône violette Lurk.
- Testé **sans compte** (mode invité) puis **connecté** (ancien package) : la session ouverte par l'utilisateur vers 11:17 a été conservée
  par la mise à jour ; avec l'APK corrigé l'app démarre connectée et fonctionne (voir « Correctifs du 27/12 »).
  TwouichDroid (nouveau package) démarre **déconnecté** : voir sa section dédiée.

## TwouichDroid : nom et package (27/12 soir)

Changement demandé : renommer l'app en **TwouichDroid** (nom affiché + package). Le bundle Lurk a deux patches prévus
pour ça, désactivés par défaut, activés dans `twouichdroid-options.json` (51 patches au total) :

- **Change app name** : `appName=TwouichDroid` → chaîne `app_name` (nom sous l'icône et dans les paramètres Android).
- **Clone app** : `packageName=com.twouich.droid` → manifeste (package, autorités, taskAffinity, noms de permissions) ;
  l'app s'installe **à côté** de Twitch, avec ses propres données. Comparé à l'ancien APK (`twitch-31.7.0-lurk-1.15.0.apk`),
  seuls `AndroidManifest.xml`, `resources.arsc` et `classes2.dex` diffèrent (`classes2.dex` : correctifs de déblocage des
  VOD et highlights ajoutés à 20:33 puis 21:33 ; les autres `classes*.dex` sont identiques octet pour octet) et 6 constantes
  `tv.twitch.android.app…` restent dans le code (voir « Ce qui ne marche plus / limites »).

`build.sh` utilise ce fichier d'options (`--options-file`) ; les correctifs dex (`fixes/apply-fixes.sh`) s'appliquent
après Morphe. Build installé : `twouichdroid-31.7.0-lurk-1.15.0.apk`
(SHA-256 `f5582d6528d4d354a97620f569b0d64b7b5f1a4f770d66238df20129c90a3964`, 140 539 385 o), même clé `CN=Morphe`.
`adb install -r` OK : `com.twouich.droid`, versionName 31.7.0, versionCode 3107006, seul package Twitch/TwouichDroid
installé (avec `com.s0und.s0undtv`).

Vérifié sur BlueStacks (27/12 17:39–17:56, 6 lancements à froid + navigation) :

| Point | Constat |
|---|---|
| Nom affiché | « TwouichDroid » sous l'icône Lurk, dans le tiroir d'apps à côté de « Twitch » à ce moment-là (`preuves/capture-twouichdroid-lanceur.png`). Après la désinstallation de l'ancienne Twitch : Twouich + TwouichDroid seulement (`preuves/capture-twouichdroid-lanceur-apres-desinstallation.png`). |
| Accueil (invité) | Onglets Live / Clips, cartes de lives, bas : Accueil / Parcourir / Créer / Activité / Connexion (`preuves/capture-twouichdroid-accueil-invite.png`). |
| Connexion | Onglet Connexion → « Rejoignez des millions de viewers » → Connexion → écran « Se connecter à Twitch » (Identifiant, Mot de passe, Se connecter, Continuer avec Google / Amazon / Apple ; message « Nous n'avons pas pu trouver de compte Google éligible sur cet appareil. »). Fenêtre `SECURE` : capture d'écran noire, texte lu dans l'arbre d'accessibilité (`preuves/ui-twouichdroid-connexion.xml`). **Connexion au compte non testée** à ce moment-là (pas d'identifiants ; nouvelle app = session non reprise) ; l'utilisateur s'est connecté au compte `compte de test` vers 18:43 (voir « Connexion, préchauffage et VOD (27/12 soir) »). |
| Live (invité) | Page de JLTomy ouverte en invité (aperçu live), 0 erreur (`preuves/capture-twouichdroid-live-invite.png`). |
| Réglages Lurk | Connexion → roue crantée en haut à droite → Paramètres → Lurk : écran « Lurk settings », « v1.15.0 · Twitch 31.7.0 », recherche OK (ex. « VOD » → VOD chapters ON, VOD skip interval « Twitch's default (-10 s, +30 s) »). Interrupteurs vus au défilement (48) et par la recherche, aux valeurs d'une installation neuve : Block client ads, Block display ads, Avoid stitched ads, Mute stitched ads, VOD chapters, Chat appearance ON ; 7TV / BetterTTV / FrankerFaceZ emotes, Anonymous chat, Auto-claim Drops / channel points, Emote and badge info, Emotes in the picker OFF (`preuves/capture-twouichdroid-lurk-settings.png`). Les réglages de l'ancienne app (7TV/BTTV/FFZ activés) ne sont **pas** repris. |
| Liens | **Avec les deux apps (17:56)** : `twitch://stream/mynthos` et `https://twitch.tv/mynthos` → sélecteur Android « Ouvrir avec : Twitch / TwouichDroid » (`ResolverActivity`) ; TwouichDroid choisi (« Une seule fois ») → chaîne Mynthos ouverte dans `com.twouich.droid` (même pid, 0 erreur ; `preuves/capture-twouichdroid-choix-lien.png`). **Après la désinstallation de l'ancienne Twitch (18:20)** : `twitch://stream/mynthos` résout directement vers TwouichDroid (`LandingActivity`, `isDefault=true`) et ouvre la chaîne Mynthos (0 erreur ; `preuves/capture-twouichdroid-lien-direct-mynthos.png`) ; `https://twitch.tv/mynthos` passe encore par le sélecteur (navigateur / TwouichDroid). |
| Raccourci « Lurk settings » | Présent pour `com.twouich.droid` (id `lurk_settings`, cible `…settings.SettingsActivity`) ; le lanceur BlueStacks n'affiche que son menu habituel au appui long (Info / Raccourci de bureau / Désinstaller) : pas testé depuis l'icône. |
| Préchauffage React Native | **Non déclenché** : thread `rn-host-prewarm` absent des 5 lancements à froid sondés (le 1er n'a pas été sondé), `preload-holder` jamais vu, 0 ligne `ReactNativeJS` sur les 6, 0 erreur (*) dans les 6 journaux (1459–2024 lignes chacun). L'app est **déconnectée** : l'accueil est le feed natif (Live / Clips), le feed React Native `TwitchRNDiscoveryFeed` ne se charge pas. Comparaison le 27/12 à 17:51, l'ancienne app étant encore installée et connectée (`tv.twitch.android.app`, pid 12771) : elle charge le feed RN (216 lignes `ReactNativeJS`, `Running "TwitchRNDiscoveryFeed"`, thread `preload-holder` vu à 17:51:53). Le préchauffage et le crash `libreactnative.so` restaient donc à revérifier après connexion : **fait le 27/12 à 19:22**, préchauffage RN et Home RN OK dans TwouichDroid connecté (voir « Connexion, préchauffage et VOD (27/12 soir) »). |

(*) erreurs = `rn-host-prewarm` / `SoLoaderDSONotFound` / `FATAL EXCEPTION` / `VerifyError` /
`libreactnative.so` / `UnsatisfiedLinkError` / `ANR in` / `Fatal signal` dans le logcat.

### Ce qui ne marche plus / limites (TwouichDroid)

- **Session et réglages non repris** : nouveau package = nouvelles données. Il faut se reconnecter au compte et
  refaire les réglages Lurk (dont 7TV / BTTV / FFZ emotes, OFF par défaut). L'utilisateur s'est reconnecté au compte
  `compte de test` vers 18:43 ; les réglages Lurk de TwouichDroid sont restés ceux par défaut de l'installation neuve.
- **Liens `twitch://…` et `twitch.tv/…`** : sélecteur Android quand les deux apps sont installées (constaté à 17:56).
  Depuis la désinstallation de l'ancienne Twitch (18:12), `twitch://stream/mynthos` va directement à TwouichDroid ;
  `https://twitch.tv/…` demande encore le choix (navigateur ou TwouichDroid).
- **Chaînes `tv.twitch.android.app` restantes dans le dex** (6 constantes, non modifiées par Clone app) : identifiants
  d'appareil/pub (`AdEdgeApi`, `kg`, `vb3`), « Bundle ID » d'analytics (`hjx`), en-tête Firebase de « Fix notifications »
  (`TwitchNotifications.firebaseHeader`, qui renvoie `tv.twitch.android.app` quand Fix notifications est ON) et une
  activité de test (`…consumer.TwitchPortalViewTestActivity`). Aucun plantage observé ; notifications push non testées.
- **Non testés** : connexion Google, Amazon, Apple, notifications push. La connexion au compte Twitch dans TwouichDroid
  n'a pas été faite par moi : c'est l'utilisateur qui s'est connecté vers 18:43 (voir « Connexion, préchauffage et VOD
  (27/12 soir) »). Risques connus : Google sign-in lié au package + signature du client OAuth officiel ; le patch
  « Clone app » prévient que la connexion Amazon et les liens d'app vérifiés peuvent ne plus marcher après re-signature.
- **Ancienne app désinstallée pendant les tests** : elle était installée et intacte pendant la comparaison (relancée à
  17:51 : connectée, feed RN chargé, 0 erreur), puis elle a été désinstallée sur BlueStacks à 18:12:31 via l'écran du
  désinstallateur Android (interaction tactile ; pas une de mes commandes). Sa session `compte de test` est perdue de ce côté ;
  l'ancien APK reste dans le dossier du projet. Seules restent installées `com.twouich.droid` et `com.s0und.s0undtv`.
- Journaux et captures : `preuves/logcat-twouichdroid-17h39-17h56.txt` (+ captures citées ci-dessus et
  `capture-twouichdroid-lanceur-apres-desinstallation.png`, `capture-twouichdroid-lien-direct-mynthos.png`) ; pour le
  27/12 soir : `preuves/logcat-twouichdroid-19h22-19h31-connexion-vod.txt`,
  `preuves/logcat-twouichdroid-20h33-20h34-vod-debloquee.txt` et les captures `capture-twouichdroid-19h22-…` à
  `capture-twouichdroid-20h34-…` (voir « Connexion, préchauffage et VOD (27/12 soir) »).
- **Incident pendant mes essais du correctif VOD (20:14–20:29)** : un `adb install -r` a visé par erreur l'APK non cloné
  (`tv.twitch.android.app`, Twitch 31.7.0 avec les patches Lurk mais sans le renommage) et a donc réinstallé l'ancienne
  Twitch sur BlueStacks ; je l'ai désinstallée à 20:29. État final vérifié (`pm list packages`) : `com.twouich.droid`
  seulement côté Twitch/TwouichDroid ; l'app Twouich (`com.s0und.s0undtv`) n'a pas été touchée. Les données de
  l'ancienne Twitch, désinstallée à 18:12, n'ont pas été restaurées (session `compte de test` de l'ancienne app non retrouvée).

## Connexion, préchauffage et VOD (27/12 soir)

- **Connexion** : l'utilisateur s'est connecté au compte `compte de test` dans TwouichDroid vers 18:43 (écran de connexion de
  l'app ; pas une de mes actions).
- **Préchauffage React Native, connecté (19:22)** : lancement à froid (force-stop puis `monkey`, pid 25650) ; sonde
  `/data/local/tmp/scan_twouich.sh` (noms de threads lus dans `/proc/<pid>/task/*/comm` pendant 15 s) :
  `rn-host-prewarm` vu à 19:22:48, `preload-holder` à 19:22:52 (`preuves/scan-twouichdroid-19h22-threads.txt`) ;
  logcat : 199 lignes `ReactNativeJS` dont
  `Running "TwitchRNDiscoveryFeed"` à 19:22:49, 0 erreur (*) sur 1973 lignes ;
  `preuves/capture-twouichdroid-19h22-accueil-connecte.png`. Le préchauffage RN et le Home RN fonctionnent donc dans
  TwouichDroid connecté (build installé à ce moment : 17:39, sans le correctif VOD).
- **VOD publique (19:23)** : `twitch://video/v2970060393` (archive Mynthos) → lecture OK + « Rediffusion du chat »
  (`preuves/capture-twouichdroid-19h23-vod-publique-mynthos.png`, `…-19h24-vod-publique-mynthos-avancee.png`),
  0 erreur.
- **VOD réservée aux abonnés avant correctif (19:31)** : `twitch://video/v2970076220` (archive kenbogard) → lecteur noir
  + « Cette vidéo est réservée aux abonnés. Abonnez-vous pour regarder et soutenir cette chaîne. »
  (`preuves/capture-twouichdroid-19h31-vod-abonnes-kenbogard-bloquee.png`), 0 erreur : le build du 17:39 n'avait pas de
  déblocage (Lurk 1.15.0 ne l'a pas). Voir la section suivante.
- **Après correctif (20:33–20:34, build du 20:33)** : la VOD kenbogard 2970076220 joue (image, chat dans la vidéo,
  « Rediffusion du chat » : `preuves/capture-twouichdroid-20h33-vod-abonnes-kenbogard-debloquee.png`,
  `preuves/capture-twouichdroid-20h34-vod-abonnes-kenbogard-debloquee-chat.png`) ; relance à froid à 20:34 : OK à
  nouveau ; VOD publique Mynthos relancée à 20:34 : OK (`preuves/capture-twouichdroid-20h34-vod-publique-verif.png`) ;
  0 erreur dans les 3 journaux (`preuves/logcat-twouichdroid-20h33-20h34-vod-debloquee.txt`).
- **Autre chaîne, VOD abonnés (20:58–21:12, otplol_)** : `twitch://video/v2962303269` (archive du 18/12, 2 h 56,
  « QUESTION POUR UN GLAÇON avec ZABOUTINE, CHIPS, NOI, TWEEKZ & GLOPO ») → elle joue : le compte à rebours du début
  avance (25:32 → 25:22 → 24:53 → 24:45 → 24:01 → 23:51) et « Rediffusion du chat » affiche « Natgame77: Dernière
  émission de l'année on est là » (`preuves/capture-twouichdroid-20h59-vod-abonnes-otplol-debloquee.png`, `…-chat.png`,
  `preuves/capture-twouichdroid-21h00-vod-abonnes-otplol-controles.png` qui montre la chaîne otplol_ et le titre) ;
  à 21:09 elle montre le plateau de l'émission et le chat replay (`preuves/capture-twouichdroid-21h09-vod-abonnes-otplol-contenu.png`) ;
  un glissement du curseur de la barre de progression fait sauter la lecture de 2:01 à 1:08 (position `media_session`
  7 329 026 → 4 120 189 ms, toujours en lecture ; `preuves/capture-twouichdroid-21h09-vod-abonnes-otplol-controles-2h01.png`
  puis `preuves/capture-twouichdroid-21h11-vod-abonnes-otplol-apres-saut.png` : question « Quelle est la question 5 ? »
  à l'écran, chat replay « Maveur: MAIS KEKL ») ; la lecture continue ensuite (4 189 238 ms à 21:12:15) ; 0 erreur sur
  les 7 relevés (2853–3965 lignes) ; journal `vsoFor vid=2962303269 subOnly=true` puis
  `VOD debloque 2962303269 -> …/720p60/index-dvr.m3u8` (`preuves/logcat-twouichdroid-20h58-21h11-vod-otplol.txt`).
- **Sauts, qualité et highlights (21:17–21:42)** : voir « Sauts et qualité dans les vidéos débloquées » et la section
  « VOD et highlights réservés aux abonnés ». L'app est ensuite passée sur le highlight gotaga 2962470266 (22:20–22:26) ;
  état final : réglage Auto, en lecture (voir la section des highlights).

(*) erreurs = `FATAL EXCEPTION` / `VerifyError` / `SoLoaderDSONotFound` / `libreactnative.so` / `UnsatisfiedLinkError` /
`ANR in` / `Fatal signal` dans le logcat.

## VOD et highlights réservés aux abonnés (correctif TwitchVodUnlock, 27/12 20:33 ; highlights 21:33)

Constat : le bundle Lurk 1.15.0 n'a pas de patch VODHunter (déblocage des VOD abonnés de PurpleTV) et Twitch renvoie
l'usher en 403 `vod_manifest_restricted`, que l'app traduit en `nso.VOD_SUBS_ONLY` → message « réservée aux abonnés ».

Principe : une VOD se charge via `qso.b(Uri, AccessTokenResponse, cont)` (classes2.dex) avec l'URL usher
`https://usher.ttvnw.net/vod/<id>.m3u8?nauth=…`. `fixes/patch_qso.py` ajoute au début de `qso.b` un appel à
`TwitchVodUnlock.vsoFor(url, accessTokenResponse)` :

- jeton non restreint (`chansub.restricted_bitrates` vide) → `null`, code d'origine inchangé (VOD publique = usher) ;
- jeton restreint (ex. kenbogard 2970076220 : 12 qualités dans `restricted_bitrates`) : GQL
  `video(id:) { broadcastType seekPreviewsURL }` (Client-ID public web `kimne78kx3ncx6brgo4mv6wki5h1ko`, sans compte) ;
  `seekPreviewsURL` = `https://<hôte>/<clé>/storyboards/<id>-info.json` donne la clé CDN ; le master HLS est reconstruit
  au format usher (`#EXT-X-TWITCH-INFO`, `#EXT-X-MEDIA:TYPE=VIDEO`, `#EXT-X-STREAM-INF`, URL absolues par qualité :
  `https://<hôte>/<clé>/<qualité>/index-dvr.m3u8` pour une **archive**, `https://<hôte>/<clé>/<qualité>/highlight-<id>.m3u8`
  pour un **highlight**) avec les qualités qui répondent (1080p60, 936p60, 720p60, 480p30, 360p30, 160p30, audio_only) ;
  si aucune qualité transcodée ne répond, repli sur la source `chunked` (`chunked/index-dvr.m3u8` ou
  `chunked/highlight-<id>.m3u8`) ; le master est analysé par `hat.m` et emballé dans `rso`/`vso` exactement comme
  `pso.onLoad` ; la coroutine reprend avec ce `vso` sans passer par `preload` (donc sans 403) ; le lecteur IVS joue
  ensuite le manifeste comme pour un VOD public ;
- échec (GQL, clé, aucune qualité) → `null`, comportement normal (message abonnés).

**Highlights (correctif du 21:33, build `f5582d65…`)** : la 1re version (build `98995850…`) ne construisait pour un
highlight qu'un flux source `chunked/highlight-<id>.m3u8` avec une résolution déclarée 1920x1080. Testé à 21:28 sur le
highlight abonné kenbogard 2964005405 (« MON KIZUNA EST MALADE », 15:08) : l'URL est trouvée et l'image s'affiche, mais
la lecture s'arrête aussitôt — le flux `chunked` réel est en 2560x1440 et le décodeur de BlueStacks refuse :
`AmazonIVS: Player stopping playback - error Decode:2 (ErrorNotSupported code 0 - Resolution 2560x1440not decodeable)`
(`state=2`, position 0 ; `preuves/logcat-twouichdroid-21h28-highlight-avant-correctif.txt`). Les highlights Twitch ont
aussi des renditions transcodées, sous `<qualité>/highlight-<id>.m3u8` (test CDN sur 2964005405 : 1080p60, 720p60,
480p30, 360p30, 160p30, audio_only → 200 ; 936p60 → 403 ; `chunked` → 200, 1440p). Le code utilise maintenant ces
URL par qualité (même boucle que les archives, suffixe `highlight-<id>.m3u8`), avec le `chunked` seulement en dernier
recours. Ce repli `chunked` déclare une résolution 1920x1080 alors que la source réelle peut être 2560x1440 (échec
probable de décodage sur BlueStacks, comme avant le correctif) : il n'est utilisé que si aucune rendition transcodée ne
répond, cas non rencontré ici. Seul `classes2.dex` change par rapport au build `98995850…`.

Fichiers : `fixes/TwitchVodUnlock.java` (source), `fixes/TwitchVodUnlock.smali` (smali compilé, fourni), `fixes/patch_qso.py`
(hook), `fixes/apply-fixes.sh` (baksmali/smali de classes2.dex, copie du smali, réassemblage), `fixes/rebuild_apk.py`
(remplace `classes2.dex`, `classes5.dex`, `classes7.dex` dans l'APK Morphe).

Vérifié (27/12 20:33–20:34, 20:58–21:12, 21:34–21:42, 22:20–22:26 et 22:35–22:43 ; builds `98995850…` pour les archives et
`f5582d65…` pour les highlights et la non-régression, relances à froid ; une 1re version du correctif, même principe avec un journal plus
bavard, avait déjà joué la VOD kenbogard à 20:28–20:29) :

- **kenbogard 2970076220** (archive ~7 h) se lit (2 captures à 20:33 et 20:34 avec images différentes + chat replay),
  journal `D TwitchVodUnlock: vsoFor vid=2970076220 subOnly=true` puis
  `D TwitchVodUnlock: VOD debloque 2970076220 -> https://d3stzm2eumvgb4.cloudfront.net/…/1080p60/index-dvr.m3u8`, 0 erreur ;
- **otplol_ 2962303269** (archive du 18/12, 2 h 56 ; jeton public du VOD : `restricted_bitrates` = 160p30, 360p30,
  480p30, 720p60, audio_only, chunked ; usher → 403) : le CDN CloudFront répond 200 pour 720p60, 480p30, 360p30, 160p30
  et audio_only, 403 pour 1080p60 et 936p60 ; journal `vsoFor vid=2962303269 subOnly=true` puis
  `VOD debloque 2962303269 -> …/01a8bfcadf7162f1ed54_otplol__318696159203_1797618845/720p60/index-dvr.m3u8` ; la VOD
  joue (compte à rebours du début qui avance, plateau de l'émission, chat replay ; captures
  `capture-twouichdroid-20h59-vod-abonnes-otplol-debloquee.png`, `capture-twouichdroid-20h59-vod-abonnes-otplol-chat.png`,
  `capture-twouichdroid-21h00-vod-abonnes-otplol-controles.png`, `capture-twouichdroid-21h09-vod-abonnes-otplol-contenu.png`,
  `capture-twouichdroid-21h09-vod-abonnes-otplol-controles-2h01.png`,
  `capture-twouichdroid-21h11-vod-abonnes-otplol-apres-saut.png`) ; le saut fonctionne : un glissement du curseur de la
  barre de progression, contrôles ouverts, fait passer la lecture de 2:01 à 1:08 (position `media_session` 7 329 026 →
  4 120 189 ms, `state=3` = lecture, 0 erreur) puis la lecture continue (4 189 238 ms à 21:12:15) ; un simple tap sur la
  barre ne suffit pas, et un glissement fait contrôles masqués ne fait rien ; 0 erreur sur les 7 relevés (2853–3965
  lignes ; journal `logcat-twouichdroid-20h58-21h11-vod-otplol.txt`) ;
- **Highlight abonné kenbogard 2964005405** (« MON KIZUNA EST MALADE », 15:08 ; `restricted_bitrates` = 1080p60, 160p30,
  360p30, 480p30, 720p60, audio_only, chunked ; usher → 403) : avec le build `f5582d65…`, journal
  `vsoFor vid=2964005405 subOnly=true` puis `VOD debloque 2964005405 -> …/1080p60/highlight-2964005405.m3u8` ; la lecture
  démarre (image nette, `state=3`, position qui avance, chat replay ; `capture-twouichdroid-21h34-highlight-abonnes-kenbogard-debloque.png`),
  l'écran des contrôles montre la chaîne kenbogard, le titre et 15:08 (`capture-twouichdroid-21h35-highlight-abonnes-kenbogard-controles.png`),
  l'écran Options liste 1080p60, 720p60, 480p30, 360p30, 160p30 et Audio uniquement (`capture-twouichdroid-21h36-highlight-options-qualite.png`) ;
  0 erreur, 0 erreur AmazonIVS (`logcat-twouichdroid-21h34-21h42-highlight-apres-correctif.txt`) ; état final à 21:56 :
  le highlight a été joué jusqu'au bout (position 907 953 ms = 15:07 sur 15:08, `state=2` en fin de lecture)
  (`capture-twouichdroid-21h41-highlight-abonnes-kenbogard-lecture.png`, Auto) ;
- **Highlight abonné otplol_ 1133353924** (LEC Summer 2021 Finale FNC vs MAD) : `vsoFor vid=1133353924 subOnly=true`
  puis `VOD debloque 1133353924 -> https://dgeft87wbj63p.cloudfront.net/…/720p60/highlight-1133353924.m3u8` (autre hôte
  CDN ; pas de 1080p60/936p60 pour ce highlight de 2021, 720p60 en tête) ; la lecture démarre (`state=3`, +6 s en 6 s,
  chat replay ; `capture-twouichdroid-21h40-highlight-abonnes-otplol.png`), 0 erreur ; Options : 720p60, 480p30, 360p30,
  160p30, Audio uniquement ;
- **Highlight abonné gotaga 2962470266** (« Temps fort : #KOZZYVCT ! On int sur RL puis aniimo avec Micka & Doig »,
  8:58, 18/12/2026 ; jeton public restreint à 7 qualités, usher → 403 ; CDN : 1080p60, 720p60, 480p30, 360p30, 160p30,
  audio_only et chunked → 200, 936p60 → 403) : 3e chaîne, testé à froid à 22:20 avec le build `f5582d65…` — `vsoFor
  vid=2962470266 subOnly=true` puis `VOD debloque 2962470266 -> …/599a15b6adaccd9fb2b6_gotaga_55172292240_2596752514/1080p60/highlight-2962470266.m3u8` ;
  la lecture démarre (image, chat replay, `state=3`, 10 887 ms à 22:20:37 puis +18 s en 18 s ;
  `capture-twouichdroid-22h20-highlight-abonnes-gotaga.png`), l'écran des contrôles montre Gotaga, le titre, 0:29 / 8:58
  et le bouton « S'abonner » (`capture-twouichdroid-22h20-highlight-abonnes-gotaga-controles.png`) ; Options : Auto,
  1080p60, 720p60, 480p30, 360p30, 160p30, Audio uniquement, vitesses x 0.5 à x 2.0
  (`capture-twouichdroid-22h22-highlight-gotaga-options.png`) ; glissement du curseur de la barre : 79 896 → 299 290 ms
  (1:20 → 4:59, `capture-twouichdroid-22h21-highlight-abonnes-gotaga-apres-glissement.png`), puis la lecture continue
  (301 804 ms 4 s plus tard) ; 480p30 : 1 400 kbit/s sur 20 s, sélection conservée
  (`capture-twouichdroid-22h23-highlight-gotaga-options-480p30.png`) ; « Audio uniquement » : lecture continue écran noir
  avec chat replay, 295 kbit/s sur 15 s (`capture-twouichdroid-22h23-highlight-gotaga-audio-uniquement.png`), retour sur
  Auto = vidéo de nouveau affichée, mais la lecture repart vers 1:00 (voir « Sauts et qualité »)
  (`capture-twouichdroid-22h26-highlight-abonnes-gotaga-lecture.png`) ; 0 erreur, 0 erreur AmazonIVS sur les 4 relevés
  (2672–3493 lignes ; `logcat-twouichdroid-22h20-22h26-highlight-gotaga.txt`) ; à 22:26:32 : 2:25, Auto, en lecture ;
- **Reprise de lecture après fermeture de l'app (22:35–22:43, build `f5582d65…`)** : fermeture = `am force-stop
  com.twouich.droid` (processus tué, pid vide, plus de session `media_session`) ; réouverture par l'icône du lanceur →
  l'app revient sur l'accueil (onglet Live, `capture-twouichdroid-22h39-reouverture-app-accueil.png`), pas sur le
  lecteur ; en rouvrant la même VOD (`twitch://video/v<id>`), la lecture reprend à la position mémorisée : archive
  abonnée otplol_ 2962303269 fermée à 5 266 769 ms (1:27:46) → position lue 5 256 001 ms (~1 s après le début de lecture,
  donc ~1:27:35, ~11 s plus tôt que la fermeture ; `capture-twouichdroid-22h39-vod-abonnes-otplol-reprise.png`), puis la
  lecture avance normalement (+19 729 ms en 19,7 s) ; highlight abonné gotaga 2967676798 (R6, 2:20:09) fermé à
  125 434 ms (2:05) → reprise vers 2:00 (121 758 ms lus ~3 s après le début ; `…-22h43-highlight-gotaga-avant-fermeture.png`,
  `…-22h43-highlight-gotaga-apres-reouverture.png`, mêmes messages du chat replay) ; **essai court** : le même highlight
  fermé à 0:37 (37 608 ms) est reparti de ~0:00 à la réouverture (`…-22h40-highlight-gotaga-avant-fermeture.png`) — la
  position n'avait probablement pas encore été enregistrée ; l'écart de quelques secondes avant la fermeture s'explique
  probablement par la fermeture brutale (force-stop), qui ne laisse pas l'app enregistrer la position exacte (non mesuré) ;
  0 erreur, 0 erreur AmazonIVS sur les 5 relevés (1793–3994 lignes ; `logcat-twouichdroid-22h35-22h43-reprise-apres-fermeture.txt`) ;
  état final à 22:45:06 : l'app est laissée sur le highlight gotaga 2967676798, réglage Auto, en lecture (3:34) ;
- **Toutes les qualités du menu Options (22:56–22:59, build `f5582d65…`)** : highlight abonné kenbogard 2970481960
  (« ASO 2 RUN 2 », 48:01 ; jeton public restreint à 7 qualités, 936p60 → 403 ; `vsoFor vid=2970481960 subOnly=true` puis
  `VOD debloque 2970481960 -> …/1080p60/highlight-2970481960.m3u8`) ; Options : Auto (coché), 1080p60, 720p60, 480p30,
  360p30, 160p30, Audio uniquement, vitesses x 0.5 à x 2.0 (`capture-twouichdroid-22h56-highlight-kenbogard-options-qualite.png`) ;
  chaque qualité appliquée joue (~15 s chacune : `state=3`, position qui avance de ~15 s, 0 erreur) et le débit reçu sur `eth0`
  décroît avec la qualité : 1080p60 10 716 kbit/s, 720p60 4 504, 480p30 941, 360p30 454, 160p30 354, Audio uniquement
  144 (débits CDN indicatifs, moyenne des 3 premiers segments = 28 s, au début du highlight et pas à la position lue :
  7 250 / 3 147 / 1 325 / 665 / 281 / 193 kbit/s — même ordre) ; la
  netteté de l'image (moyenne du Laplacien sur la zone vidéo des captures) décroît aussi : 15,50 / 12,20 / 9,06 / 7,03 / 3,51
  (`capture-twouichdroid-22h57-highlight-kenbogard-1080p60.png`, `…-22h57-…-720p60.png`, `…-22h57-…-480p30.png`,
  `…-22h58-…-360p30.png`, `…-22h58-…-160p30.png`, de nette à très floue) ; « Audio uniquement » : écran noir, commande
  allumée, 18:53 / 48:01, chat replay (`…-22h59-highlight-kenbogard-audio-uniquement.png`) ; retour sur Auto : vidéo de
  nouveau affichée, Auto coché (`…-22h59-highlight-kenbogard-options-auto.png`), mais la lecture est repartie de 5:15 au
  lieu de 18:53 (3e essai de ce comportement, cause non établie) ; 0 erreur, 0 erreur AmazonIVS sur les 2 relevés
  (2603 et 3390 lignes ; `logcat-twouichdroid-22h56-22h59-highlight-kenbogard-qualites.txt`) ; état final à 23:00:50 :
  6:57, Auto, en lecture ;
- **VOD publique Mynthos 2970060393** : `subOnly=false` → chemin usher normal, lecture OK ;
- **Non-régression sur le build `f5582d65…`** : archive abonné otplol_ 2962303269 → `…/720p60/index-dvr.m3u8`, lecture
  OK (+6 s en 6 s) ; VOD publique Mynthos 2970060393 → `subOnly=false`, lecture OK (+6 s en 6 s) ; 0 erreur.

Le journal ne contient jamais l'URL usher (elle porte le jeton `nauth` de session).

Non testé / limites : autres chaînes en VOD/highlight abonnés (trois chaînes testées : kenbogard, otplol_, gotaga) ;
double-tap simulé sans effet (non concluant, voir section
suivante) ; retour d'« Audio uniquement » vers Auto : la lecture est repartie vers 1:00, 1:04 ou 5:15 au lieu de la position
courante (3 essais, cause non établie) ; reprise après fermeture : marche pour l'archive et le highlight (voir ci-dessus), mais
testée seulement avec une fermeture `am force-stop` (glissement hors des apps récentes, bouton Retour : non testés) et en
relançant la VOD par lien `twitch://video/v<id>` (pas par l'historique de l'app) ; la position reprise est probablement un
point de sauvegarde périodique antérieur de quelques secondes à la fermeture (non mesuré), et un highlight regardé
seulement ~37 s avant la fermeture est reparti de ~0:00 ; rouvrir l'app seule ne revient pas sur le lecteur (accueil) ;
VOD supprimées (non gérées) ; si Twitch change la clé CDN, les noms de renditions
ou l'API GQL, le correctif retombe sur le message abonnés. C'est un contournement d'une restriction d'abonnement
(comme VODHunter), hors patches Lurk.

## Sauts et qualité dans les vidéos débloquées (27/12 21 h–22 h)

Testé sur la VOD archive abonnés otplol_ 2962303269 (build `98995850…`, même code de manifeste dans `f5582d65…` ;
options et bouton +30 re-vérifiés sur `f5582d65…` à 21:42), sur le highlight abonné kenbogard 2964005405 (build
`f5582d65…`), sur le highlight abonné gotaga 2962470266 (build `f5582d65…`, 22:20–22:26) et, pour toutes les qualités du
menu, sur le highlight abonné kenbogard 2970481960 (build `f5582d65…`, 22:56–22:59). Positions lues dans
`dumpsys media_session` (session `androidx.media3.session.id.Twitch`, `state=3` = lecture) ; débit reçu mesuré sur
`eth0` de BlueStacks (octets reçus / durée). Les relevés `media_session`, `rx_bytes` et `uiautomator dump` n'ont pas été
archivés tels quels : leurs valeurs sont transcrites dans ce tableau et dans les extraits de logs
`preuves/logcat-twouichdroid-21h17-21h28-vod-archive-saut-qualite.txt`,
`preuves/logcat-twouichdroid-21h34-21h42-highlight-apres-correctif.txt` et
`preuves/logcat-twouichdroid-22h20-22h26-highlight-gotaga.txt` et
`preuves/logcat-twouichdroid-22h56-22h59-highlight-kenbogard-qualites.txt` (qui contiennent aussi les compteurs des logs brutes) ;
0 erreur crash et 0 erreur AmazonIVS dans ces logs brutes.

| Action | Résultat |
|---|---|
| Glisser le curseur de la barre de progression (contrôles ouverts) | **Marche.** Archive : 7 329 026 → 4 120 189 ms (2:01 → 1:08), puis la lecture continue (+6 s en 6 s). Capture `…-21h11-vod-abonnes-otplol-apres-saut.png` (question à l'écran + chat replay à 1:08:40). Highlight gotaga 2962470266 : 79 896 → 299 290 ms (1:20 → 4:59), puis 301 804 ms 4 s plus tard (`…-22h21-highlight-abonnes-gotaga-apres-glissement.png`). Un glissement fait contrôles masqués ne fait rien (revérifié sur ce highlight). |
| Tap simple sur la barre de progression | **Rien** : la lecture continue au même endroit. |
| Glisser la barre contrôles masqués | **Rien** (le geste est capté par l'écran vidéo). |
| Bouton −10 s | **Marche.** Archive : 4 534 453 → 4 528 001 ms. Highlight : 76 001 → 67 000 ms. |
| Bouton +30 s | **Marche.** Archive : 4 547 347 → 4 579 646 ms, et sur `f5582d65…` 5 173 670 → 5 206 000 ms. Highlight : 43 416 → 76 001 ms. |
| Double-tap sur le côté de la vidéo (2 × `input tap` simulés, contrôles masqués) | **Aucun effet mesuré** (+3 012 ms en 3 s, +3 008 ms en 3 s) : non concluant, des taps adb simulés ne font pas un vrai double-tap ; non retesté autrement. |
| Menu Options (roue dentée en haut à droite du lecteur) | Liste les qualités du manifeste reconstruit : archive otplol_ = Auto, 720p60, 480p30, 360p30, 160p30, Audio uniquement ; highlight kenbogard = Auto, 1080p60, 720p60, 480p30, 360p30, 160p30, Audio uniquement ; highlight otplol_ = Auto, 720p60, 480p30, 360p30, 160p30, Audio uniquement ; highlight gotaga = Auto, 1080p60, 720p60, 480p30, 360p30, 160p30, Audio uniquement et vitesses x 0.5 à x 2.0 (`…-21h20-vod-archive-options-qualite.png`, `…-21h36-highlight-options-qualite.png`, `…-22h22-highlight-gotaga-options.png`) ; highlight kenbogard 2970481960 = Auto, 1080p60, 720p60, 480p30, 360p30, 160p30, Audio uniquement et vitesses x 0.5 à x 2.0 (`capture-twouichdroid-22h56-highlight-kenbogard-options-qualite.png`). Pas de 936p60 (refusé par le CDN : 403, pour ces vidéos). |
| Choisir une qualité + « Appliquer » | **Marche.** La sélection persiste (Options rouverte : la ligne 480p30 est cochée, `…-22h23-highlight-gotaga-options-480p30.png`). Effet mesuré : archive 160p30 = **307 kbit/s**, 480p30 = **1 630 kbit/s**, 720p60 = **3 684 kbit/s** ; highlight kenbogard 480p30 = **1 274 kbit/s**, 720p60 = **3 379 kbit/s** ; highlight gotaga 480p30 = **1 400 kbit/s**. Images : `…-21h26-vod-archive-160p30.png` (floue) et `…-21h27-vod-archive-720p60.png` (nette). **Série complète** sur le highlight kenbogard 2970481960 (~15 s par qualité, 16 s pour 360p30 ; Options → ligne → Appliquer, dans l'ordre 1080p60, 720p60, 480p30, 360p30, 160p30, Audio uniquement) : débit reçu = **10 716 / 4 504 / 941 / 454 / 354 / 144 kbit/s** ; débit CDN indicatif (moyenne des 3 premiers segments = 28 s, au début du highlight) = 7 250 / 3 147 / 1 325 / 665 / 281 / 193 kbit/s (même ordre ; valeurs indicatives : fenêtres courtes et tampon, le débit `eth0` compte aussi le chat replay ; l'ordre et les captures font foi) ; netteté (moyenne du Laplacien de la zone vidéo) = 15,50 / 12,20 / 9,06 / 7,03 / 3,51 ; captures `…-22h57-highlight-kenbogard-1080p60.png`, `…-22h57-highlight-kenbogard-720p60.png`, `…-22h57-highlight-kenbogard-480p30.png`, `…-22h58-highlight-kenbogard-360p30.png`, `…-22h58-highlight-kenbogard-160p30.png`. La lecture continue après chaque changement (`state=3`, position qui avance, 0 erreur). |
| Changement de qualité en cours de lecture | Au passage en 480p30 (archive), le lecteur redemande le manifeste : `vsoFor` est rappelé à 21:23:46 et ses 2 lignes journal apparaissent dans la même milliseconde (signe probable d'un service par le cache mémoire : une résolution complète prend ~0,7–0,9 s ; non mesuré). Pour 720p60, aucun nouvel appel ; la raison de cette différence n'est pas établie. |
| « Audio uniquement » | **Marche.** Testé sur le highlight gotaga : écran noir, lecture qui continue sans repartir de zéro (373 299 ms en 480p30 à 22:23:05 → 405 965 ms à 22:23:37, puis 411 961 ms 7 s plus tard ; 295 kbit/s sur 15 s), chat replay, bouton « Audio uniquement » allumé (`…-22h23-highlight-gotaga-audio-uniquement.png`). **Retour sur Auto** : la vidéo revient (capture `…-22h26-highlight-abonnes-gotaga-lecture.png`), mais la lecture repart vers 1:00 (depuis 7:22 au 1er essai, depuis 1:42 au 2e ; depuis 18:53 vers 5:15 au 3e, highlight kenbogard 2970481960) ; cause non établie. Revérifié sur le highlight kenbogard 2970481960 : écran noir, commande allumée, 18:53 / 48:01, chat replay, 144 kbit/s sur 15 s, position +15 s en 15 s (`…-22h59-highlight-kenbogard-audio-uniquement.png`). |
| Vitesse (x 0.5 … x 2.0) | Testée par l'utilisateur sur le highlight kenbogard 2970481960 : les vitesses x 0,5, x 1,0, x 1,5 et x 2,0 fonctionnent, la lecture avance à la vitesse choisie, rien ne casse. |

## Ouvrir les réglages

Twitch (ou TwouichDroid) → onglet **Connexion** → roue crantée en haut à droite → **Paramètres** → ligne **Lurk** (en bas, après
« Avis de confidentialité »). L'écran **Lurk settings** (v1.15.0 · Twitch 31.7.0) a une recherche et toutes les
options. Un raccourci « Lurk settings » est aussi publié sur l'icône (selon lanceur).

## Pubs et VOD

Interrupteurs **vérifiés à l'écran** dans Lurk settings après installation (ancien build `tv.twitch.android.app` ;
pour TwouichDroid, mêmes écrans, états par défaut détaillés dans la section TwouichDroid) :

| Interrupteur | État constaté | Effet |
|---|---|---|
| Block client ads | ON | refuse les pubs demandées par le client Twitch |
| Block display ads | ON | bannière/squeezeback, pubs audio, headliner, feed et sondes (natif + React Native) |
| Avoid stitched ads | ON | pendant un écran pub live, passe sur le flux « picture-by-picture » sans pub (≤ 360p) puis revient |
| Mute stitched ads | ON | si la pub est inévitable : coupe le son et masque la vidéo en noir jusqu'à la reprise |
| VOD chapters | ON | bouton « Chapters » dans le lecteur VOD (changements de jeu/catégorie) |
| VOD skip interval (Player gestures) | -10 s / +30 s | intervalle des boutons rewind/forward VOD, double-tap, gestes luminosité/volume en paysage |
| 7TV + BetterTTV + FrankerFaceZ emotes (Third-party emotes) | OFF au départ, passés à ON dans l'app (à refaire après chaque `pm clear`, voir « Non testé / limites ») | émotes tierces dans le chat ; l'écran Lurk settings a une recherche (taper « 7TV », « BetterTTV », « FrankerFaceZ ») |

Lurk 1.15.0 n'a pas de patch VODHunter : le déblocage des VOD et highlights réservés aux abonnés vient du correctif dex
`TwitchVodUnlock` (build TwouichDroid du 27/12 20:33, étendu aux highlights à 21:33 ; voir « VOD et highlights réservés
aux abonnés »).

Autres patches appliqués (49 au total pour l'ancien build, 0 échec — voir `patch-result.json` ; pour TwouichDroid :
51 patches, + Change app name et Clone app, voir `patch-result-twouichdroid.json`) : Disable analytics, Block cookie notice,
Clean share links, Remove tracking permissions, Watch without signing in, Anonymous chat, Use native player,
Show video stats, Refresh stream (appui long sur la roue du lecteur), Force ExoPlayer*, Normal latency*, Latency
badge*, Sleep timer*, Fill screen*, Force landscape*, Background audio, Tablet layout, Navigation bar position,
AMOLED black, Fix notifications, Fix stuck start screen, Disable autoplay, Default startup tab, Chat timestamps,
Chat keywords, Chat appearance, Chat overlay, Compact chat, Show deleted messages, Highlight first-time chatters,
Emote and badge info, Hide mature content warning, Hide Bits tipping, Hide subscription upsells, Hide Home
sections, Hide chat highlights, Hide player buttons, Auto-claim channel points, Auto-claim Drops, Clip download,
Third-party badges, Lurk icon.

\* Chaque patch ajoute ses interrupteurs/choix dans Lurk settings ; l'état initial varie : les 4 interrupteurs
pubs, VOD chapters, VOD skip interval, Chat timestamps sont ON ; Force ExoPlayer, Normal latency, Latency badge, Sleep
timer, Fill screen, Force landscape, Show video stats, Hide mature content warning, Hide Bits tipping, Hide
subscription upsells, Third-party badges, Emote and badge info, Emotes in the picker, Hide Clip/Share button,
Hide Continue watching/offline/recommended et 7TV/BetterTTV/FrankerFaceZ emotes sont OFF au départ (à activer
  dans Lurk settings). Non appliqués (ancien build) : Playlist proxy, Change app name, Hide Clips, Clone app, Default
video quality ; pour TwouichDroid, Change app name et Clone app sont appliqués.

## Vérifié sur BlueStacks (27/12/2026)

- Installation et lancement OK (libs arm64 via la traduction ARM de BlueStacks, libhoudini).
- Ligne **Lurk** dans Paramètres → écran Lurk settings OK, avec les interrupteurs ci-dessus aux états indiqués.
- Live (Mynthos, otplol_) en lecteur natif : vidéo OK + chat avec horodatage des messages (Chat timestamps).
- Pub stitchée à l'ouverture d'un live : image noire + « Ad » (Mute stitched ads coupe et masque la pub).
- VOD (archive Mynthos 2970060393) : lecture OK, chat replay OK, bouton Chapters présent → « This video has no
  chapters » (cette VOD n'a pas de chapitres côté Twitch).
- VOD avec chapitres (alexby11, vidéo 2956740523) : le bouton Chapters liste « 0:00 Just Chatting »,
  « 1:54:32 Grand Theft Auto VI », « 3:16:57 Just Chatting » ; un tap sur 1:54:32 amène le lecteur à 1:54:40
  (jeu GTA VI) et un tap sur 3:16:57 à 3:17:06 (Just Chatting) — le saut au chapitre choisi marche. Cette VOD est
  classée mature : l'app affiche d'abord l'écran « Une seconde… » avec le bouton « Regarder » (Hide mature
  content warning est OFF au départ).
- Émote 7TV dans le chat live de Mynthos (27/12 ~10:31, chat actif) : le message IRC brut
  `NinNin79: c'est la batterie qui s'use non ?` s'affiche dans l'app « c'est la batterie qui s'use [émote] [émote] »,
  soit l'image de l'émote 7TV `non` (personnage bleu/vert) puis celle de l'émote 7TV `?` (point d'interrogation rouge,
  animé), au lieu du texte. Idem pour `Herve_Le_Vrai: Tu vas Ropeindre ?` (« ? » rouge en image). Ces deux codes sont
  dans le set 7TV de la chaîne (set « AZ », 714 émotes, IDs `01HBBYCBC8000BY5AAK49PRDNV` et `01GTPEZZRR000E0XCKB736GR9V`)
  et absents des émotes Twitch natives du message (tag IRC `emotes`). Comparaison : côté chat Twitch officiel sans
  extension, le message reste du texte brut « non ? » (le chat de 7tv.app n'a pas été ouvert).
  Sans les options 7TV (données de l'app effacées, avant de les réactiver), `00Ante00: OMG` — code d'une émote 7TV
  de la chaîne — restait affiché en texte « OMG » ; une fois 7TV activé (puis force-stop + relance), les captures
  suivantes montrent les images.
- Émote BTTV dans le chat live de Mynthos (27/12 11:01, chat actif) : le message IRC brut
  `bibicloud: pugPls dancer` (reçu à 11:01:38) donne `pugPls[bttv] dancer[7tv]`, sans émote Twitch native (tag IRC
  `emotes` absent). À l'écran (capture `preuves/capture-11h02-bttv-pugPls.png`, 11:02:23) : « 11:01 bibicloud: [image]
  [image] » — d'abord l'image de l'émote BTTV `pugPls` (carlin dans un bol, identique à la référence CDN BetterTTV,
  voir `preuves/compare-bttv-pugPls.png`), puis celle de l'émote 7TV `dancer` (`01M0SX2SQ9BT7TN2NQQQ8M01KN`, silhouette
  qui danse). `pugPls` est une émote BTTV partagée de la chaîne (`sharedEmotes`, id `5de88ccef6e95977b50e6eb1`) ; elle
  n'est ni dans le set 7TV (714 émotes) ni dans le set FFZ (29), ni dans les sets globaux 7TV, BTTV, FFZ, donc seul
  l'interrupteur BetterTTV peut l'afficher.
- Émote FFZ dans le chat live de Mynthos (27/12 11:02, chat actif) : le message IRC brut `00Ante00: KEKW` (reçu à
  11:02:30) donne `KEKW[ffz]`, sans émote Twitch native (tag IRC `emotes` absent). À l'écran (capture
  `preuves/capture-11h03-ffz-KEKW.png`, 11:03:13) : « 11:02 00Ante00: [image] » — le visage rieur de l'émote FFZ `KEKW`,
  identique à la référence CDN FrankerFaceZ (id `381875`, set « Channel: Mynthos » ; voir `preuves/compare-ffz-KEKW.png`).
  `KEKW` n'est ni dans le set 7TV ni dans le set BTTV de la chaîne (ni dans les sets globaux 7TV, BTTV, FFZ), donc
  seul l'interrupteur FrankerFaceZ peut l'afficher. Autre message, IRC seul : `Ithendyr: … se marrer KEKW` (11:01:07)
  → `KEKW[ffz]`. Lignes IRC : `preuves/irc-mynthos-11h01-11h11.txt`.

## Correctifs du 27/12 (crash à la connexion, React Native, VOD abonnés)

- **Crash au moment de la connexion** : `java.lang.VerifyError: Verifier rejected class qv70: java.lang.Object qv70.emit(java.lang.Object, eia): [0xFFFFFFFF] invalid branch target -340 (-> 0x9) at 0x15d`
  (logcat 11:17:10, pid 22925, après l'ouverture de la connexion à 11:15:59). Le patch Lurk **Chat overlay** (1.15.0)
  injecte dans `Lqv70;->emit` (classes7.dex) un `if-eqz` dont la cible de branche est fausse (-340 au lieu de +6).
  Lurk l'a corrigé en amont (branche main : commentaire « issue 49 », `addInstructionsWithLabels` ; CHANGELOG 1.16.0
  « stop dual-format streams from crashing the app ») mais aucune version 1.15.x/1.16 ne cible Twitch 31.7.0.
  Correctif appliqué au dex : l'offset passe de -340 à +6, la cible devient
  `invoke-static ... TwitchChatOverlay->channel` (code unit 0x163). Fichier : `fixes/patch_classes7.py`.
- **Crash `rn-host-prewarm` / `SoLoaderDSONotFoundError: couldn't find DSO to load: libreactnative.so`** (relance
  après le crash, Home React Native) : SoLoader (`DirectApkSoSource`) cherche les libs dans `base.apk!/lib/x86_64`
  (ABI x86_64 de BlueStacks) alors que l'APK n'a que `lib/arm64-v8a`. Correctif : dans
  `TwitchRNHost.ensureSoLoaderInitialized(Context)` (classes5.dex), après `SoLoader.init(...)` et avant
  `DefaultNewArchitectureEntryPoint.load()`, ajout d'un `DirectApkSoSource` construit sur
  `sourceDir + "!/lib/arm64-v8a"` puis `SoLoader.prependSoSource(...)` (smali : `fixes/TwitchRNHost.smali`,
  réassemblé avec smali 3.0.10 par `fixes/apply-fixes.sh`).
- Installation (ancien build `tv.twitch.android.app`) : `adb install -r` (même clé `morphe.keystore`, signature v2, zipalign) → données et session
  conservées (pas de réinitialisation ; les réglages Lurk n'ont pas été revérifiés un par un). Vérifié de 11:27 à
  11:30 : l'app démarre **connectée** sur l'accueil (« Suivis / Live / Clips », « From channels you follow » ;
  `preuves/capture-11h28-accueil-connecte.png`), le Home React Native se charge (`ReactNativeJS: Lurk Twitch: chat
  consumers installed`, `Running "TwitchRNDiscoveryFeed"`), un live (Mynthos, 11:29) s'ouvre en lecteur vertical avec
  le chat actif (`preuves/capture-11h29-live-mynthos-chat.png`, « Chat réservé aux followers » donc connecté).
  Contrôles logcat : aucune `FATAL EXCEPTION` / `VerifyError` / `SoLoaderDSONotFound` au lancement (vers 11:28) ni à
  l'ouverture du live (vers 11:29) ; buffer relu à 11:30 (il ne remonte qu'à 11:29:15) : 0 occurrence
  (`preuves/logcat-11h27-11h29-correctif.txt`).
- Non refait moi-même : la saisie des identifiants (session de l'utilisateur conservée) ; la connexion Amazon/Google.
- **Déblocage des VOD et highlights réservés aux abonnés** (classes2.dex) : ajout de la classe `TwitchVodUnlock` et hook
  dans `qso.b` (`fixes/patch_qso.py`) — voir « VOD et highlights réservés aux abonnés (correctif TwitchVodUnlock, 27/12 20:33 ; highlights 21:33) ».

## Non testé / limites

Pour TwouichDroid (`com.twouich.droid`) : voir « Ce qui ne marche plus / limites (TwouichDroid) » ci-dessus. Les points
ci-dessous concernent l'ancien build (`tv.twitch.android.app`, nom « Twitch »).

- **Connexion à un compte** : la session ouverte par l'utilisateur (11:17) est conservée et fonctionne avec l'APK
  corrigé ; la saisie identifiants/mot de passe après correctif et la connexion Amazon/Google n'ont pas été refaites.
- Émotes tierces : une émote de chaque source — 7TV (`non`, `?`), BTTV (`pugPls`), FFZ (`KEKW`) — a été vérifiée à
  l'écran avec son message IRC (voir ci-dessus) ; les autres codes n'ont pas été vérifiés un par un.
- Crash `rn-host-prewarm` / `SoLoaderDSONotFoundError: libreactnative.so` (avant le correctif du 27/12 : constaté entre
  10:20 et 10:23 puis vers 10:57 ; le `pm clear` ne servait que de contournement) : plus produit après le correctif
  `DirectApkSoSource` sur les lancements testés (11:27–11:30 ; puis 15:12–15:17 : app laissée ouverte 60 s sur le
  live Mynthos, puis 4 relances à froid de 30 s chacune). Sur ces 4 relances : 0 ligne `rn-host-prewarm` dans le
  logcat, 0 `SoLoaderDSONotFound`, 0 `FATAL EXCEPTION`, 0 `VerifyError` ; le Home React Native se charge à chaque fois et
  l'app reste connectée (`preuves/logcat-15h12-15h17-relances.txt`, `preuves/capture-15h17-accueil-connecte-relance4.png`).
  Le préchauffage n'écrit rien dans le logcat quand il réussit ; il a été vérifié autrement, par le nom du thread
  `rn-host-prewarm` lu dans `/proc/<pid>/task/*/comm` pendant 15 s après chaque lancement : vu 6 fois sur 6
  lancements à froid (15:29–15:31), suivi du thread `preload-holder`, avec 0 erreur `libreactnative.so` / `FATAL` /
  `VerifyError`. Puis session de navigation (onglets Suivis/Live/Clips, Parcourir, Profil, Activité, retour accueil,
  clip, `twitch://stream/mynthos`, 15:32–15:34) : 0 erreur, même pid. Voir `preuves/logcat-15h29-15h34-prewarm.txt`
  et `preuves/capture-15h34-accueil-connecte-apres-prewarm.png`. Le crash `libreactnative.so` ne revient pas sur ces
  tests ; le thread `rn-host-prewarm` n'a été vu qu'au démarrage à froid (pas pendant la navigation), donc ces essais
  ne couvrent que 6 démarrages à froid.
- Une pub stitchée non évitable joue quand même (son coupé + écran noir) ; « Avoid stitched ads » dépend des flux
  picture-by-picture proposés par Twitch.
- À l'ouverture d'un live sans compte, Twitch affiche sa feuille « Inscrivez-vous pour regarder la vidéo verticale » :
  toucher au-dessus ou flèche Retour pour la fermer.

## Reconstruire (Git Bash)

```bash
BASE_APK=/chemin/twitch-31.7.0.apk ./build.sh
```

- `BASE_APK` : APK Twitch 31.7.0 d'origine, versionCode 3107006, arm64 (celui utilisé vient de `assets/lspatch/origin.apk`
  de PurpleTV-ReVive 1.9.3 : release GitHub `alienware377/PurpleTV-ReVive` tag `v1.9.3-twitch31.7.0`,
  fichier `twitch-31.7.0-purpletv-revive-1.9.3-patched.apk` ; l'APKMirror « 31.7.0 BUNDLE 4 arm64-v8a + armeabi-v7a »
  est un bundle de splits, non utilisé ici).
- Java 21 (Zulu 21) ; Morphe Desktop 2.8.0 est téléchargé s'il manque dans un dossier de travail temporaire
  (`$TMPDIR/twouichdroid-31.7.0-build` ; surchargeable par `WORK=…`) ; la clé `morphe.keystore` est recopiée pour
  garder la même signature que ce build (clé non versionnée : un clone du dépôt doit la fournir). `OPTIONS` (défaut : `twouichdroid-options.json`) et `OUT_APK`
  (défaut : `twouichdroid-31.7.0-lurk-1.15.0.apk`) sont aussi surchargeables par l'environnement.
- Étapes : Morphe applique les patches avec `--options-file twouichdroid-options.json` (51 patches activés, dont
  « Change app name » `appName=TwouichDroid` et « Clone app » `packageName=com.twouich.droid`) et produit
  `$WORK/morphe-patched.apk`, puis `fixes/apply-fixes.sh` applique les 3 correctifs dex
  (`fixes/patch_classes7.py` ; baksmali/smali 3.0.10 avec `fixes/TwitchRNHost.smali` ; baksmali/smali de classes2.dex
  avec `fixes/patch_qso.py` + `fixes/TwitchVodUnlock.smali` ; `fixes/rebuild_apk.py`, qui remplace `classes2.dex`,
  `classes5.dex` et `classes7.dex`),
  zipaligne et signe en v2 avec la même clé que Morphe (`$WORK/morphe-data/morphe.keystore`, sinon
  `morphe.keystore` du dossier ; alias `morphe`, mot de passe `Morphe`). Outils téléchargés si
  absents dans `$WORK/tools` : jars smali/baksmali 3.0.10 (GitHub baksmali/smali, release 3.0.10) et build-tools r34
  (`zipalign.exe`, `lib/apksigner.jar` ; dl.google.com). Il faut aussi Python 3 (stdlib seulement), `curl` et `unzip`.
- Sortie par défaut : `twouichdroid-31.7.0-lurk-1.15.0.apk`. Vérifié pour le build livré `f5582d65…` : `build.sh` relancé
  en entier sur l'APK d'origine (même dossier de travail : Morphe 2.8.0 réappliqué aux 51 patches sur l'APK source,
  sortie `out_build3.apk`) redonne l'APK livré, identique octet pour octet
  (SHA-256 `f5582d6528d4d354a97620f569b0d64b7b5f1a4f770d66238df20129c90a3964`) ; `fixes/apply-fixes.sh` relancé deux
  fois sur le même `morphe-patched.apk` redonne aussi ce même SHA-256 (outils, jar Morphe et clé déjà présents dans le
  dossier de travail). Même contrôle fait pour le build `98995850…` (sortie `out_build2.apk`).
- `fixes/TwitchVodUnlock.smali` est fourni : `build.sh` n'a pas besoin de javac/d8. Pour le régénérer après modification
  de `fixes/TwitchVodUnlock.java` : `WORK=… [JAVAC=…] fixes/rebuild-vodunlock.sh` (javac 17 `--release 8` avec un stub
  `android.util.Log` écrit par le script — la classe ne référence que `android.util.Log`, `java.io.*`, `java.net.*` et
  `java.util.*` —, `d8 --release --min-api 26` du build-tools r34 extrait du zip présent dans `$WORK/tools`, puis
  `baksmali 3.0.10 d` ; le script remplace `fixes/TwitchVodUnlock.smali`), puis relancer `build.sh` ou
  `fixes/apply-fixes.sh`. Vérifié : le smali régénéré (correctif highlights) est identique à celui livré (même SHA-256
  `7bfcc66020ed88981d50146d7a3d79001517457debc50ada3b6d12d628553b40`, 1 690 lignes).
- Ancien build (49 patches, package `tv.twitch.android.app`, nom « Twitch ») : `twitch-31.7.0-lurk-1.15.0.apk` conservé
  (elle n'est plus installée sur BlueStacks depuis 18:12) ; pour refaire ce type de build : copier
  `twouichdroid-options.json` (p. ex. `purpletv-options.json`), y passer « Change app name » et « Clone app » à
  `"enabled": false`, puis `OPTIONS=$PWD/purpletv-options.json OUT_APK=$PWD/twitch-31.7.0-lurk-1.15.0.apk ./build.sh`.
  Avec les correctifs actuels, l'APK obtenu diffère de l'ancien APK archivé (SHA-256 `805904fe…`, 49 patches, avant le
  correctif VOD) : il contient aussi les 3 correctifs dex.

## Fichiers

Dépôt GitHub : https://github.com/Endymi0n74/TwouichDroid (branche `master`), release `v31.7.0` :
https://github.com/Endymi0n74/TwouichDroid/releases/tag/v31.7.0 (assets `twouichdroid-31.7.0-lurk-1.15.0.apk` et
`SHA256SUMS.txt`, qui donne son SHA-256).
Sont versionnés : scripts, correctifs, README, `preuves/`, options Morphe et bundle Lurk. Ne sont **pas** versionnés
(`.gitignore`) : les deux APK `*.apk` (140 Mo chacun, trop gros pour Git ; seul l'APK TwouichDroid est joint à la
release, l'ancien APK `twitch-31.7.0-lurk-1.15.0.apk` reste local) et `morphe.keystore` (clé de signature gardée locale :
publiée, elle permettrait de signer une fausse mise à jour de l'app).

- `twouichdroid-31.7.0-lurk-1.15.0.apk` — APK TwouichDroid (package `com.twouich.droid`, nom TwouichDroid, 51 patches,
  SHA-256 `f5582d6528d4d354a97620f569b0d64b7b5f1a4f770d66238df20129c90a3964`, 140 539 385 o ; seul `classes2.dex` diffère
  du build précédent `98995850…` : correctif highlight). Non versionné : asset de la release `v31.7.0`.
- `twitch-31.7.0-lurk-1.15.0.apk` — ancien APK (package `tv.twitch.android.app`, nom Twitch, 49 patches), local
  uniquement, non versionné.
- `build.sh` — commande de patch reproductible (utilise `twouichdroid-options.json`).
- `twouichdroid-options.json` — options Morphe : 51 patches activés, `appName=TwouichDroid`, `packageName=com.twouich.droid`.
- `patch-result-twouichdroid.json` — résultat Morphe du build TwouichDroid (51 patches, 0 échec).
- `lurk-1.15.0.mpp` — bundle de patches (release GitHub jordanwoodson/lurk-morphe-patches v1.15.0).
- `morphe.keystore` — clé de signature générée par Morphe pour ce build (gardée locale, non versionnée ; mot de passe
  `Morphe`, alias `morphe`).
- `patch-result.json` — résultat Morphe de l'ancien build (49 patches appliqués, 0 échec, étapes PATCHING/REBUILDING/SIGNING OK).
- `fixes/` — correctifs dex du 27/12 : `apply-fixes.sh` (orchestration), `patch_classes7.py` (offset `qv70.emit`),
  `TwitchRNHost.smali` (source smali modifiée de `ensureSoLoaderInitialized`), `TwitchVodUnlock.java` + `.smali`
  (déblocage des VOD archives et des highlights abonnés), `rebuild-vodunlock.sh` (régénère le smali VOD depuis le Java),
  `patch_qso.py` (hook `qso.b`), `rebuild_apk.py` (remplacement de `classes2.dex`,
  `classes5.dex`, `classes7.dex`) ; `probes/` : `find_subonly.py` (liste les archives d'une chaîne et dit si leur jeton
  est restreint aux abonnés, via GQL ; ex. `python fixes/probes/find_subonly.py otplol_`), `tok_probe.py` (jeton du
  VOD + réponse de l'usher), `cf_probe.py` (seekPreviewsURL et test des qualités CloudFront, archives),
  `find_highlights.py` (highlights d'une chaîne et restriction de leur jeton ; ex. `python
  fixes/probes/find_highlights.py gotaga`) et `hl_probe.py` (pour un highlight : clé CDN, renditions
  `<qualité>/highlight-<id>.m3u8`, jeton public, réponse de l'usher ; ex. `python fixes/probes/hl_probe.py 2962470266`)
  — outils de vérification des tests VOD (archives otplol_ ; highlights kenbogard, otplol_, gotaga).
- `preuves/` — `capture-11h02-bttv-pugPls.png`, `capture-11h03-ffz-KEKW.png`, les deux `compare-*.png` et
  `irc-mynthos-11h01-11h11.txt` (vérifications BTTV/FFZ vers 11:01–11:03 ; les captures 7TV de 10:31 n'ont pas été
  conservées) ; `capture-11h28-accueil-connecte.png`, `capture-11h29-live-mynthos-chat.png` et
  `logcat-11h27-11h29-correctif.txt` (vérifications après correctif) ; `capture-15h11-live-mynthos-avant-relances.png`,
  `capture-15h17-accueil-connecte-relance4.png` et `logcat-15h12-15h17-relances.txt` (ouverture prolongée + 4 relances
  du 27/12 après 15h12) ; `capture-15h34-accueil-connecte-apres-prewarm.png` et `logcat-15h29-15h34-prewarm.txt`
  (déclenchement du préchauffage `rn-host-prewarm`, 6 lancements à froid + navigation) ; `capture-twouichdroid-lanceur.png`,
  `capture-twouichdroid-accueil-invite.png`, `capture-twouichdroid-lurk-settings.png`,
  `capture-twouichdroid-lurk-recherche-vod.png`, `capture-twouichdroid-choix-lien.png`,
  `capture-twouichdroid-live-invite.png`, `ui-twouichdroid-connexion.xml` et `logcat-twouichdroid-17h39-17h56.txt`
  (TwouichDroid : nom, package, connexion, réglages Lurk, liens, préchauffage RN, 27/12 17:39–17:56) ;
  `capture-twouichdroid-19h22-accueil-connecte.png`, `capture-twouichdroid-19h23-vod-publique-mynthos.png`,
  `capture-twouichdroid-19h24-vod-publique-mynthos-avancee.png`, `capture-twouichdroid-19h31-vod-abonnes-kenbogard-bloquee.png`,
  `capture-twouichdroid-20h33-vod-abonnes-kenbogard-debloquee.png`, `capture-twouichdroid-20h34-vod-abonnes-kenbogard-debloquee-chat.png`,
  `capture-twouichdroid-20h34-vod-publique-verif.png`, `logcat-twouichdroid-19h22-19h31-connexion-vod.txt` et
  `logcat-twouichdroid-20h33-20h34-vod-debloquee.txt` (connexion de l'utilisateur, préchauffage RN connecté, VOD publique,
  VOD abonnés bloquée puis débloquée, 27/12 19:22–20:34), `scan-twouichdroid-19h22-threads.txt` (sortie de la sonde
  de threads `/data/local/tmp/scan_twouich.sh`) ; test otplol_ (27/12 20:58–21:12) :
  `capture-twouichdroid-20h59-vod-abonnes-otplol-debloquee.png`, `capture-twouichdroid-20h59-vod-abonnes-otplol-chat.png`,
  `capture-twouichdroid-21h00-vod-abonnes-otplol-controles.png`, `capture-twouichdroid-21h09-vod-abonnes-otplol-contenu.png`,
  `capture-twouichdroid-21h09-vod-abonnes-otplol-controles-2h01.png`, `capture-twouichdroid-21h11-vod-abonnes-otplol-apres-saut.png`
  et `logcat-twouichdroid-20h58-21h11-vod-otplol.txt` ; sauts, qualité et highlights (27/12 21:17–21:42) :
  `capture-twouichdroid-21h17-vod-archive-controles.png`, `capture-twouichdroid-21h20-vod-archive-options-qualite.png`,
  `capture-twouichdroid-21h20-vod-archive-options-480p30-coche.png`, `capture-twouichdroid-21h26-vod-archive-160p30.png`,
  `capture-twouichdroid-21h27-vod-archive-options-720p60.png`, `capture-twouichdroid-21h27-vod-archive-720p60.png`,
  `capture-twouichdroid-21h28-highlight-abonnes-avant-correctif-image-figee.png`,
  `capture-twouichdroid-21h34-highlight-abonnes-kenbogard-debloque.png`,
  `capture-twouichdroid-21h35-highlight-abonnes-kenbogard-controles.png`,
  `capture-twouichdroid-21h36-highlight-options-qualite.png`, `capture-twouichdroid-21h37-highlight-options-480p30.png`,
  `capture-twouichdroid-21h40-highlight-abonnes-otplol.png`, `capture-twouichdroid-21h41-highlight-abonnes-kenbogard-lecture.png`,
  `logcat-twouichdroid-21h17-21h28-vod-archive-saut-qualite.txt`, `logcat-twouichdroid-21h28-highlight-avant-correctif.txt`
  et `logcat-twouichdroid-21h34-21h42-highlight-apres-correctif.txt` ; highlight abonné gotaga 2962470266 (27/12 22:20–22:26) :
  `capture-twouichdroid-22h20-highlight-abonnes-gotaga.png`, `capture-twouichdroid-22h20-highlight-abonnes-gotaga-controles.png`,
  `capture-twouichdroid-22h21-highlight-abonnes-gotaga-apres-glissement.png`, `capture-twouichdroid-22h22-highlight-gotaga-options.png`,
  `capture-twouichdroid-22h23-highlight-gotaga-options-480p30.png`, `capture-twouichdroid-22h23-highlight-gotaga-audio-uniquement.png`,
  `capture-twouichdroid-22h26-highlight-abonnes-gotaga-lecture.png` et `logcat-twouichdroid-22h20-22h26-highlight-gotaga.txt` ;
  reprise après fermeture de l'app (27/12 22:35–22:43) : `capture-twouichdroid-22h39-reouverture-app-accueil.png`,
  `capture-twouichdroid-22h39-vod-abonnes-otplol-reprise.png`, `capture-twouichdroid-22h40-highlight-gotaga-avant-fermeture.png`,
  `capture-twouichdroid-22h43-highlight-gotaga-avant-fermeture.png`, `capture-twouichdroid-22h43-highlight-gotaga-apres-reouverture.png`
  et `logcat-twouichdroid-22h35-22h43-reprise-apres-fermeture.txt` ; toutes les qualités du menu sur le highlight abonné
  kenbogard 2970481960 (27/12 22:56–22:59) : `capture-twouichdroid-22h56-highlight-kenbogard-options-qualite.png`,
  `capture-twouichdroid-22h57-highlight-kenbogard-1080p60.png`, `capture-twouichdroid-22h57-highlight-kenbogard-720p60.png`,
  `capture-twouichdroid-22h57-highlight-kenbogard-480p30.png`, `capture-twouichdroid-22h58-highlight-kenbogard-360p30.png`,
  `capture-twouichdroid-22h58-highlight-kenbogard-160p30.png`, `capture-twouichdroid-22h59-highlight-kenbogard-audio-uniquement.png`,
  `capture-twouichdroid-22h59-highlight-kenbogard-options-auto.png` et
  `logcat-twouichdroid-22h56-22h59-highlight-kenbogard-qualites.txt` (79 fichiers dans `preuves/`).
>>>>>>> 2dc4561 (Add English translation of README (README.en.md) and cross-link both versions)
