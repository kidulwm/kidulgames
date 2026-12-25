# CHROME-R3 — the rail gets quiet, the bar comes in, the logos go

Barticus, 2026-12-17, after living with the built thing: "all is working ok > BUT i added too much !!!".
This is the revision of the chrome he ruled earlier the same day. **His words are the spec**; the code
follows. Where a line is met, it says MET and names the seam. Where it is not, it says OPEN — and OPEN is a
job, not a wish.

## 1. THE RIGHT RAIL IS TWO PILLS

  "the eternal & lunar 'can go on an info page below' BUT what we want on the right side is 'Bet price
  CFC'd, & the 'Tokes' below' SO only 2 pills & they dont move unless a a bet is placed"

- **BET** on top, wearing the CFC'd metal (gold, the MEGA's own), value = the bet price of the machine.
- **MY TOKES** below, value = the wallet.
- **ETERNAL and LUNAR are OFF the rail** and live in the INFO page under "THE CABINET'S MEMORY", one line
  each: the name on the left, the number on its own baseline to the right. They are read while paused, not
  watched while playing — that was the "too much": a lifetime total climbing on the same rail as the money
  the player is actually spending.
- **THEY DO NOT MOVE** for a spin. The right rail holds still; only ink changes.

MET — `render.draw`, the `rail` array (two entries), `drawInfo` memory block, and `layout.info_title_h`
grown to 224 because the plate under it is gone.

## 2. THE PAYOUTS TITLE IS GONE

  "the 'Payouts title' removed 'good for more room for game title art & just nice text above the pills'"

The plate is not drawn at all. The game's title art now runs from the clock down to the old plate's floor
(design y 215 -> 439): `info_title_h = 224`. `l.info_plate` stays in the layout so nothing else has to
know; nothing paints it.

MET.

## 3. THE BET PRICE SHOWS ONCE, ON LANDING

  "the bet price ONLY needs to be 'info bannered' when landing after a spin & then disappear, as it will be
  on the right permanently & that will stop the CFC'd card frow always being hiden"

The permanent BET pill is the record. The banner is the ANNOUNCEMENT: it appears as the reels land, says
what this spin cost, and leaves. Two reasons this matters, in his order: (a) the CFC'd card on the bar is no
longer permanently covered by a bet-price read, and (b) a player who never looks right still gets told what
they paid.

OPEN — the banner itself. The landing moment is `v.segment == .ceremony` with `v.t` from the landing (the
same clock the gap marks' swish used), the fade must be shorter than a loss's 950 ms ceremony so it never
outlives the win read, and the words are `BET 20` at the bar's own measure. Do not draw it over the reels'
centre: the reels are the game.

## 4. THE TILL DROPS AT THE PRESS AND WALKS UP ON A WIN

  "should change ASAP after sping started to show the drop in tokes for the bet & then if a win -> then the
  numbers walk up 'to add drama' & super speed to instant when the cancel is pressed"

- the stake leaves the till on the PRESS, not at the landing (`loop.pressSpinAt` debits before the spin);
- a win's walk is `paintJackpotInk`'s own walk, which is what the drama already is;
- **the cancel is the fast-forward**: a press during a spin lands the reels and settles now, so the walk has
  nothing left to walk — the number must arrive INSTANT, not walk to it. This is already the loop's rule
  ("fast-forward to the result" in the script path); the OPEN part is proving the till's ink arrives with
  the settle on that path rather than finishing its walk afterwards.

MET on the debit and the walk; OPEN on the cancel-instant proof (a test, not a paint).

## 5. THE BAR IS THE MACHINE'S WIDTH

  "we bring the pillsBar in to the same width as the machine ... & the end buttons moved in to line up with
  the sides of the machine"

`design.bar_w` 1536 -> `window_w` (1370): the bar now spans the reel frame's own edges, the Times pill sits
under the frame's left edge and Lines under its right. The SPIN disc is the bar's centre, so it is still the
machine's centre — the button does not move, the ends come in to it.

MET, THEN SUPERSEDED BY §10 — one constant, `layout.bar_w`, and its layout test. The machine's width was
the first answer; the three-pill bar is the one that stood on the glass.

## 6. THE GAP MARKS AND THE LOGOS ARE OFF

  "the logos look silly !!! ... SO the logos we spent so much time on need to go ... 'all good on the logos'
  as we will use what you have elsewhere, just not in here for now BUT keep the one on the Button, the cut
  out of one 'keep that'"

- The five marks a side, their brush stroke and their swish are OFF by one switch: `render.gap_marks = false`.
  The code is intact — `balls.kig` still solves marks, ranks, sizes and the brush — because the work is
  good and wanted somewhere else ("we will use what you have elsewhere").
- The **cut-out logo on the Button stays**. It is the one piece of the logo work that belongs to this
  machine.
- What the gaps are now: empty. Nothing replaced the marks; the bar is Times, the disc, Lines.

MET for the switch. **OPEN — what replaces the marks, if anything.** He has an idea and says it needs eyes:
"the small balls at the bottom can come up & sit inline with the beacon & moons vertically & inline with the
pillsBar". The reading taken from the render: two small round end buttons (a down chevron far left, a "1"
far right) still sit OUTSIDE the machine's edges — those are the first candidates for that move. Decide on
the glass, with him, not in a document.

