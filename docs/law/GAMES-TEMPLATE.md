# THE GAME TEMPLATE — what a skin is drawn around

  Frozen 2026-12-15, ruled by Barticus in the room: "what we have now 'minus the extras' is the perfect
  template ready to go for any new Skins to be 'px perfect' around what we have now".

## 1. THE POOL: NUMBERS YES, WORDING NO (amended the same day)

  games-landing §3 rung 3 already ruled it: on the machine the band is gone and the topper is the
  SCENE'S OWN ART. The engine was still painting the pool ink there, so on a GHOST pool (no plate) three
  numbers and a stray K floated in black — and a black band that float text sits in is not a template,
  it is a hole a skin has to design around.

  FIRST RULING (retired by his next message): `.none` — no ink at all. He corrected it at once:

  > "we need the jackpot numbers ! just not the text & we will give the text to the Skins for the
  > mini/maxi/mega to be whatever each game wants to call them BUT we controll the numbers"

  RULED: `jp_pack = .numbers` is the default. The three numerals print on the layout's own pill rects —
  those three POSITIONS are the contract a skin is drawn around — with NO label, NO bed, NO plate and
  NO K mark. The house owns the numbers; the skin owns what they are called. `.ghost` adds the old bone
  lettering, `.house` the plates, `.none` nothing at all.

  Not done as screen-space widgets (the "print them where the tokes number is" idea): the pool has three
  DESIGNED positions in the layout table that scale with the machine, and a screen-space print would throw
  those away and re-invent them. The cheap, exact move was to keep the ink and delete its furniture.

  THE K IS DEAD. It was the KCoin mark hung at the GRAND pill's right end; with no plate under it, it
  landed in empty black far from its number and read as a stray glyph. A pool's unit mark belongs to
  whatever widget carries the number, never to a floating letter.

## 2. THE BEZEL IS GONE — AND IT WAS THE ENGINE'S AFTER ALL

  drawGameFrame paints nothing and has not since 2026-12-10, but the gold rule WAS engine ink: the two
  outlines in drawThemeHardware (`theme.window_rim`, `rim_w` 3, `stroke_hi` gold). RULED 2026-12-15:
  "the goldish border around the machine can go too, i dont think we need that any more" — so
  `window_rim` now defaults FALSE and the whole frame is the skin's. A pack that wants a rim sets
  `window_rim: true`; a snug skin paints no border at all and the machine bleeds to the glass edge.

  What is left on the reel window is the 9% white hairline drawn inside draw() — structure, not bezel.

## 2b. ONE GLASS WEIGHT ON THE BAR

  "just the balls ... need a bit of transparency 'same as the Button' ... they are the only full opacity
  thing on the bar" (2026-12-15). The button's bed sits at 0.55; the unfocused beads now multiply by
  `balls.BEAD_GLASS = 0.55`, the same number, with the spin wave still on top of it. Measured on the
  frame: a bead's core went #E0DFDC (224) -> #7E7D7C (126), 56% of its old value, and it still reads as a
  sphere because every stop, rim and specular is untouched — only the weight moved. One glass, two users:
  a third value invented later is how a bar stops looking like one object.

## 3. THE THREE DOORS OUT OF THE MACHINE

  ON THE SPIN SEAT ONLY (the value seats keep their own ^/v):

    UP    -> out of this game, back to the Games Room (the gallery/library). The entry into a game and
             the exit are now a matched pair: infoScreen stretches out for entry, UP on the button for
             exit.
    DOWN  -> the game's own information: a CFC'd pills bar carrying this game's detail, with the legal
             panel as a shared template. Only the per-game facts differ; the legal part is the house's
             and is written once.

## 4. THE WIDGET ORDER

  kwidgets first: the pair and the face in the top 1/3, at the game's own sizing, proven against the
  machine. Then the gamesWidgets, which are not decoration — the player must be able to read how many
  tokes are left in the wallet, and the game's own facts sit on the left. Build the house's pair first
  because the games' panels take their sizing from it.

## 5. THE WALLET IS CHECKED AT THE DOOR

  Entering the Games Room runs the wallet's checks, and therefore entering any Kgame does too: one
  check at the door, per game, not a check per seat or per spin.

