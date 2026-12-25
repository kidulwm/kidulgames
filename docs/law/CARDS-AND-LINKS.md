# CARDS AND LINKS — the 15-card grid, the overlay, and what "precise" has to mean

  LOCKED 2026-12-09 by Barticus. Source: BLACK EGYPT (iStock, BabySofja), measured at the
  pixel from his laptop screen, second reference. Cited by W15.

## 0. HIS BRIEF, VERBATIM

  "analyse both of them down to the px & the borders & internal borders & lighting up the
  links between the 15 cards when the extra Kcoins have been placed for the next bet must
  be precise, as the user will expect anything that is on those lines to payout if on them
  & the same type of card & over whatever threshold is set for that item pays out on those
  lines >>> must be correct EVERY TIME without fail"

  And the shape of it: "3 rows of 5 columns that we do in the media player since day dot,
  just with different backgrounds & cards that are mostly icons", a control bar "we already
  have", a banner, the "same again" rule, and peeks that "advertise whatever they need to".

## 1. WHAT THE REFERENCE ACTUALLY IS, IN PIXELS

  Measured off the artwork, not remembered. UI box 2462 x 1647 (3:2).

    outer frame       22 px   (0.89% of width → 17 px at 1920)
    side pillars      overlap the outer columns; they sit ON the grid, not beside it
    columns           5, equal pitch 457 = 452 cell + 5 divider
    dividers          4-6 px  (0.20% of width → 3.9 px at 1920)
    row rules         ZERO. there is not one horizontal line in the grid.
    row pitch         338 px; glyph ink 220-236 px; the air between rows 145 px = 43%
    glyph fill        ~75% of cell width, ~2/3 of cell height
    glyph coverage    1.4% .. 45% of cell area, median ~17%
    bed               #282524 top, #2D2B2C middle, #232121 bottom — a 4% vignette, not a gradient
    banner            116 px tall (4.7% of height), winged crest, sits over the grid
    controls          107 px tall (6.5% of height) in the reference — ours rides a bar instead
    palette           TWO RAMPS ONLY. iron #4E4E4C .. #DAD6B2 and gold #563515 .. #F2D525.
                      No blue. No second hue anywhere in the artwork.

  Three facts carry the whole design, and they are not opinions:

    1. THE CARDS ARE TRANSPARENT. There is no card chrome at all — no border, no fill, no
       shadow per cell. A glyph floats on one shared bed. The "tiles" he named are windows.
    2. THE GRID IS AN OVERLAY. The dividers, the frame and the pillars are drawn ON TOP of
       the fifteen cards, as one object, after them. The grid is not built out of the cards.
    3. ROWS ARE HELD APART BY AIR, NOT BY RULES. 145 px of nothing does the work a line
       would do, and it reads cleaner because a line would cut the bed into fifteen boxes.

  The reference's own column widths are unequal — 337 / 452 / 452 / 452 / 338, which is
  exactly five equal 452 columns with the pillars eating ~115 px off each end. It is a
  mockup artifact. WE REFUSE IT: five equal columns, always. A grid with unequal cells is a
  grid that will one day be read as a different game.

## 2. THE PRIMITIVE — everything the machine is, in four words

    CARD      {glyph, kind, tier}. Mostly icons. A court card is a card like any other; a
              jackpot card is a card whose tier is the top one. No special machinery.
    GRID      5 columns x 3 rows = 15. Fixed. Identical cells. This is the media player's
              grid with the posters swapped for glyphs — same object, different pack.
    LINK      an ordered run across adjacent columns, one card per column. A rung's line
              set decides which links exist this spin.
    THRESHOLD the count of same-kind cards on that link that starts paying, per kind, per
              paytable. "Over whatever threshold is set for that item."

  A payout is therefore: the same kind of card, on a link, at or over that kind's threshold.
  One sentence, and every rule below is that sentence made unforgeable.

