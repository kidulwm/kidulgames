# RAILS — the two margins beside the game's screen (Barticus, 2026-12-17)

The game's screen (the beaded cabinet) sits in the middle of the glass. The margins either side of it
are the RAILS. They belong to the cabinet, not to the compositor: the kwidget pair owns the TOP of
both margins (the clock's three-line date reaches ~280 px at 1x on the right, the weather column's
moon the top-left), and the rails begin under it and stop above the machine's own bottom bar (its
end pills reach y ~950 at 1x, and they run WIDER than the frame — the bar is 1536 wide, the frame is
~1190). Every number in `src/rails.kig` is at 1x times the layout scale, so the rails are the same
size in the cabinet and on the 4K TV.

## THE RAILS — LOCKED AS DRAWN (third pass)

**THIRD PASS (same day).** His verdict on the second is the spec: "the titles on both sides should be
CFC'd 'the center of screen' ... so titles dead center -> & the info below ... the sizing of the info
on the right is 'spot on!', just needs to come down under the 'to be' CFC'd titles ... the userInfo on
the right is 'perfectly aligned with the Kwidget above' BUT the gameInfo on the left is not aligned, so
whatever you did under the Time Kwidget to the usersInfo, do the same to the gamesInfo on the left
under the weather Kwidget to keep them straight underneath each other ... the 2 bottom things on
either side — the 'game info' & 'lowest bet price' — can actually go [beside the bar] but even a little
lower, on a glass button each ... down in the bottom corners on their own alignment together."

ONE GRID, BOTH SIDES. Each side is a single column, the SAME width, carrying a CFC'd title on the
SCREEN'S CENTRE LINE with its information underneath. The width is arithmetic: the pair's two columns
do not sit in the middle of their margins (the clock's axis is ~100 px from the screen's edge, the
weather's ~220 from the frame's), so the tightest of those distances sets the width for BOTH sides —
which is what makes them read as "straight underneath each other". The seat itself is ASKED of the
compositor's module (`kwidgets.seat`, built on `paintPair`'s metrics and `place`), never re-derived.
No pair, no rails.

A TITLE IS A MARK, NOT A SENTENCE. CFC'd — tracked capitals in the sandy gold with one hairline rule
under the block. No plate, no border, no background. Left and right titles sit on the same line.

THE LEFT IS THE GAME, and the game's own information, so it changes with the cabinet's software:
- the game's name, CFC'd, one name per game — `KIDUL'S CAVE` on the underwater screen, `JUNGLE
  TREASURE` on the jungle screens. Two short lines, because one line of tracked capitals will not fit
  a column sized to the pair;
- MAX PAYOUTS — a title under the title, in his words — and under it TWO numbers, not three ("we need
  to loose one of the highest pay outs & just have the 2 ... we drop the 24hr payouts").
- ETERNAL and LUNAR. Not "overall" and "this moon": these are not important numbers, they are HISTORY,
  so they are named like history. The moon was about to be dropped and was instead doubled down on —
  a cabinet whose best moves with the moon is a cabinet inside the Kidul's world. (The 24-hour window
  is still tracked in `scores.kig`; it is simply not on the glass.)
- in the bottom-LEFT corner, a SMALL EMERALD GLASS DISC (a quarter of the first size) with a downward
  chevron. It BREATHES — its glow swells and settles on a 4.4 s cycle. The words are GONE (his ruling:
  "the 'games info' title that flashes with the green button needs to go"): a caption pulsing beside a
  pulsing ring was two things saying one thing, and a chevron on a glass disc in the corner of a
  machine does not need naming twice.

THE RIGHT IS THE USER AND THE PRICE, and it is the same on every machine whatever the game:
- the brand, `KTOKES`, CFC'd;
- the tokens in hand, the biggest number the column will hold;
- the DAILY LIMIT as a label over its value, `UNLIMITED` until a limit is set — a word, never a blank;
- in the bottom-RIGHT corner, a BLACK GLASS DISC carrying the LOWEST BET PRICE: what one spin costs at
  one line and one times. IT DOES NOT BREATHE. It is the rock-solid price that never moves.

