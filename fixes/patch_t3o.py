# Ajoute dans t3o.b (classes2.dex, chargement du manifeste HLS d'un VOD, Twitch 32.5.0)
# un appel a TwitchVodUnlock.vsoFor : si le VOD est reserve aux abonnes (usher 403
# vod_manifest_restricted), un manifeste HLS CloudFront est construit et la coroutine m94
# reprend avec un y3o (comme s3o.onLoad), sans appeler q7a.m. Sinon (VOD public), le code
# d'origine continue inchange.
# Equivalent 31.7.0 : qso.b + Lpso/Lwk4 (voir fixes/patch_qso.py dans l'historique).
# Usage : python patch_t3o.py <t3o.smali issu de baksmali, modifie sur place>
import sys

if len(sys.argv) != 2:
    sys.exit('usage: patch_t3o.py <t3o.smali>')
path = sys.argv[1]
src = open(path, 'r', encoding='utf-8', newline='').read().replace('\r\n', '\n')
if 'cond_vodunlock_orig' in src:
    print('t3o.b : hook TwitchVodUnlock.vsoFor deja present, rien a faire')
    sys.exit(0)
anchor = '    new-instance p3, Ls3o;'
n = src.count(anchor)
if n != 1:
    sys.exit('ancre "new-instance p3, Ls3o;" trouvee %d fois (attendu 1)' % n)
hook = (
    '    invoke-virtual {p1}, Landroid/net/Uri;->toString()Ljava/lang/String;\n'
    '    move-result-object p3\n'
    '    invoke-static {p3, p2}, Lio/github/jordanwoodson/extension/shared/twitch/TwitchVodUnlock;->vsoFor(Ljava/lang/String;Ljava/lang/Object;)Ljava/lang/Object;\n'
    '    move-result-object p3\n'
    '    if-eqz p3, :cond_vodunlock_orig\n'
    '    invoke-virtual {v0, p3}, Lm94;->resumeWith(Ljava/lang/Object;)V\n'
    '    invoke-virtual {v0}, Lm94;->j()Ljava/lang/Object;\n'
    '    move-result-object p0\n'
    '    return-object p0\n'
    '    :cond_vodunlock_orig\n'
)
src = src.replace(anchor, hook + anchor, 1)
open(path, 'w', encoding='utf-8', newline='\n').write(src)
print('t3o.b : hook TwitchVodUnlock.vsoFor ajoute')