## 3. THE PRECISION LAW — the part that must be right every time, without fail

  R1  LIT MEANS PAID, AND NOTHING ELSE IS LIT.
      A link is lit if and only if it pays this spin. The verdict is settled when the reels
      stop, in the evaluator, BEFORE the first pixel of light. The light renders a fact; it
      never previews one, never animates ahead of the verdict, never lingers after it.

  R2  ONE TABLE, TWO READERS.
      The overlay draws links from the SAME line-set table the evaluator pays from. Not a
      copy, not a mirror, one table. If a line can be drawn it can be paid; if it can be
      paid it can be drawn. Any disagreement between glass and money is a bug in the table,
      never in the renderer, and the table is the thing that gets fixed.

  R3  WHOLE CELLS ONLY.
      A link runs through CELL CENTRES. Art may overflow its cell; the link never enters a
      cell diagonally, never touches a corner, never clips a glyph. Centre to centre.

  R4  SAME KIND, COUNTED, THRESHOLDED.
      Pays on runs of one kind, at or above that kind's threshold, on the selected links of
      the current rung. Wilds substitute only where the paytable says so. Scatter pays on
      count anywhere, on no link — and therefore a scatter NEVER LIGHTS A LINK.

  R5  THE ANCHOR IS NOT OURS TO CHOOSE.
      Left-to-right anchoring, overlap resolution and the ways multiplier are locked in
      MATHS.md and TURNS.md. This law cites them and invents nothing.

  R6  THE DARK GRID IS A REFUSAL.
      Every cell not on a paying link draws unlit at one flat alpha. There is no near-miss
      glow, no "almost" shimmer, no teaser light. A glow that almost means money is a lie
      about a money fact, and this is the one place where a pretty lie costs trust.

  R7  THE LINK IS A HAIRLINE.
      1 px at 1x, 2 px at 2x, coloured by KIND and never by amount — so a player reads what
      matched, not how much. Maximum six links lit at once; past six the light is noise and
      the player learns nothing.

  R8  THE GUARD COUNTS BOTH SIDES.
      The evaluator reports the paid-link count. The overlay reports the lit-link count.
      The proof fails if they differ, for every enumerated slip, on every rung. A claim of
      precision that is not counted every spin is a claim about the last spin.

## 4. THE OVERLAY — borders, internal borders, gaps, measured into house numbers

    FRAME      16 px (house gap number, the chamfer still cuts the corners). The reference's
               17 px at 1920 agrees to within a pixel, so no argument is needed.
    DIVIDERS   4 px hairline, 0.21% of grid width. NOT 16. A divider is a ruling, not a gap.
               This is a deliberate divergence from our media grid and the reason is simple:
               a photo card has an edge, so it needs air between neighbours; a transparent
               glyph has no edge, so a gap would only reveal more bed and the rule alone is
               what tells the eye where a column is.
    ROWS       no rules. 43% of the row pitch is air. The row is implied, never drawn.
    HUE        two ramps. bed and ink. A pack that wants a third hue has to argue with him.

## 5. THEME = THE PACK, AND WHAT A SUCCESSFUL MACHINE LOOKS LIKE PER STYLE

  The grid does not change. The pack changes: bed ramp, ink ramp, glyph set, banner, jingle.
  So "a Kidul theme" is a pack, not a machine, and every style is judged by the same five
  tests — this is what "successful" means for any of them:

    1. READABLE AT TWO METRES. Every kind is distinguishable by SILHOUETTE alone, with the
       colour ignored. Nine kinds that differ only by hue are nine kinds a colour-blind
       player cannot play, and one of them is the jackpot.
    2. THE BED NEVER COMPETES. The bed's brightest point stays under the ink's darkest
       highlight. The reference holds #2D2B2C against #F2D525 — a 5:1 luma gap. Hold 5:1.
    3. ONE GLANCE ANSWERS THE SPIN. Which links lit, which kind, did it pay. If the eye has
       to search, the machine failed at eight-year-old standard (EIGHT-YEAR-OLD.md).
    4. THE TOP PRIZE IS A CARD YOU CAN RECOGNISE. The jackpot card is the most distinct
       silhouette on the glass — not the prettiest, the most distinct.
    5. NOTHING MOVES THAT CANNOT BE STOPPED. No idle animation on the bed, no drift on the
       glyphs, no loops. When the machine is waiting it is still, and the still frame is
       the one the player can read.