## 7. ORDER OF WORK (his ruling: "up to you which way ... have it as the next top priority afters the
## prized cards")

1. **THE PRIZED CARDS** (CARDS-AND-LINKS.md §the prized card) — the machine's reason to exist. Unchanged.
2. **CHROME-R3 residue**: §3 the landing banner, §4 the cancel-instant proof, §6 the end balls inline.
3. **MACHINES.md variants** once the card is a symbol.

Nothing in this document touches the money. The rail is a read, the banner is a read, the bar is a read.
The ledger, the floor and the certificate are where they were.

## 8. WHAT THIS COST THE DESIGN, HONESTLY

Three reads on a rail invited a player to watch three numbers move while playing. Two reads with one of
them held still (BET) leaves exactly one number alive: MY TOKES. That is the machine's whole right side —
what this spin costs, and what is left. It is less, and it is more readable, which is the trade he made
when he said "i added too much".

## 9. THE BED IS GONE, THE EMBLEM IS GLASS, THE DISCS RIDE THE AXES (later the same day)

  "we need to loose the black background on the bottom bar & the side pills can come in even more ... the
  logo cut out will need a black glass look logo put in the space 'if the button relys on the bars
  background?' ... lift the 2 small butons to be the same centers as the bottom bar ... aligned vertically
  with the moon on the left for the green 'down' button & the beacon on the right with the black 'price'
  button & both are level with the buttons on the bottom bar"

- **THE BED**: not the theme's fault. `kcontrols` put a 0.91 FLOOR under `bed_alpha`, so a bar asked to
  clear got 91% black back. The floor is gone; 0 means bare ground.
- **THE EMBLEM**: it never relied on the bar's background (the black was painted, not cut), but flat ink on
  lit plastic reads as a sticker. `paintMarkGlass` lays the house glass into the emblem's silhouette with
  one specular band. The keyhole still shows the dome.
- **THE DISCS**: they took `seat.weather_cx` and `seat.time_cx` — the pair's own published column axes (the
  moon and the beacon) — and the bar's centre line for y. No measured guess off a screenshot.

## 10. THE BAR IS THREE PILLS

  "the side pills can come in even more maybe drop it back to a 3 pill bar BUT keep the middle button as is"

The five-seat bar existed for ONE reason: the two empty sections either side of the button were the logos'
territory. With §6 the seats held nothing, so the model collapses: `seat_count` 3, `seat_focus` 1,
`bar_w` = `window_w x 3/5` = 822 at 1920 (three seats of 274 — the pills keep their size, the air goes).
`controlOf` and `pillSeat` are the seat now, the walk is three stops with hard ends, `focus_seats` is
0..2. The middle button is untouched: the same SPIN dome, the same ring, the same centre.

## 11. THE CELLARS

  "remove the 'daily limit' text all together 'again' ... we can put that stuff down under the game 'in the
  game cellars' beneath the game ... the pillsBar 'below the games' will become the 'cellarsBar' & each
  pill can have whatever is needed 'easy access but out of sight!'"