THE LBP IS THE MACHINE'S PRICE. His correction killed the 24,000 pill: "the Ktokes per machine is what
is to be on the button ... it will only be probably max 1-50 tokes per '1 line x Times 1'". One to ten
today, fifty one day for whales, never more than TWO DIGITS — which is exactly why the price lives in a
disc and always in the same place on every cabinet in the room. `price_per_spin_ktokes` is one
constant and it is a PLACEHOLDER.

THE DISCS ARE SMALL (his sizing: "MUCH smaller maybe 1/4 of what they are now" — area a quarter, so the
radius halves to 31 at 1x). Furniture, not information: the corner is a hint, not a readout.

THE GLASS IS NOW A HOUSE MATERIAL — "the glass look is one of your best ... we will need a whole pill
pack of this glass look". The rails' disc is built once (`rails.glassDisc`) and the bottom bar's pills
and the main button wear the same light as a pass laid OVER their own beds (`kcontrols.glassOver`): a
sheen pooled under the top rim and fading before the waist, an inner shadow along the under-side, and
one rim-light stroke just inside the edge. The fills, the focused/unfocused inks and the focus rule are
untouched — he asked for "the glass look in the focused & unfocused colors they use now", so the glass
is added, never substituted.

THE DISC IS THE DOME PILL'S SKILL, CUT ROUND. He called the glass "one of your best" and asked for it
to convert to the round button, so `glassDisc` is built once and both corners wear it: a vertical
gradient from lit steel through ink to near-black, a rim, and a sheen band clipped inside the top rim.
The emerald one adds an emerald wash whose alpha breathes; the black one is a fixed ink wash and a
paper rim. Both are the same radius, on the same line, with the same gap from the bottom and side
edges — "an even gap on bottom & edges of screen for both & button", furniture rather than
information, so they take the corner and not the column's axis.

MONOTONIC, NOT WALL. The breath is read from `clock_gettime(CLOCK_MONOTONIC)`; the wall clock only has
seconds in this std, and a 4.4-second breath stepped four times a cycle — a stutter, not a breath. The
conductor's weather module reads its clock the same way.

## THE SCORES' TWO WINDOWS (`src/scores.kig`)

- THE MOON CYCLE is the pair's own moon: a lunation index off the 2000-01-06 18:14 UTC reference and
  the 29.53058867-day synodic month (KidulWM `util/moon.kig`). The constant is COPIED with its
  citation, never imported — the vendored moon lives in the kwidgets module and these scores are the
  cabinet's. A cycle ends at the next new moon, so "this moon's best" rolls over by itself.
- THE 24 HOURS IS A ROLLING WINDOW with a timestamp, not a calendar day: a calendar day would keep
  yesterday evening's record on the glass all the next morning. It expires 86,400 s after the win
  that set it, and an expired record shows a dash until the next win.
- A SCORE IS A SINGLE PAID SPIN'S WIN IN KTOKES, never a balance: every cabinet is seeded at the
  allowance, so a balance high score would read "144,000" for ever and mean nothing. A blank record is
  a DASH, never a zero.
- THE FILE is `$XDG_STATE_HOME/kidulgames/scores.txt` (else `~/.local/state/...`), three lines,
  rewritten only when a record falls. A missing or torn file loses only what it lacks. The boot prints
  the path and the three values, because "the scores are dashes" should cost one line to answer.

## PROOF

`KP_SHOT_SCALE=2` writes 3840x2160, so a rail can be looked at at the TV's own scale. Both sides read
clean at 1x and at 4K: nothing clipped at either edge, both titles and both rules on one line at the
screen's centre, the information under each, and the two discs level in the corners with an even gap.
The breath is verified by sampling the halo across shots a second apart — the halo and the emerald
wash both move. `src/scores.kig` carries four proofs (214 tests).

## OPEN

The LBP is a placeholder (1). The daily limit has no setter yet — it is a constant, and a `limit` verb
is the next thing this rail will want. The game's name is game-dependent and lives in one constant.

## The corner buttons sit in the middle of their gaps (2026-12-17)

Ruling: "lets center them between the end of the bottom pill & the edge of screen ... just measure the
gap from the end of the pills either side & whatever the center of that gap is move the small button
across to be centered ... BUT keep them that little bit under the pillsBar".

So the disc's x is the midpoint of the bar's own track against the screen edge — `bar.track.x / 2` on
the left, `(bar.track.right + width) / 2` on the right — and its y does not move. The padding either
side of a disc is therefore equal by construction, not by eye, and it stays equal when the bar's
width changes.