## 6. PEEKS, THE BANNER, AND WHAT ADVERTISES WHAT

  Info and controls are PEEKS, all CFC'd, and they fade in only when needed and out again.
  Monotone ramp, 220 ms in / 400 ms out, nothing painted at alpha 0 — KGCONTROLS.md §4.

    CONTROLS (KGCONTROLS bar)   arrives on entry, lands focused on SPIN.
                                A FRESH SPIN REMOVES IT — the spin is the answer, and a bar
                                over the reels during a spin is clutter on a moving target.
    INFO PEEK                   may stay. It advertises: the rung and its cost, the top
                                prize attainable this rung, the RTP, one tap to the help
                                (GAMING-RULES-AU.md 8). It never covers a lit link.
    BANNER                      advertises the WIN. A win drains the reels' colour up into
                                the banner while the coins run: gold coin or confetti, the
                                amount counting up, then the jingle.
    PEEKS OVERLAP NOTHING        if a peek would cover a lit link, the peek waits.
                                Money beats information, every time.

  THE JINGLE: ksound is the only loudness governor (OWNERSHIP LAW), so the game sends an
  event and never a level. One jingle per win, <= 900 ms, never loops, never during a spin,
  ducked under the bar's own click. A jackpot jingle is a different event, not a louder one.

## 7. WHAT WE REFUSE FROM THE REFERENCE

    AUTO SPIN           banned by CONTROLS.md — an unattended machine spending money.
    GAMBLE              banned by CONTROLS.md — double-or-nothing is a harm pattern.
    UNEQUAL COLUMNS     a mockup artifact; five equal columns, always.
    GOLD-ONLY HUE       the pack chooses its ramp; the HOUSE pack may be gold, but a machine
                        that only knows gold is one machine, not a platform.
    THE WATERMARK       obviously, but worth writing down: nothing in the artwork ships.

## 8. THE FIRST TEST OF THIS LAW

  Enumerate a slip. Settle it. Light the links. Count them on both sides. If the count
  differs by one, this law is not implemented, however good the glass looks.

## AMENDMENT — 2026-12-14 (the line table is PUBLISHED, and the links have their two inks)

  LOCKED by Barticus, in the room: "lets get the lines working 1-15 actually lighting up the exact
  lines that will be payout if Granny bet with that many lines ... this needs to be surgical, as we
  have the exact card dimentions & the lines need to be correct to the exact lines/cards that will
  payout ... & as 15 lines will fill up the screen, they should be whispy lines on the tinted
  background BUT all 15 must be exact ... & I cant stress enough that the lines must be 'gambling
  assoc' correct lines."

### 1. THE TABLE — fifteen links, published

  `work/W8-app/src/paylines.kig` is the game's own line table, in the industry's reading: one row per
  reel, reel 1 first, counted from the TOP (1 top, 2 middle, 3 bottom).

    1  2-2-2-2-2  middle        6  1-1-2-1-1  shallow dip     11  3-2-2-2-3  bottom shoulders
    2  1-1-1-1-1  top           7  3-3-2-3-3  shallow rise    12  2-1-3-1-2  top/bottom switch
    3  3-3-3-3-3  bottom        8  2-3-3-3-2  low bowl        13  2-3-1-3-2  bottom/top switch
    4  1-2-3-2-1  the V         9  2-1-1-1-2  high arch       14  1-3-1-3-1  top/bottom zigzag
    5  3-2-1-2-3  inverted V   10  1-2-2-2-1  top shoulders   15  3-1-3-1-3  bottom/top zigzag

  LINES 1-5 ARE NOT OURS TO CHOOSE. Every 5x3 line set published agrees on the first five — middle,
  top, bottom, V, inverted V — and there is no industry standard past line 5; a maker publishes its
  own. This is ours, and it is published in code and on the info surface.

### 2. ONE TABLE, TWO READERS — now enforced, not promised

  R2 above used to be an intention. It is now a check that can fail: `tools/lines-crosscheck.py`
  reads the probe's `LINES` (the table the RTP was derived from) and this table, and run.sh refuses
  the build if they differ by a single card. A verified lines-crosscheck line is printed every run.

