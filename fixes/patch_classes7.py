# Corrige l'offset du if-eqz injecté par le patch Lurk "Chat overlay" (1.15.0) dans Lqv70;->emit
# (classes7.dex) : cible -340 (0xFEAC, invalide -> VerifyError) remplacée par +6
# (cible = invoke-static ... TwitchChatOverlay->channel). Recalcule SHA-1 + Adler32 de l'en-tête dex.
# Usage : python patch_classes7.py <classes7.dex entree> <classes7.dex sortie>
import sys, struct, hashlib, zlib

if len(sys.argv) != 3:
    sys.exit('usage: patch_classes7.py <classes7.dex in> <classes7.dex out>')
src, dst = sys.argv[1], sys.argv[2]
raw = bytearray(open(src, 'rb').read())
if raw[:8] != b'dex\n038\x00':
    sys.exit('en-tete dex inattendu : %r' % bytes(raw[:8]))
pat = bytes.fromhex('3803acfe')          # if-eqz v3, -340
n = raw.count(pat)
if n != 1:
    sys.exit('motif if-eqz -340 trouve %d fois (attendu 1)' % n)
i = raw.index(pat)
if raw[i + 4] != 0x6e:                    # doit etre suivi d'un invoke-virtual
    sys.exit('instruction suivante inattendue : %02x' % raw[i + 4])
raw[i + 2:i + 4] = struct.pack('<h', 6)   # if-eqz v3, +6
raw[12:32] = hashlib.sha1(bytes(raw[32:])).digest()
struct.pack_into('<I', raw, 8, zlib.adler32(bytes(raw[12:])) & 0xffffffff)
open(dst, 'wb').write(raw)
print('classes7.dex : if-eqz corrige (offset fichier 0x%x)' % i)
