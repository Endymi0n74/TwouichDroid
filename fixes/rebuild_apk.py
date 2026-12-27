# Reconstruit l'APK (produit par Morphe) en remplacant des entrees dex (classes2/classes5/classes7.dex) ;
# memes entrees, meme ordre, memes dates/compression/attributs que l'APK d'entree.
# Usage : python rebuild_apk.py <apk entree> <apk sortie> <nom>=<fichier.dex> [<nom>=<fichier.dex> ...]
#   ex. : rebuild_apk.py in.apk out.apk classes2.dex=fix/classes2_new.dex classes5.dex=fix/classes5_new.dex classes7.dex=fix/classes7_patched.dex
import sys, os, zipfile

if len(sys.argv) < 5:
    sys.exit('usage: rebuild_apk.py <apk in> <apk out> <nom>=<fichier.dex> [...]')
src, dst = sys.argv[1:3]
rep = {}
for arg in sys.argv[3:]:
    if '=' not in arg:
        sys.exit('argument attendu <nom>=<fichier.dex> : %r' % arg)
    name, path = arg.split('=', 1)
    rep[name] = open(path, 'rb').read()
zin = zipfile.ZipFile(src, 'r')
names = set(zin.namelist())
for name in rep:
    if name not in names:
        sys.exit('entree absente de l\'APK : %s' % name)
with zipfile.ZipFile(dst, 'w') as zout:
    for info in zin.infolist():
        data = rep[info.filename] if info.filename in rep else zin.read(info.filename)
        zi = zipfile.ZipInfo(info.filename, date_time=info.date_time)
        zi.compress_type = info.compress_type
        zi.external_attr = info.external_attr
        zi.internal_attr = info.internal_attr
        zi.create_system = info.create_system
        zout.writestr(zi, data)
zin.close()
print('ecrit', dst, os.path.getsize(dst))
