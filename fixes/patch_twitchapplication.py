# Ajoute dans TwitchApplication.onCreate (classes7.dex, Twitch 32.5.0)
# un appel a TwouichUpdater.init(Application) : enregistre le controle de mise a jour
# (derniere release GitHub) au demarrage de l'appli.
# Usage : python patch_twitchapplication.py <TwitchApplication.smali, modifie sur place>
import sys

if len(sys.argv) != 2:
    sys.exit('usage: patch_twitchapplication.py <TwitchApplication.smali>')
path = sys.argv[1]
src = open(path, 'r', encoding='utf-8', newline='').read().replace('\r\n', '\n')
if 'TwouichUpdater;->init' in src:
    print('TwitchApplication.onCreate : hook TwouichUpdater.init deja present, rien a faire')
    sys.exit(0)
anchor = '    invoke-static/range {p0 .. p0}, Lio/github/jordanwoodson/extension/shared/twitch/TwitchTheme;->init(Landroid/app/Application;)V\n'
n = src.count(anchor)
if n != 1:
    sys.exit('ancre TwitchTheme.init trouvee %d fois (attendu 1)' % n)
hook = anchor + '    invoke-static/range {p0 .. p0}, Lio/github/jordanwoodson/extension/shared/twitch/TwouichUpdater;->init(Landroid/app/Application;)V\n'
src = src.replace(anchor, hook, 1)
open(path, 'w', encoding='utf-8', newline='\n').write(src)
print('TwitchApplication.onCreate : hook TwouichUpdater.init ajoute')
