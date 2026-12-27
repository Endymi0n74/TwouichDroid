import json, urllib.request, sys
CID = "kimne78kx3ncx6brgo4mv6wki5h1ko"

def gql(q):
    req = urllib.request.Request("https://gql.twitch.tv/gql", data=json.dumps({"query": q}).encode(),
        headers={"Client-ID": CID, "Content-Type": "application/json", "User-Agent": "Mozilla/5.0"})
    try:
        with urllib.request.urlopen(req, timeout=20) as r:
            return json.loads(r.read().decode())
    except Exception as e:
        return {"_http_error": str(e)}

def token(vid):
    d = gql('query { videoPlaybackAccessToken(id: "%s", params: {platform: "web", playerBackend: "mediaplayer", playerType: "site"}) { value signature } }' % vid)
    t = (d.get("data") or {}).get("videoPlaybackAccessToken")
    if not t:
        return None, d
    try:
        return json.loads(t["value"]), d
    except Exception:
        return None, d

for login in sys.argv[1:]:
    d = gql('query { user(login: "%s") { displayName videos(first: 15, type: ARCHIVE) { edges { node { id title lengthSeconds broadcastType createdAt } } } } }' % login)
    u = (d.get("data") or {}).get("user")
    if not u:
        print("==", login, "-> pas d'utilisateur ou erreur:", str(d)[:150])
        continue
    print("==", login, "(" + str(u.get("displayName")) + ") :", len(u["videos"]["edges"]), "archives")
    for e in u["videos"]["edges"]:
        n = e["node"]
        val, raw = token(n["id"])
        if val is None:
            print("  ", n["id"], n["broadcastType"], n["lengthSeconds"], "| pas de jeton:", str(raw)[:120])
            continue
        ch = val.get("chansub") or {}
        auth = val.get("authorization") or {}
        rb = ch.get("restricted_bitrates") or []
        print("  ", n["id"], n["broadcastType"], str(n["lengthSeconds"]) + "s", "| restreint=%s (%d qualites)" % (bool(rb), len(rb)), "| forbidden=%s" % auth.get("forbidden"), "|", (n.get("createdAt") or "")[:10], "|", (n.get("title") or "")[:50])