## 6. THE ORDER, 1 BY 1

  1. the subtraction ........................ DONE (band ink retired, K dead, bezel confirmed skin's)
  2. kwidgets in the top 1/3 ................ prove the pair + face against the machine
  3. gamesWidgets ........................... the wallet's tokes, the game's facts on the left
  4. ^/v on the SPIN seat ................... out to the Room, down to the game+legal bar
  5. the Games Room wall .................... landscape, 25 tiles, see the amendment below

## 7. THE SHEET IS GREEN, BECAUSE IT IS READ ON BLACK

  RULED 2026-12-16, from Barticus's eyes: "as for the template? all i saw was black — i thought you might
  do a green template so we can see where it hugs over the black background".

  The first sheet was house ink: gold at 1.4px on #0b0b0b, which measures 2.7% lit pixels across the whole
  canvas. On a 2280-wide sheet scaled onto a TV that is an empty black rectangle, and a skin artist cannot
  hug a line they cannot see. So the ink, not the geometry, was the defect:

    HUG (pools, bar) ...... solid green #00ff66 at 2.6px, plus a 15% wash of itself, so the area a skin
                            must cover is a lit region and not a hairline;
    MACHINE / REELS ....... green #22d97e, 3.2px, cell divisions green (#242423 was invisible — no grid
                            at all — and now reads);
    NO CUT (margins) ...... red #ff5a5a, dashed: the one ink that is NOT the skin's;
    SPIN BALL ............. cyan #00e0ff, its own hue, because the box that breaks the bar is its own box;
    type and strokes ...... scaled 1.30x and 1.6x for the same reason.

  `--house` prints the old greys for the law copies. One sheet, one filename: both schemes write
  `docs/skin-template.svg/.png/.md`, so a skin note can never cite a number from a second, drifting copy.