### 3. ONLY THE PLAYING LINKS ARE DRAWN, THICK AND NUMBERED

  FIRST RULING (superseded, kept for the record): all fifteen drawn, unplayed in whispy gold.
  Barticus, 2026-12-14: "its too whispy for Grannys eyes >>> SO i think the non-playing lines should
  be empty & the now-playing line get made thicker ... stay with the green & make it a little thicker
  maybe 3-4px & leave the NON played ones empty until they become 'NOW PLAYING'".

    NOT IN PLAY   NOTHING IS DRAWN. The glass is empty of that line, as an unlit bulb.
    IN PLAY       house emerald #008850, 3.4 px, alpha 0.42, round caps, round joins.
    IN A SPIN     the links are gone entirely: zero tint, zero text, the reels own the glass.

  Each playing line carries ITS OWN NUMBER, 1..15, drawn in THE PACK'S FOCUSED TYPE INK — the same
  colour as the word inside the focused pill, so a number and the pill that summoned it are one
  object — with a dark halo, on the card where the line begins ("the number of the line '1-15' on the correct line that that line number
  starts"). The numbers stack in that card's inner-left margin, one per line starting there, in line
  order top to bottom. Five lines share each of the three start cards at fifteen, so the column is
  ADAPTIVE — it is centred on the card and its pitch shrinks until the whole stack fits the card's
  inner 66%. That is why a second column (numbers on the right) is never needed: a label column that
  never exceeds five entries in a 236 px card cannot crowd, and `labelSeat` is a pure function so a
  test proves it for every count from 1 to 15. Up = a line arrives with its number; down = it leaves
  with its number; nothing lingers.

  AND THE NUMBERS ARE THE LINES PILL'S OWN (Barticus, 2026-12-14: "they shouldnt show when on the
  SPIN button & waiting for a press >>> only when the lines pill is focused ... not for every press,
  only when on the lines pill should they show"). The LINKS stand whenever a bet is on the glass; the
  NUMBERS exist only while the CFC's control is LINES. `render.numbersShown(seat)` is the one place
  that rule lives, and a test walks every seat: numbers on `controlOf(seat) == .lines`, nowhere else.
  A spin locks the seat to SPIN, so no number survives a press of the button.

### 4. WHAT IS STILL OPEN — the maths side, and it is named here so it cannot be quietly ignored

  THE REEF's evaluator is 243-WAYS (`src/w7/evaluator.kig`): every combination pays, which is "all
  243 lines at once". A 1-15 LINE game pays only the selected links at a per-line stake, and that is
  a DIFFERENT PAYTABLE — the same credits read per line instead of per way, with the stake split
  across the lines played. The overlay is honest either way (on a ways machine, all fifteen links
  pay), but a LINES pill that moves the number while the maths pays every way would be the glass
  lying about the bet. The switch is a maths change with a new RTP proof and its own certificate;
  `tools/slot_maths.py` is the probe that derives the band. Until that ruling, the LINES pill is
  wired, drawn and locked across a spin — and this paragraph is the reason it is not yet money.

## AMENDMENT 2 — 2026-12-14 (the per-line ledger exists, and it is deliberately empty)

  Barticus: "keep those stats too >>> as we may show 'how much each line payed out for Granny' in
  the cerimony & we can match the line with the winnings ... fancy but doable".

  So `loop.View` carries `line_wins: [15]u64` and, beside it, the flag that makes it honest,
  `line_maths: bool`. While the engine pays 243 WAYS there is no decomposition to show: a ways win is
  pay x ways over ALL paths, and not one of those paths is one of our fifteen published lines.
  Printing "line 7 paid 40" beside such a win would be inventing an attribution. Therefore:

    line_maths == false   line_wins is ALL ZEROS and no surface may print it (today)
    line_maths == true    line_wins[i] is line i+1's credits and their sum MUST equal the win

  A test spins forty times at a fixed seed and, on every paying spin, asserts the flag is down and
  the vector is zero — so a renderer written today prints zeros, never a fabricated split. Flipping
  the flag is the same open switch as §4: paytable, RTP proof, certificate. When it flips, the
  ceremony can walk the numbers it already draws (1..15, one per link) and print each line's money
  under its own number — the number on the glass and the number in the wallet, the same table.
