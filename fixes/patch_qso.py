# Ajoute dans qso.b (classes2.dex, chargement du manifeste HLS d'un VOD) un appel a
# TwitchVodUnlock.vsoFor : si le VOD est reserve aux abonnes (usher 403 vod_manifest_restricted),
# un manifeste HLS CloudFront est construit et la coroutine reprend avec un vso (comme pso.onLoad),
# sans appeler mediaPlayer.preload. Sinon (VOD public), le code d'origine continue inchange.
# Usage : python patch_qso.py <qso.smali issu de baksmali, modifie sur place>
import sys

if len(sys.argv) != 2:
    sys.exit('usage: patch_qso.py <qso.smali>')
path = sys.argv[1]
src = open(path, 'r', encoding='utf-8', newline='').read().replace('\r\n', '\n')
if 'cond_vodunlock_orig' in src:
    print('qso.b : hook TwitchVodUnlock.vsoFor deja present, rien a faire')
    sys.exit(0)
anchor = '    new-instance p3, Lpso;'
n = src.count(anchor)
if n != 1:
    sys.exit('ancre "new-instance p3, Lpso;" trouvee %d fois (attendu 1)' % n)
hook = (
    '    invoke-virtual {p1}, Landroid/net/Uri;->toString()Ljava/lang/String;\n'
    '    move-result-object p3\n'
    '    invoke-static {p3, p2}, Lio/github/jordanwoodson/extension/shared/twitch/TwitchVodUnlock;->vsoFor(Ljava/lang/String;Ljava/lang/Object;)Ljava/lang/Object;\n'
    '    move-result-object p3\n'
    '    if-eqz p3, :cond_vodunlock_orig\n'
    '    invoke-virtual {v0, p3}, Lwk4;->resumeWith(Ljava/lang/Object;)V\n'
    '    invoke-virtual {v0}, Lwk4;->q()Ljava/lang/Object;\n'
    '    move-result-object p0\n'
    '    return-object p0\n'
    '    :cond_vodunlock_orig\n'
)
src = src.replace(anchor, hook + anchor, 1)
open(path, 'w', encoding='utf-8', newline='\n').write(src)
print('qso.b : hook TwitchVodUnlock.vsoFor ajoute')