## THE ONE BORDER (2026-12-17)

Ruling: "they all need to have the same green border 'not breathing' like the small green button ...
lets make it house emerald green border ... the black button gets lost without a border on the black
background & it'll tie everything in with the same hint of house color" — and the question that came
with it: purple borders on a purple house, "the colors can change & it can still have the same glass
look on the pills & buttons yes?"

Yes, by construction. The body is a GEOMETRY and the rim is a COLOUR:

- `kcontrols.border_ink` = #008850 (house emerald); `border_alpha` = 0.92; `border_w` = 1.6 device px.
- One weight for every object and every state. Nothing may multiply the rim by a breath or a focus
  ramp: a border is a material, not a pulse.
- `kcontrols.borderFor(paint, lit)` returns the theme's focused ink when the object holds the CFC and
  `paint.border_idle` when it does not (falling back to the focused ink when a theme names only one).
- A pack re-inks it in theme.json: `"border"` and `"border_idle"`. Granny's purple turns the same plates
  purple with not one stop of the shading moving — `kig build shelfshot` writes /tmp/shelf-purple.png
  beside the green pair every run as the standing proof.
- Every glass object: the bar's pills and SPIN ball (paintFocusBed), the corner discs (rails.glassDisc),
  the jackpot pills (glassOver), the info plate, the shelf's pills and the focused tile (glassSheen).

CAIRO TRAP, recorded because it shipped a borderless pack: `cairo_save`/`cairo_restore` does not save
the current path and `cairo_clip` consumes it, so a rim stroked after the band's clip/restore strokes an
empty path. The rim is stroked with `stroke_preserve` BEFORE the band, and the path is used twice.


## THE BANNER LAW (Barticus, 2026-12-17, second pass)

The pots and the game's name are BANNERS, not labels: "we want to have 'a full movie title' type
banners for the 'pots & the names of the games'". The plate is the room the art takes later; the word
in it today is a placeholder.

- THE NUMBER IS THE CONSTANT. Every total on the cabinet — MEGA, MAXI, MINI, ETERNAL, LUNAR, MY TOKES
  — is drawn at ONE type size: 40 px, cap 28, on the 1080 canvas. It was MEGA's 56 for a day, and 56 is
  too big for a 216 pill: 10,000 alone came out wider than the glass. 40 holds EIGHT characters, so an
  everyday total sits still and only the far future walks. `paintJackpotInk` takes the
  size from `jpBox(..., 0, ...)` for all six; `pot` still colours the glass and the border, never the
  ink. The rank rides on the banner above it.
- THE BANNER IS THE RANK. MEGA 112 tall, MAXI 72, MINI 72; the game's title card 112, the PAYOUTS
  marker 72. `paintPotBanner`/`paintTitleCard` fit their type to the plate's height, so a grander
  banner IS a bigger word — no second size table to keep in sync.
- A BORDER MEANS "A BANNER GOES HERE". PAYOUTS keeps its plate as the marker for the paytable's
  banner; the game's title keeps its card for the same reason. ETERNAL, LUNAR and MY TOKES wear NO
  plate — their names are bare ink above their pills, "as they will be house font eventually".
- THE MARQUEE'S CEILING IS THE PILL, not the pot's cap box — and the WALK is measured against the pill
  too. It was not, for one day, and MY TOKES strobed live: the cap box (302) against the pill (200) made
  `over` negative, the shift flipped sign, and 10,000 left the glass for most of every cycle (measured:
  129 lit pixels on one frame, 7,651 on the next). A number that should stand still must never enter the
  path. render's "everyday totals sit still" test pins it: 10,000 / 87,612 / 999,999 inside the pill,
  1,234,567 outside.
- THE WALK HOLDS BOTH ENDS: the travel runs left end -> right end with a hold at each, so a long total
  reads like a scrolling sign. It never blinks.
- Placement: MEGA's banner top 215 (16 under the half-kwidgets' floor), row tops 215 / 460 / 665,
  MAXI's BLOCK (banner+gap+pill) centred on 540 — the true CFC. Right rail: title card 215, PAYOUTS
  367, toke pills 487 / 611 / 735, DAILY LIMIT lifted clear of the bar (baselines 870 / 906).
