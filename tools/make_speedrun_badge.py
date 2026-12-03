"""The Speedrunner badge (Weekly Speedrun Challenge, 3 Dec): a stopwatch with
a lightning bolt across its face, on a deep purple night with speed streaks,
in a yellow ring with a dark outline, like the other badges.

    python tools/make_speedrun_badge.py art/roblox-store/badges/badge-speedrun.png
"""
import math
import random
import sys
from PIL import Image, ImageDraw, ImageFilter

S, N = 4, 512
W = N * S


def disc(r):
    m = Image.new("L", (W, W), 0)
    c = W / 2
    ImageDraw.Draw(m).ellipse((c - r * S, c - r * S, c + r * S, c + r * S), fill=255)
    return m


pic = Image.new("RGB", (W, W), (34, 20, 62))
d = ImageDraw.Draw(pic)
rnd = random.Random(11)
# speed streaks behind it, slanting left
for _ in range(26):
    y = rnd.randrange(int(W * 0.12), int(W * 0.9))
    x = rnd.randrange(0, int(W * 0.5))
    ln = rnd.randrange(60, 170) * S
    col = rnd.choice(((120, 90, 190), (150, 110, 220), (255, 210, 63)))
    d.line((x, y, x + ln, y - ln * 0.12), fill=col, width=rnd.choice((3, 4, 6)) * S)
# a soft glow behind the watch
glow = Image.new("L", (W, W), 0)
ImageDraw.Draw(glow).ellipse((W * 0.18, W * 0.2, W * 0.82, W * 0.86), fill=150)
glow = glow.filter(ImageFilter.GaussianBlur(70 * S // 4))
pic.paste((255, 190, 80), mask=glow)

d = ImageDraw.Draw(pic)
cx, cy, R = W * 0.5, W * 0.56, W * 0.27
gold, dark = (255, 196, 40), (40, 24, 30)
# the crown (the button on top) and the two side buttons
d.rounded_rectangle((cx - 26 * S, cy - R - 58 * S, cx + 26 * S, cy - R - 24 * S), 8 * S, fill=gold, outline=dark, width=5 * S)
d.rectangle((cx - 12 * S, cy - R - 28 * S, cx + 12 * S, cy - R + 6 * S), fill=gold, outline=dark, width=5 * S)
for side in (-1, 1):
    a = math.radians(-90 + side * 45)
    bx, by = cx + (R + 14 * S) * math.cos(a), cy + (R + 14 * S) * math.sin(a)
    d.ellipse((bx - 16 * S, by - 16 * S, bx + 16 * S, by + 16 * S), fill=gold, outline=dark, width=5 * S)
# the case and the face
d.ellipse((cx - R, cy - R, cx + R, cy + R), fill=gold, outline=dark, width=7 * S)
r2 = R * 0.82
d.ellipse((cx - r2, cy - r2, cx + r2, cy + r2), fill=(250, 246, 235), outline=dark, width=5 * S)
# the ticks
for k in range(12):
    a = math.radians(k * 30)
    o, i = r2 * 0.92, r2 * (0.78 if k % 3 == 0 else 0.85)
    d.line((cx + o * math.sin(a), cy - o * math.cos(a), cx + i * math.sin(a), cy - i * math.cos(a)), fill=dark, width=(6 if k % 3 == 0 else 3) * S)
# the lightning bolt across the face
bolt = [(0.10, -0.95), (-0.42, 0.08), (-0.04, 0.08), (-0.18, 0.95), (0.44, -0.18), (0.04, -0.18), (0.22, -0.95)]
pts = [(cx + x * r2 * 0.82, cy + y * r2 * 0.82) for x, y in bolt]
d.polygon(pts, fill=(255, 220, 40), outline=dark)
d.line(pts + [pts[0]], fill=dark, width=6 * S, joint="curve")

badge = Image.new("RGBA", (W, W), (0, 0, 0, 0))
badge.paste((30, 20, 40, 255), mask=disc(254))  # dark outline
badge.paste((255, 210, 63, 255), mask=disc(246))  # yellow ring
badge.paste(pic, mask=disc(222))
badge.resize((N, N), Image.LANCZOS).save(sys.argv[1] if len(sys.argv) > 1 else "badge-speedrun.png")
print("ok")
