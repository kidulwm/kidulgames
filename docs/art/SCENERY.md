# SCENERY — the jungle around the machine

Ruled 2026-12-19 by Barticus, and corrected by him the same evening. The correction is the law:

> *"the tint is for the machines background NOT the scene >>> there can be darker coloring selections behind
> the items BUT the scene can be anything & i was wanting a black/green tint behind the cards showing through
> >>> & no tint around the scene — we have enough tinting on the usersWalls & the very top & now behind the
> cards >>> the rest is open slather for any type of colors & designs. In saying all that, darkgreen is the
> color of the deep jungle so a darker pallet is ok too !!!"*

Law: `docs/law/GAMES-TEMPLATE.md` §4.1b. Code: `work/W8-app/src/scenery.kig`, wired in
`render.kig:drawBackground`; the bed tint is `Theme.bed`, used by the reel-bed fill in the HUD.

## 0. THE ONE THING TO GET RIGHT

**A TINT IS A PROPERTY OF A PLATE. IT IS NEVER A SHEET OVER THE ART.**

The first pass laid one black wash over the whole canvas. That is a tint on the WORLD: it dims the scenery and
forbids the scene from being "anything". The tint the machine wants lives one layer in, on the reel bed, where
the cards are — a dark green window you look through. Everything outside it is full strength.

    the usersWalls (BET / MY TOKES)   black, glass_tint
    the very top (pot band)           black, glass_tint
    the reel bed, BEHIND THE CARDS    BLACK/GREEN (Theme.bed), glass_tint
    the scene (flanks, floor, world)  NO TINT AT ALL

## 1. WHERE SCENERY MAY GO — THE GAPS, MEASURED

There is no free space on this screen that you can find by looking. Every gap is a consequence of the layout
table, and the table is the only source:

    left flank      x  0 .. l.grid.x                        y header-bottom .. grid-bottom
    right flank     x  l.grid.x+l.grid.w .. l.width          y header-bottom .. grid-bottom
    undergrowth     x  0 .. l.width                         y grid-bottom .. l.height

