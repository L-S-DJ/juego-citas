"""Quita el fondo verde de los personajes, ajusta tamaños y copia a game/assets.
Lo anterior se mueve a arte-anterior/ (no se borra). Uso: python instalar.py"""
import shutil, sys
from pathlib import Path
from PIL import Image, ImageFilter
AQUI = Path(__file__).parent; RAIZ = AQUI.parent.parent
SAL = AQUI / "salida"; GAME = RAIZ / "game" / "assets"; ANT = RAIZ / "arte-anterior"

def archivar(destino: Path, patron: str):
    for f in destino.parent.glob(patron):
        d = ANT / destino.parent.name / f.name
        d.parent.mkdir(parents=True, exist_ok=True)
        if not d.exists(): shutil.move(str(f), d)
        else: f.unlink()

def quitar_verde(im: Image.Image) -> Image.Image:
    im = im.convert("RGBA"); px = im.load(); w, h = im.size
    for y in range(h):
        for x in range(w):
            r, g, b, a = px[x, y]
            dom = g - max(r, b)
            if g > 90 and dom > 60:            # verde puro: transparente
                px[x, y] = (r, g, b, 0)
            elif g > 80 and dom > 20:           # borde: semitransparente y sin tinte verde
                alfa = int(255 * (1 - (dom - 20) / 40))
                px[x, y] = (r, max(r, b), b, max(0, min(255, alfa)))
    bbox = im.getchannel("A").point(lambda v: 255 if v > 10 else 0).getbbox()
    if bbox: im = im.crop(bbox)
    im.thumbnail((900, 1000), Image.LANCZOS)
    return im

hechos = []
for f in sorted(SAL.glob("ch_*_neutral.png")):
    pid = f.stem.split("_")[1]
    dest = GAME / "personajes" / f.name
    archivar(dest, f"ch_{pid}_*")            # todas las expresiones viejas de ese personaje
    quitar_verde(Image.open(f)).save(dest); hechos.append(dest.name)
for f in sorted(SAL.glob("bg_*.png")):
    dest = GAME / "fondos" / f.name
    archivar(dest, f.name + "*")
    im = Image.open(f).convert("RGB"); w, h = im.size
    nh = int(w * 9 / 16)
    if nh <= h: im = im.crop((0, (h - nh) // 2, w, (h - nh) // 2 + nh))
    im.resize((1280, 720), Image.LANCZOS).save(dest); hechos.append(dest.name)
print("instalados:", ", ".join(hechos) or "ninguno")
