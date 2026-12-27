import json, urllib.request, urllib.parse, sys
CID="kimne78kx3ncx6brgo4mv6wki5h1ko"
def gql(q):
    req=urllib.request.Request("https://gql.twitch.tv/gql", data=json.dumps({"query":q}).encode(),
        headers={"Client-ID":CID,"Content-Type":"application/json","User-Agent":"Mozilla/5.0"})
    with urllib.request.urlopen(req, timeout=20) as r: return json.loads(r.read().decode())
def http(url, method="HEAD"):
    req=urllib.request.Request(url, method=method, headers={"User-Agent":"Mozilla/5.0"})
    try:
        with urllib.request.urlopen(req, timeout=15) as r:
            b=r.read(200) if method=="GET" else b""
            return r.status, r.geturl(), b
    except urllib.error.HTTPError as e:
        return e.code, url, b""
    except Exception as e:
        return None, url, str(e).encode()
for vid in sys.argv[1:]:
    d=gql('query { video(id: "%s") { id title broadcastType lengthSeconds seekPreviewsURL } }' % vid)
    v=(d.get("data") or {}).get("video")
    print("==", vid, (v or {}).get("title","")[:40], (v or {}).get("broadcastType"))
    sp=(v or {}).get("seekPreviewsURL")
    print("   seekPreviewsURL:", sp)
    if not sp: 
        print("   raw:", str(d)[:200]); continue
    p=urllib.parse.urlparse(sp); parts=p.path.split('/')
    i=[k for k,x in enumerate(parts) if x.startswith('storyboards')]
    key=parts[i[0]-1] if i and i[0]>=2 else None
    base=sp.split('/storyboards')[0]
    print("   key:", key, "| base:", base)
    for q in ["chunked","720p60","1080p60","480p30","360p30"]:
        u=f"{base}/{q}/index-dvr.m3u8"
        st,fu,b=http(u)
        print("   ", q, "->", st, (b[:60] if st==200 and q=='chunked' else ""))