Law: **docs/law/CELLARS.md**. The one-line rule: if a number has to be WATCHED it belongs on the play
screen; if it has to be LOOKED UP it belongs in the cellars. Daily limit is off the rail and stays
enforced by the loop.

## 12. ORDER OF WORK (updated)

1. **THE PRIZED CARDS** — unchanged, still first.
2. the cellars: the way down opening a floor, the cellarsBar re-seating per floor (CELLARS.md §6).
3. §3 the bet-price landing banner; §4 the cancel-instant proof.

## 13. BLACK IS THE FURNITURE, GREEN IS SOMETHING TO LOOK AT

  "the unfocused pills now need to be black glass -> but that helps with celebrations 'when some thing
  needs focus put on it' it turns green 'so the pots can turn green if they go off & the users tokes on a
  win can go green so the unfocused pills in the game are black & the focused pills are green'"

THE LAW (he named it, so it is law): **resting chrome is black glass; the ink that means "there is
something here, look" is green.** The focused pill is green for the same reason a jackpot going off turns
green. This is one rule about the whole cabinet, not a rule about the bar.

- The pill bodies are `glassBody` with BLACK laid over the body at 0.58 — the same single glass the corner
  discs wear, with no ink on it. Focus lays `glass_green` on the same body at 0.52.
- The second `glassOver` pass on the pills is GONE. Two glass passes over one plate was the mechanical
  reason the pills stayed grey: a 0.40 neutral veil over a black body is grey, and it was fighting the
  plate it was supposed to finish.
- OPEN: the pots turning green when they fire, and MY TOKES going green on a win. They are the same ink,
  the same weight, driven by state rather than by focus — the law is already written here; the wire is not.

## 14. HIS QUESTION, ANSWERED IN NUMBERS — THE TWO GREENS ARE NOT THE SAME GREEN

The small green disc is `render.kig`'s `emerald`, **#2D7A5B / (45,122,91)**, laid over the house's black
glass at 0.26-0.50. The ball and the old focused pill are `house_emerald`, **#008850 / (0,135,79)**, painted
opaque with a four-stop run. So it was BOTH: a different green AND a different weight, which is exactly why
the disc read better — it was a tint on glass, and the pill was paint on a plate. The focused pill now wears
the disc's ink (`glass_green`, 0.176/0.478/0.357 at 0.52) so the house has one green.

## 15. THE EMBLEM GOES BACK TO BLACK, AND IT GETS A GRAIN

  "telling you to glass look the black logo on the button was a mistake as it looks washed out 'so back to
  black if you can & give the black a texture if possible for the logo on the button'"

Withdrawn by the man who asked for it, and he is right: a 0.60-0.80 glass over a lit emerald face can only
LIGHTEN a mark, so the logo arrived at the tone of the button and vanished. `paintMarkBlack` now lays a
near-black body (0.13 crown to 0.02 foot), a cross-hatch grain one way in white and the other in black at
3 device px, and one thin specular, then cuts all of it with the emblem's own silhouette. The grain's
geometry is divided by the draw scale — the mark surface is much larger than the size it is painted at, and
1 px written in emblem space lands at 0.17 px on the glass, which is why the first attempt at the texture
was invisible. The 5% green veil that used to sit over the emblem is gone with the glass.

## 16. THE SPIN BUTTON WAS ON A SECOND COLOUR CHART — IT ISN'T ANY MORE

  "i think we have the SPIN button on a diferent color chart --> the unfocused color 'ON THE SPIN BUTTON ONLY'
  is the unfocused text color & not black like the other pills & the green is a different green OR the green
  comes in on top of the unfocused text color & makes a new color ?"

Both guesses were right, and the source proves it: the ball's own radial was re-skinned with `idle_ink` at
rest and `house_emerald` when focused, and THEN `glassOver` laid a tint of the same two inks over it at
0.42 / 0.50. So the resting button was the type's grey twice, and the focused button was emerald over
emerald — a composite nothing else on the bar shared. That is a second palette by construction, and it is
why the pills matched each other and nothing matched the button.