At 1x that is 287 px on the left, 288 on the right (the right rail's BET / MY TOKES plates live there), and a
193 px band under the machine's foot where only the bar is read.

**THE MACHINE OWNS THE MIDDLE.** Nothing crosses `l.grid`, and nothing crosses the bar. A leaf under a number
is a bug you cannot see in code and cannot miss in pixels — so every band is `cairo_clip`ped to its rect.

**A CLIP EDGE IS ONLY LEGAL WHERE CHROME HIDES IT.** The first pass clipped both flanks from header to the
canvas bottom, and the 12 px between the frame's foot and the bar showed the clip as a hard vertical seam
beside the bar's left pill. The fix is not a softer mask, it is a BAND: the flanks stop at `grid.y + grid.h`,
and the undergrowth band runs the full width from there down. Geometry, not transparency, is how you hide a
cut.

## 2. THE ORDER

    field (room or pack plate)  ->  SCENERY, UNTINTED  ->  chrome  ->  the bed's green tint on the cards

Scenery goes straight onto the field at full strength. The dark green tint the player sees behind the reels is
painted later, on the bed, by the HUD — one fill, `Theme.bed` at `layout.glass_tint`. Never touch the scene to
make the cards read; darken the bed instead, and give the scene the contrast it needs to be worth looking at.

## 3. PALETTE — ONE JUNGLE, ONE ALIEN COLOUR, THREE VALUES

The scenery is the same emerald family the stones came out of, three stops down:

    DEEP  #071B10   BACK  #0B2616   MID  #123C22   NEAR  #1A5430   LIT  #5CB866

and exactly one colour from outside the family — treasure gold (`#FAC742` / `#FFF0A8`) — used small: coin
bodies, coin rims, two glints, the lamp. A jungle lit only in green is wallpaper; a jungle with gold in it is
a place with something in it.

DARK IS THE PALETTE'S JOB, NOT A WASH'S. "darkgreen is the color of the deep jungle, so a darker palette is ok
too" — so the leaves are painted dark, at full strength, with their own values. A dark GREEN leaf and a black
wash over a green leaf are not the same thing, and only one of them is art.

## 4. CONSTRUCTION — FIVE PARTS, PLUS THE HAZE

    0 haze      a soft teal radial behind every leaf      -> the tonal range that makes silhouettes exist
    1 canopy    a near-black mass hanging in from the top -> the flank has a sky it does not show
    2 trunk     one silhouette at the OUTER edge          + one lit edge line = a cylinder, not a shape
    3 fronds    leaf fans, three depths                   -> the mid ground
    4 vines     a hanging curve + leaves on alternate sides -> the vertical, so the flank is not a shelf
    5 treasure  a mound, coins, two glints, a lamp, fireflies -> the front plane and the subject

- **THE HAZE IS NOT OPTIONAL.** Without it the first untinted pass read "flat black void": a dark palette with
  no tonal range is not a dark jungle, it is a hole. One radial at `0.26,0.58,0.48 @ 0.16` behind the leaves
  and the front plane's silhouettes appear.
- **LIFT THE BACK PLANE.** Two big leaves in `MID`/`NEAR` at 0.60 and 0.34 give the middle value the eye reads
  as depth before it reads shape. Without them, canopy and mid ground are the same near-black.
- A LEAF NEEDS A LIT MIDRIB (26% at this darkness, not 16%). At 96 px a dark leaf is a blob; the one line is
  what makes the eye resolve "leaf".
- A COIN IS AN ELLIPSE WITH A LIT RIM, never a circle. `scale(1, 0.42)`, `arc`, then a bright arc on the sun
  side. Plain ovals were called "flat orange dots pasted over the grass" in review; one hairline fixed it.
- FIREFLIES ARE THE CHEAPEST LIFE THERE IS. Seven points on the left, three on the right: soft radial, hard
  core, 0.85 alpha.
- USE A STABLE HASH, NEVER AN RNG. `frac(i)` is a fixed mixer seeded by the index. A painter runs every frame,
  and a real RNG makes the jungle twitch between draws.

## 5. GOTCHAS THAT EACH COST A PASS

1. **A pattern filled into a SUB-RECT shows the rect's edges.** The treasure lamp filled `y0+0.55h .. bottom`
   with a radial; the falloff was fine but the rect's top edge cut it dead — a straight horizontal seam
   across the flank, read as an unfinished art tile. Fill the WHOLE band with the pattern; let the radial's
   own zero do the fade.
2. **A STRAIGHT-EDGED CANOPY READS AS UNMERGED GEOMETRY.** A polygon behind the BET plate drew "faint
   geometric triangles ... unmerged vector geometry". A mass is only foliage if its silhouette is made of the
   same leaf the rest of the flank is made of.
3. **A FLAT FOOT ON A MOUND READS AS A CROPPED BOX.** The hoard's straight bottom showed above the bar's left
   pill. Run the mound off the canvas; never let a shape end in a line the chrome is not hiding.
4. **THE RIGHT FLANK MUST NOT CROWD ITS PLATES.** The first fronds sat against the BET plate's beaded frame
   and the plate stopped being the cleanest thing on its side. Push foliage OUT (bases at ~1.0 w) and drop it
   to ~0.75 alpha.
5. **THE ONE THAT COST A WHOLE BUILD: A TINT OVER THE SCENE IS NOT A DARKER PALETTE.** v1 washed the entire
   canvas black at 42%, which dimmed the world and broke the brief in one stroke. The tint belongs on the reel
   bed. When the field needs to be darker, paint it darker — never lay a sheet on it.

## 6. READING A LAMP: AMBER WITH A GREEN SHOULDER

Pure gold over a green field mixes to olive-brown, and the middle of the flank read "muddy". The lamp is amber
at the core with a green shoulder on the falloff (`0.92,0.74,0.30` -> `0.34,0.62,0.30`) at ~0.20 alpha.
Treasure stays warm, the jungle stays rich — and with the wash gone this lamp is the only warm light on the
field, so it does the work of a light source rather than of a tint.

## 7. PROOF

`work/W8-app/sheet/frame-jungle.png` is the frame to judge; the bench harness is

    printf 'wait 900\nshot /tmp/f.png\nquit\n' | ./kig-out/bin/kpoke --deck=jungle

and the crops that caught every fault above were 1:1: `(0,120)-(290,1000)` for the left flank,
`(1600,100)-(1920,900)` for the right. A whole-frame view at 1440 px hides a clip edge; a 1:1 crop does not.

Pixel check that the LAYER is right (no tint on the scene, green on the bed):

    bed gap between columns   15, 31, 24     <- black/green at glass_tint, over the room
    left flank                29, 46, 25     <- the jungle's own colour, untouched