## 8. SQUARE BOUNDS, AND THE CORNER IS THE SKIN'S — LOCKED 2026-12-16

  Barticus: "the machine is square corners -- the template should be the same & if the skin wants to cut
  the corners 'it can' & make them round or chamfered OVER the top of the square corner --> so we can get
  right next to the lines around the machine ... what do you want to have to work with when asked for a
  chamfered sceen???" LOCKED, with GSI.

  THE LAW. Every bound on the sheet is SQUARE, and the machine is square to match:

    - `window_radius` 18 -> 0 (layout.kig). The reel window is the cabinet's own edge and the machine
      never rounds a corner a skin might want square;
    - one sheet serves square, round and chamfered, because square is the MAXIMUM of the three:
      round ⊂ chamfer ⊂ square. Three sheets would be three copies of one layout table — the drift
      §7 already banned;
    - the visible corner is a THEME value, not a second rubric: `theme.shape` (.square/.round/.chamfer)
      + `theme.chamfer`, which the machine already honours for the rim, the bar and the seat pills.
      A "chamfered screen" is `shape = chamfer, chamfer = 24` and the SAME sheet as always;
    - the seat pills follow the bar BY RULE — one decision covers all five. There is therefore no
      pill sheet per corner style, and no mixed square-bar/round-pill screen.

  THE DATUMS. Where a curve must begin, the sheet says so in amber, and the machine prints the number:

    bar ends ....... `cap_datum.bar` = 40 (bar_radius), 40 px in from each end of the 1536x80 square bound
    seat pills ..... `cap_datum.pill` = 35 (the pill's own radius), 35 px in from its own edge

  A skin cuts or chamfers between the datum and the corner, at any size it likes; the sheet never
  enumerates sizes. "We cut the bars off at the start of the curve so it is square & then chamfers can be
  the skin overlapping the corners" — that is the rule, in Barticus's own words.

## 9. THE NUMERAL BOX IS THE LONGEST NUMBER, NOT THE PILL — LOCKED 2026-12-16

  Barticus: "have the max numbers we will ever show & cut it off there & we want the skin to have space at
  the top 'so just the max number height only' & only as long as the longest number we will show for each
  ... mega should be longer than the other 2 who should be identical as they are now".

    pot   ceiling        string       box (canvas px)   air above it
    MEGA  99,999,999    10 chars     299 x 40          14
    MINI     999,999     7 chars     153 x 28          22
    MAXI     999,999     7 chars     153 x 28          22

  - the box is the longest string the pot can EVER show, at the pot's own type (56/40 px, cap 40/28),
    centred on the pill's axis on the machine's own baseline — never the pill's width. The rest of the
    pill, and the air above the box, is the skin's;
  - ONE table feeds the machine, the dump, the sheet and the test: `L.design.jp_max_credits`;
  - the box is MEASURED through cairo (jpBox), so a substitute font can never quietly widen a skin's hole;
  - the climb STOPS at the ceiling (loop.step). A value past it — an import, a forced value — marquees
    inside the box instead of growing into the skin's space: "we can marquee longer amounts than what we
    show if need be" is the graceful path, not the plan.

## 10. THE FAMILY THE GLASS ACTUALLY HAS — LOCKED 2026-12-16

  The pools asked for "Fantasque Sans Mono", upstream's family name. Nothing on either box had it: the
  installed build is the Nerd Font Mono one, so cairo silently substituted and the credits were drawn 17%
  fat (34.0 px per character at 56 px, against the house 29.0). The KSD had neither Fantasque nor DejaVu
  Sans at all — every label on the TV was a fallback too.

    - the code names the family that exists: `mono_family = "FantasqueSansM Nerd Font Mono"` (one constant,
      render.kig and kcontrols.kig), never a literal;
    - the drive carries it: FantasqueSansMNerdFontMono Regular/Bold, DejaVuSans Regular/Bold in
      /usr/share/fonts/TTF, fontconfig cache rebuilt — verified by resolving through the drive's own
      font directories, not the host's;
    - a missing family is a MEASUREMENT failure, not a cosmetic one: the sheet's boxes are cut from the
      resolved font, so the font is now part of the geometry contract.

  Rule for the future: if a family is named in code, it ships on the glass. No hidden system state.

## 4. CHROME ON TOP — A PACK IS A BACKGROUND, NOT A FRAME (RULED 2026-12-16, Barticus)

  > "what we have now 'is the blue print' >>> BUT ... the way we have it now 'I'm not sure we need a
  > template' ... all of this 'the Cards, pills & bottomBar' ALL would look good with a semi
  > transparent back ground -> allowing what ever is behind 'to slightly show through' ... SO the
  > background can be any background & what we have here sits over the top 'me could even have a moving
  > sceen in the background' ... & the 90ish % opacity can have it 'just enough to see what is happening
  > in the background without spoiling the details of the machine & info bars' ... That means we take
  > control of ALL the borders 'not a bad thing' because when they get it wrong it's a nightmare to fix
  > BUT once you nail it 'its just a copy & paste for you' ... & then we have this 'kpokes template' that
  > we stick over the top of any background/sceen we want"

### 4.1 THE STACK, BOTTOM TO TOP

    L0  THE SCREEN'S OWN BACKGROUND. Whatever the compositor puts behind the window — and it MAY MOVE: a
        fishtank with fish crossing and bubbles rising, a jungle with animals and rustling leaves, a still
        plate. Not the engine's, not the pack's, not pinned by any proof in this repo.
    L1  THE MACHINE'S OWN BACKGROUND (optional, per pack). A plate inside the glass, under the chrome, for
        the games that want their own room. His original idea, kept for the packs that need it.
        IMPLEMENTED 2026-12-19: `Theme.scene` + `cairo_image_surface_create_from_png`; see §4.1a.
    L2  THE CHROME. The cards, the three pills, the bottom bar: assembled by Kpokes, positioned by the
        layout table, drawn by the engine, IDENTICAL FOR EVERY PACK. Beds 91% black. Borders one pixel,
        gold 0.85 / 0.80 / 0.62.

### 4.1a THE PLATE, AND WHY IT IS NOT A VEIL (implemented 2026-12-19)

  A pack names its room in its own manifest: `"scene": "room.png"`, resolved against the manifest's
  DIRECTORY (a pack is a directory). `scene_fit` is `cover` (default: fill the canvas, crop the overflow,
  centre it) or `contain` (whole plate, the theme's floor in the bars). `scene_alpha` is the plate's own
  strength and defaults to 1.0.

  FULL STRENGTH IS THE POINT. The plate is painted, not veiled: measured against a known-luma plate at
  canvas size the rendered frame is EXACT — 117.0 in, 117.00 out; 25.0 in, 25.00 out. The chrome above it
  still reads at 91% and the lights still cross it, which is why a measurement must be taken where nothing
  paints over the plate. On the cave skin's side strip the whole frame measures 9.2 luma off its source
  plate (rail light), and pixel-exact in the band no rail crosses.

  THE GRADIENT ROOM IS THE FALLBACK, NEVER A LAYER. A scene and the §4b gradient are alternatives: a
  plate under a wash is the 76% veil wearing a different hat. A scene that will not open is REFUSED LOUDLY
  — the path is named on stdout, cairo's refusal on stderr, and the theme's own room stands. A pack that
  asks for a room and silently gets a gradient is the failure this door exists to catch.

  Proof and numbers: `work/W8-app/docs/SCENE-L1-PROOF.md`. The ART-TIER GATE (8-10 below) is unchanged: a
  scene that ships carries its provenance, its licence and its 8-year-old verdict, and the manifest that
  grants the path is what the gate vets.

### 4.1b THE TINT IS THE CARDS', THE SCENE IS FREE (RULED 2026-12-19, Barticus — corrected the same evening)

  *"the machines background is good for actual card games BUT for the pokies have it quite dark &
  transparent ... transparent green that it is now & a semi transparent Black over the top >>> then a full
  jungle feature on left side & where ever else we can add a feature on the background in the gaps we have
  left"* — and then the correction, which is the part that is law:

  > *"i think you missed the memo >>> the tint is for the machines background NOT the scene >>> there can be
  > darker coloring selections behind the items BUT the scene can be anything & i was wanting a black/green
  > tint behind the cards showing through >>> & no tint around the scene — we have enough tinting on the
  > usersWalls & the very top & now behind the cards >>> the rest is open slather for any type of colors &
  > designs. In saying all that, darkgreen is the color of the deep jungle so a darker pallet is ok too !!!"*

  THE FIRST PASS GOT THE LAYER WRONG. It laid one black wash over the WHOLE canvas, which is a tint on the
  world: it dimmed the scenery along with everything else and left the jungle unable to be "anything". That
  is the mistake this ruling exists to prevent — a tint is a property of a PLATE (a window you look through),
  never of the scene behind it.

  WHERE TINT LIVES, AND NOWHERE ELSE. Three places, all already painted, all one density
  (`layout.glass_tint`):

      the usersWalls (BET / MY TOKES)   black
      the very top (pot band)           black
      the reel bed, BEHIND THE CARDS    BLACK/GREEN — `Theme.bed`, deep jungle green at the cabinet density

  THE BED'S COLOUR IS THE THEME'S; ITS DENSITY IS THE CABINET'S. Black at 62% was a tinted window onto a
  green room; deep jungle green at the same 62% is the same window looking into the jungle, so the storage
  reads through the cards in the jungle's own colour. Lift `glass_tint` and the bed, the walls and the band
  lift together — the one-number rule survives.

  THE SCENE GETS NO TINT AT ALL. Flanks, undergrowth, whatever world a skin paints: full strength, its own
  colours, its own light. Darker COLOURS are welcome (deep jungle is dark green) — darker by way of the
  palette, never by way of a translucent sheet over the art.

  MANIFEST KEYS: `"bed_r"`, `"bed_g"`, `"bed_b"` (defaults `0.000 / 0.058 / 0.030`), `"scenery": true|false`.
  A card-game pack sets the bed to black (`0,0,0`) and gets the old glass exactly; `scenery: false` gives it
  the machine's room alone.

### 4.2 WHAT THIS SETTLES

  THE ENGINE OWNS EVERY BORDER. A pack can no longer draw one, and no longer has to. Today's failure — a
  border 15 px out in the art, two authors and a leftover rim at window-2 — becomes impossible rather than
  forbidden. A skin is judged on its BACKGROUND, which is what a skin actually is.

  THE 76% VEIL IS DEAD. It was 2026-12-10's answer to "no black & green bordered background", and at 24%
  show-through a painted room arrived on the TV as a black frame with a machine in it. Around the chrome
  the window is now CLEAR — alpha 0 — so L0 reads at full strength; under the chrome it reads at 9%.

  THE WINDOW IS ARGB. SHM ARGB8888, premultiplied: the same bytes as cairo's ARGB32. An opaque window
  cannot show a moving screen behind it, so the buffer format is part of the ruling, not an implementation
  detail.

  "THE TEMPLATE" NOW MEANS THE LAYOUT TABLE AND THE CHROME — three pills, the cards, the bar, their
  positions and their beds. Nothing a skin supplies is a template any more.

### 4.3 THE PROOF A CHANGE LIKE THIS NEEDS

  The chrome must land on the SAME PIXELS over any background: the machine's rule at 370/1549 across and
  200/895 down, the pills' first and last ink on the same columns, luma 178-202, one pixel. Run it over a
  still plate, over a second still plate, and over a MOVING background with the window over it — if the
  borders move with the background, the background is drawing them and the law is not implemented.

### 4b. The button owns the line it breaks (2026-12-16)

Barticus: "put a border 'around the Button' maybe 4px away from the Button but in the same color as the
pills'Bar'Border BUT we need to cut it off 'both the pillsBarBorder that now goes straight through the
Button' so it stops & starts where it touches the Button's border & the same for the actual button border
in the same color so it looks like it is 1 border BUT it is actually 2 borders that touch each other ...
the straight line of the Bars border should go transparent for the length of the button where it touches
the button & then the Buttons border goes transparent on the inside of the Bar for the full height of the
bar -> SO all i will see is the BarsBorder as an arch over the button."

TWO BORDERS, ONE LINE. BOB'S BALL wears a gold ring four pixels out from its own edge (+0.5 for the
stroke's pixel). The bar's outline is clipped out of that ring's disc; the ring is clipped to the space
outside the bar's outline (above its top line, below its bottom line). Each border is transparent exactly
where the other is, so the eye reads one stroke: straight, arch, straight — over the button and under it.

RULES THAT FALL OUT:
  * the ring is the button's ONLY border — the ball drops its own dark rim, or the gap shows two contours
  * the ball is SOLID (the focused pill stays glass at 0.55): at 55% the bar's bed edge ghosted a straight
    9% step across the green face, and a seam through a button reads as a line crossing it
  * the ball's radius reserves seven pixels at the glass, not two — the ring's four plus its stroke plus
    the foot it needs to close the arch
  * the ring is drawn LAST, after the slivers and the pills, so nothing paints over the junction

### 4c. One path, or the join is a lie — and the button is an object (2026-12-16, second pass)

Barticus, looking at the first cut: "the straight line needs to be cut where it meets the button's border
... it needs to be px perfect because any gap or overlap 'even it the colors' will be seen, so the cut of
the line needs to be 'as perfect as possible' on all 4 points where the 2 borders meet".

THE FIRST CUT COULD NOT BE PIXEL-EXACT, AND IT WASN'T. Clipping one stroke out of another is compositing:
cairo antialiases a clip, so the shared pixel is painted twice at partial coverage and the join reads as a
light seam. Two borders that MEET can never be exact. So they stop being two. The bar's outline is traced
ONCE — along the top edge, off at the ring's centreline, over the button, back onto the line at the same
number on the far side, down the corner, along the bottom edge, and the same detour underneath — and
stroked once with a ROUND join, which fills each junction's exterior corner with the cap disc the strokes
already carry. Every junction is a vertex of one path, so the join is arithmetic. The chord is solved
(sqrt of r squared minus the offset squared) from the SAME ring the ball wears, so the two cannot disagree.

Measured at 8x on the glass, all four points: the line touches the curve with no gap and no smear, and the
weight is identical on both sides. 196/197 arithmetic tests, two of them new and about this join alone.

AND THE BUTTON IS AN OBJECT, NOT A FOCUS FLAG. Barticus: "it's the 'odd one out' when moved from ... it
needs to stay there BUT it turns the unfocused text color like the other balls & when it comes into focus it
turns green, 'keep the text on there at all times' BUT it will need to stay in the focused text color
because the ball will now be unfocused text color". Four rules:
  * THE BALL STAYS whether the focus is on it or not — it is drawn from the button's existence, not from
    the focus, so walking the chrome leaves BOB'S BALL and its arch exactly where they are
  * THE BALL ITSELF TURNS UNFOCUSED INK, AND ONLY FOCUS MAKES IT GREEN (Barticus, seeing the first cut:
    "the button itself needs to turn 'unfocused text color' & ONLY green when in focus"). One sphere, one
    set of stops: the body takes `base` = the bar's unfocused type ink at rest and house emerald in focus,
    and the light core and the sunken foot are the same arithmetic on that base. The lit ball is therefore
    byte-for-byte the 2026-12-15 ball; the resting ball is that shading re-skinned, never a second object
  * THE WORD STAYS THROUGH THE WHOLE SPIN — the `.spin` branch no longer blanks the middle seat's label.
    It rides the ball's own breath while the reels turn (that is the 2026-12-15 fade, unchanged)
  * THE WORD KEEPS THE FOCUSED INK AT ALL TIMES — the ball under it is the unfocused shading, and a grey
    word on a grey ball reads as a dead button. The bar's one live object does not grey out
  * WHAT FOCUS ADDS IS THE GREEN — paintPhrase's emerald mid-border is the focused flag, so the word
    "turns green" when the walk arrives, exactly as he asked, without ever losing its brightness
  * THREE PLATES, ALWAYS ON (Barticus, 2026-12-16, second ruling of the day: "we should have the Lines &
    Times pills don the same way 'unfocused bobs ball colors' when NOT in focus -> SO all 3 pills remain
    visable all the time BUT when in focus they turn green"). Times, SPIN and Lines are one object at three
    focus weights: the plate is the ball's own shading re-skinned to the bar's unfocused type ink, and only
    focus turns it emerald. The word keeps the FOCUSED ink in all three, always — sand text on a sand plate
    is a dead pill, and the bar's three objects must never read as dead.
  * THE WALK IS ALL LIGHTS ON (Barticus, 2026-12-16: "before we were turning the light off for the walk ->
    NOW we turn all to 'lights on' 1 by 1 all the way to the ends ... for the 'lights to come back to the
    Button' so when it gets to the far ends of the logos on either side 'it lights back up the opposite way
    back to the Button right on the timing of reel3 landing', so stationary for the last card to drop").
    One tide, thirteen ranks a side (the lead bead = 0, the row 1..7, the bay's marks 8..12): outward every
    ball it passes stays LIT, the ends hold, then the tide drains from the ends inward and rank 0 finishes
    fading exactly on the third reel's landing. Nothing toggles — 150 ms fades, glass to full and back — and
    from 2 700 ms the bar sits at rest at rest while cards four and five land.
  * THE BUTTON IS PRESSED, NOT DIMMED (Barticus, 2026-12-16: "make it look like a button being pressed &
    lights up 'so full opacity when 'in Spin' & moves like it has been pressed' ... comes straight back up &
    stay bright for the entire spin cycle ... like a light coming through the real machines plastic"). A
    press is MOTION: the ball and its word drop 4.5 px on the hit and spring back (one damped gesture, 260
    ms, a hair of up-travel), then nothing moves. Alpha is 1.0 for the whole spin — the button is the tide's
    origin and its terminus, and the only thing still lit when the bar has gone home.
  * THE LEAD BEAD LEAVES THE ROW'S OWN GAP (Barticus, 2026-12-16: "the balls on the bottom bar 'the newest
    slightly bigger balls' dont have the same gap as the rest of the balls, the gap should be the same").
    Gap is a property of the ROW (pitch − 2r), not of a bead: the bigger lead bead's centre sits at
    (r + gap + lead_r)/pitch pitches, so its edge leaves exactly the gap its neighbours leave. Measured on
    the old build it left 4 px where the row leaves 11; it now leaves the row's own gap and the eye reads
    it as the same string.

## 4b. THE ROOM BEHIND THE MACHINE (Barticus, 2026-12-17)

  "lets put a background behind it". The screen sits clear around the chrome (§4), so there is now
  something to be clear ABOUT: `render.drawBackground` paints a full-canvas room under everything — three
  stops down the canvas (ceiling, mid, floor), one radial LAMP centred behind the reels, and a vignette
  that takes the corners back. It is drawn at alpha 1, before the frame, so the chrome is unchanged and
  the glass still reads at 9%.

  PLACEHOLDER, BY DESIGN: the stops are theme fields (`bg_on`, `bg_top`, `bg_mid`, `bg_bot`, `bg_lamp`),
  so the day the art lands a pack overrides five numbers and the machine needs no code change. A skin
  with its own painted room sets `bg_on = false` and paints its own; nothing else moves.

  It touches no maths, no layout and no glass — a background cannot change a number.
