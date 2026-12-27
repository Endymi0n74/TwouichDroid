# Usage : python fixes/probes/hl_probe.py <id_highlight> [<id_highlight> ...]
# Pour un highlight : titre/type/duree (GQL video(id:)), cle CDN (seekPreviewsURL), test HEAD des renditions
# <qualite>/highlight-<id>.m3u8 (1080p60, 936p60, 720p60, 480p30, 360p30, 160p30, audio_only, chunked),
# puis jeton public sans compte (restreint ?) et reponse de l'usher.
# Sonde utilisee pour le test du highlight abonne gotaga 2962470266.
import json, urllib.request, urllib.parse, sys
CID = "kimne78kx3ncx6brgo4mv6wki5h1ko"

def gql(q, headers=None):
    h = {"Client-ID": CID, "Content-Type": "application/json", "User-Agent": "Mozilla/5.0"}
    if headers: h.update(headers)
    req = urllib.request.Request("https://gql.twitch.tv/gql", data=json.dumps({"query": q}).encode(), headers=h)
    with urllib.request.urlopen(req, timeout=20) as r:
        return json.loads(r.read().decode())

def head(url):
    req = urllib.request.Request(url, method="HEAD", headers={"User-Agent": "Mozilla/5.0"})
    try:
        with urllib.request.urlopen(req, timeout=15) as r:
            return r.status, r.headers.get("Content-Type")
    except urllib.error.HTTPError as e:
        return e.code, ""
    except Exception as e:
        return None, str(e)

for vid in sys.argv[1:]:
    d = gql('query { video(id: "%s") { id title broadcastType lengthSeconds seekPreviewsURL } }' % vid)
    v = (d.get("data") or {}).get("video")
    print("==", vid, (v or {}).get("title"), "|", (v or {}).get("broadcastType"), (v or {}).get("lengthSeconds"), "s")
    sp = (v or {}).get("seekPreviewsURL")
    base = sp.split("/storyboards")[0] if sp else None
    print("   base:", base)
    for q in ["1080p60", "936p60", "720p60", "480p30", "360p30", "160p30", "audio_only", "chunked"]:
        print("   ", q, head("%s/%s/highlight-%s.m3u8" % (base, q, vid)))
    t = gql('query { videoPlaybackAccessToken(id: "%s", params: {platform: "web", playerBackend: "mediaplayer", playerType: "site"}) { value signature } }' % vid)
    tok = json.loads(t["data"]["videoPlaybackAccessToken"]["value"])
    ch = tok.get("chansub") or {}
    print("   jeton public: restreint=%s qualites=%s" % (bool(ch.get("restricted_bitrates")), len(ch.get("restricted_bitrates") or [])))
    u = "https://usher.ttvnw.net/vod/%s.m3u8?allow_source=true&allow_audio_only=true&player_backend=mediaplayer&nauth=%s&nauthsig=%s" % (
        vid, urllib.parse.quote(tok.get("value", "")), t["data"]["videoPlaybackAccessToken"]["signature"])
    req = urllib.request.Request(u, headers={"User-Agent": "Mozilla/5.0"})
    try:
        with urllib.request.urlopen(req, timeout=15) as r:
            print("   usher:", r.status, len(r.read()), "octets")
    except urllib.error.HTTPError as e:
        print("   usher:", e.code, e.read()[:120])