THE FIX IS SUBTRACTION. The button now runs the pills' exact path: glassBody's three body stops turned
RADIAL (a button is a sphere, so the crown / mid / near-black foot wrap a core instead of running down a
plate), with the SAME `glass_green` at the SAME 0.52 when focused and the SAME black at 0.58 at rest — and
the second `glassOver` pass is gone, on the button as it went on the pills. `house_emerald` no longer paints
a plate anywhere.

## 17. THE EMBLEM IS THE TELL

  "have the unfocused button black glass with the standard color logo when the button is 'unfocused' & black
  logo when the button is focused"

Resting: black glass, and the house's own green mark is the only light on it. Focused: the green glass, and
the mark goes INTO it — black on green, grained. The text stays white in both states, so the word never
changes weight. One boolean drives it: the machine's CFC seat against the button's seat, so the mark and the
plate cannot disagree about which state the button is in.

## 18. THE PILLS SIT IN THE MIDDLE OF THE AIR, AND THE BAR SPANS THE MACHINE

  "while you are searching for the pills 'can we push the pills out a little more?' im thinking about 'center
  of the Middle Buttons sides & the side of the machine would look good -> ATM they look a little pushed in
  BUT the looked to far out before, so the middle of the space between the button & the end of machine might
  be the goldilocksed position ???'"

It was not a nudge, it was arithmetic, and the old layout made it impossible: `bar_w` was `window_w *
seat_count / 5` — a FIVE-seat pitch carried into a THREE-seat bar — so the bar came out 822 wide, 43% of the
glass, with the pills pinned against the ball and 279 px of empty machine either side. No inset could fix
that; the pills were already flush with the bar's own end.

So the bar IS the machine's width (`window_w`), and the seats are no longer equal. `seatSpan` solves the gap
`g` once and everything follows:

    [ air g ][ pill 274 ][ air g ][ ball 264 ][ air g ][ pill 274 ][ air g ]

    g = (bar_w/2 - ball_d/2 - pill_w) / 2      -> 139 at 1920, so the pill's edge is 144 from the bar's end
                                                  and 145 from the ball's edge

One number means "pushed out a little more" can never become "too far out" again, because the test asserts
equidistance rather than a remembered offset. And `pill_w`/`ball_d` are SCALED FIELDS on the bar, not reads
of the design's 1x constants: reading `design.pill_w` inside `seatRect` put a 1x seat inside a 2x bar the
moment the seats stopped being equal, and the 2x test caught it.

## 19. FURNITURE WEARS NO OUTLINE, AND THE PLATE IS THE DISC'S BARE BODY

  "i dont think we need the borders around the 'unfocused BUTTON or pills' only the green border when
  'focused'" ... "you just took away the pills?"

- NO OUTLINE AT REST, on the button or on the pills. A border is something to look at, so it is the same
  signal as the green glass and it exists only when the seat is focused. The resting pill keeps its shape
  from its own crown and foot.
- AND THE PLATE THAT DISAPPEARED: the resting pill was wearing a BLACK INK over its body — 0.58 of black on
  a body whose crown is already 0.34 grey leaves 25 on a bed of 7, and a plate nobody can see. The corner
  discs have never worn that ink: an unlit disc is the bare body and nothing else, which is why they read at
  rest and the pills did not. The resting pill IS the disc now — bare body, no tint — and the focused pill
  is emerald 0.52 on that same body.
- THE SAME SURGERY ATE THE PILLS ONCE (2026-12-17). Removing the button's second glass pass took the
  `else if` branch beside it with it, and the bar shipped with no plates at all. He saw it in one look: "you
  just took away the pills?". The lesson is mechanical — when cutting a block out of a painter, cut on the
  branch's own braces, and say in the comment that the neighbour survives.

## 20. FLAT BLACK ON THE GREEN

  "make the black logo on the green SPIN Button full black 'no shading' as the logo on the now nice green
  button still looks washed"

Every previous treatment of the focused mark — glass inlay, 3px grain, recess shadow, 5% veil — was a way of
putting light into a mark that sits on a lit face, and every one of them lightened it. Black on green needs
no help: the green IS the light. The focused mark is now one flat silhouette in pure black, cut from the
button's own alpha. At rest the button is black glass and the mark is the house's own colour (the only light
on it) with the recess shadow under it, because a green inlay on black glass is a cavity and the shadow is
what says so.
