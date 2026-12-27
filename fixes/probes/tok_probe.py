import json, urllib.request, urllib.parse, sys
CID="kimne78kx3ncx6brgo4mv6wki5h1ko"
def gql(q):
    req=urllib.request.Request("https://gql.twitch.tv/gql", data=json.dumps({"query":q}).encode(),
        headers={"Client-ID":CID,"Content-Type":"application/json","User-Agent":"Mozilla/5.0"})
    with urllib.request.urlopen(req, timeout=20) as r: return json.loads(r.read().decode())
def http(url):
    req=urllib.request.Request(url, headers={"User-Agent":"Mozilla/5.0"})
    try:
        with urllib.request.urlopen(req, timeout=15) as r: return r.status, r.read(300)
    except urllib.error.HTTPError as e: return e.code, e.read(300)
    except Exception as e: return None, str(e).encode()
for vid in sys.argv[1:]:
    d=gql('query { videoPlaybackAccessToken(id: "%s", params: {platform: "web", playerBackend: "mediaplayer", playerType: "site"}) { value signature } }' % vid)
    tok=(d.get("data") or {}).get("videoPlaybackAccessToken") or {}
    val=json.loads(tok.get("value","{}"))
    print("==", vid, "chansub:", val.get("chansub"), "forbidden:", val.get("authorization"))
    u="https://usher.ttvnw.net/vod/%s.m3u8?allow_source=true&allow_audio_only=true&player_backend=mediaplayer&nauth=%s&nauthsig=%s" % (vid, urllib.parse.quote(tok.get("value","")), tok.get("signature",""))
    st, body = http(u)
    print("   usher ->", st, body[:200])
