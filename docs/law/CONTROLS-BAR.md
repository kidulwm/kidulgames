# THE CONTROLS BAR — the retreat, the CFC, and no flashing (LOCKED 2026-12-09, Barticus)

  FIVE RULINGS IN ONE SITTING, quoted because the wording is the spec:

    "buttons should be on a pillsBar with layers etc"
    "mix the layers with the 'system pillsBars' colors & theming >>> same packs for colors & themes etc"
    "& maybe CFC it" ... "the controls that is"
    "no controls while spinning & when stoped 'details & buttons CFC'd'"
    "fade in & out >>> so no flashing bright lights"

  This law governs the BAR — where the controls live, what they wear, when they are
  on the glass. It does not re-open CONTROLS.md: still five verbs, still no CASH OUT,
  no BUY, no TOP UP, no AUTO-SPIN, no GAMBLE.

## 1. THE RETREAT — nothing to hit while the money is moving

  While the reels are in motion the bar is NOT ON THE GLASS. Not greyed, not dimmed,
  not disabled — absent. A control that cannot be pressed is a control that teaches a
  player to press it and get nothing, and a thumb hunting a pill during a spin is the
  one gesture that turns a legitimate machine into a theft story.

  The bar leaves when the SPIN commits (the reels start), and it comes back when the
  LAST REEL STOPS — the stop, not the decision. The result is already decided at the
  instant of the press; the glass is presentation, so the controls return with the
  RESULT, which is also the first instant a player has something worth reading.

  Consequence: the spin's own second job (press during a spin = fast-forward) has no
  on-screen control while spinning. It is a key and a remote press, and it stays one.
  A bar that reappeared mid-spin to offer "skip" would be the same mis-tap in a new coat.

## 2. THE CFC — the controls are a CFC surface

  The five verbs are a CFC'd pills bar: focus sits ON a pill, ←/→ walk it with HARD
  STOPS at both ends (no wrap, no cycling — the house input law), Enter applies, and
  the FOCUS FRAME IS FURNITURE: painted once, at the still point, AFTER every pill, so
  no sibling ever covers it.

  The bar takes the CFC when it arrives — it is the only interactive thing on the
  glass at that moment — and hands focus back to the glass when INFO opens. ↑/↓ ON A PILL THAT OWNS A VARIABLE MOVE THAT VARIABLE AND
  THE PILL KEEPS FOCUS (KGCONTROLS §3, THE-RING §3); on SPIN they are deliberate nulls. "Down = the
  ladder" is withdrawn: there is no ladder surface, only eight rungs inside the BET pill.

  AMENDED 2026-12-09 (Barticus): focus LANDS ON SPIN, always — "the middle remote button tap spins
  it again ASAP" (KGCONTROLS §3). The old rule ("lands on the BET the machine is on") is SUPERSEDED,
  because the bet no longer has to be found on the bar to be known: it is THE FIGURE, permanently
  visible above SPIN (KGCONTROLS §4.1). A cursor that starts on the action is worth more than one
  that starts on a readout, and the glass reports the bet better than a cursor ever did.

  AMENDED 2026-12-09: ↑/↓ leave the bar ONLY when no peek holds focus; at either end of
  the bar, one more ←/→ hops to that side's peek and ↑/↓ then walk the peek's rows with
  hard stops (THE-RING.md §3, §4). Nothing else in this section changes.

## 3. THE DETAILS ARRIVE WITH THE BUTTONS — one CFC'd group

  "when stoped 'details & buttons CFC'd'". The win readout and the payline detail are
  part of the same CFC'd arrival, not a second thing that fades in on its own. One
  group, one fade, one focus: details on top, the bar beneath them, both at full
  strength while the result is on the glass.

  A detail that outlives its bar is a ghost; a bar that arrives before its detail is a
  machine that says "you won" with nothing to read. They are one object.

## 4. NO FLASH — the fade is opacity, never a toggle

  "fade in & out >>> so no flashing bright lights". The bar leaves and returns by
  CROSSFADING as ONE GROUP, not pill by pill, and not by switching on. No brightness
  step at either end, no strobe on a rapid re-spin, no "pop" when the win lands.

  Rules, and they are the house motion law applied to a whole surface:

    * opacity ramps on the MONOTONIC clock and is DERIVED each frame from wall time —
      never accumulated per frame, so a dropped frame or a suspend cannot desync it.
    * the ramp is a SMOOTHSTEP, ~220 ms end to end, and the bar group is composited
      through ONE cairo group so the whole object shares one alpha.
    * a re-spin during the fade-in does not restart the ramp from zero: it continues
      from the alpha on the glass. A restart is a flicker, and a flicker is what he
      said no to.
    * MINIMUM DWELL. Once the bar is fully in, it stays fully in for at least 400 ms
      before it may fade for a new spin. Without it, a five-second spin cycle with a
      fast hand reads as a blinking bar, which is the flashing-bright-lights failure
      arriving through the back door.
    * at alpha 0 the bar is NOT PAINTED, not painted-transparent: a fully transparent
      paint pass still costs the frame, and on a shared-memory buffer it is how a
      surface ghosts through itself.

## 5. THE INK — the system pills pack, one vocabulary for both packs

  The bar wears the HOUSE PILLS PACK, not a game palette: the same nine keys, the same
  reader, the same theme chain (`$HOME/.config/kidulwm/theme.toml`, then
  `/etc/kidulwm/theme.toml`, then `/usr/share/kidulwm/theme.toml`). A player's colour
  follows them into the game exactly as it follows them into every other bar in the
  house — "same packs for colors & themes".

    pillsbar_color ............ ONE ink: the bar's frame AND the focused pill's hairline
    pill1_color .. pill5_color  one ink per SLOT (slot 1 is the focused emerald)
    pillsbar_bg + _alpha ...... the bar's BED (house: #0A0A0B @ 0.93)
    pills_bg + _alpha ......... the pills' bed (house: transparent — a pill is a hole)
    pills_pack ................ house | five (a preset; explicit keys override)
    pills_fill + _alpha ....... none | flat | slot (house: flat @ 0.30)
    focus glow ................ house pack only, clipped to the bar

  THE GAME PACK MAY CARRY THE SAME KEYS, AND THAT IS THE WHOLE OF "same packs": a
  machine's pack (PACKS.md) may ship a colours/themes block using the SAME NAMES, so a
  Reef machine and the system theme are ONE vocabulary with one fallback — pack key,
  then theme file, then house default. A pack may never invent a tenth key; if the
  house pack needs a new colour, every bar in the house gets it at once.

  Brand law still holds over it: geometry is brand-locked, the ink is the person's, no
  gradient on a border, one ink at two alphas, type never wears the border ink.

## 6. THE LAYERS, in paint order (this is what "with layers" means)

    0  the glass                    reels, symbols, win overlay — W8's render, untouched
    1  the bar BED                  pillsbar_bg @ pillsbar_bg_alpha, stadium ends
    2  the pills' beds              pills_bg @ pills_bg_alpha (transparent: the hole)
    3  the pill WORDS               focused_text on the focused pill,
                                    unfocused_text on the rest (never candy)
    4  the focused pill's FILL      one flat wash of the SAME ink as its hairline,
                                    inside its own outline only (PILL_FILL_FLAT 0.30)
    5  the FOCUS HAIRLINE           1.6 px, the focused ink, focused pill only
    6  the GLOW                     three stadium strokes at +2/+5/+9 OUTSIDE the
                                    hairline, clipped to the bar (house pack only)
    7  the frame                    the bar's own 1.5 px outline, the unfocused ink

  Layer 7 is painted LAST on purpose: the frame is furniture, and furniture that is
  painted before its guests is furniture they stand in front of.

## 7. GEOMETRY — and the one number that will not reconcile

  House law: TRACK HEIGHT 80, PILL 280 x 80 fixed, track = pills x 280, at most five
  pills on a bar (seven on a wide surface). Centred on x = 960.

  Five verb slots therefore measure 5 x 280 = 1400 wide, 80 tall, and fit lawfully.

  THE ARITHMETIC THAT DOES NOT RECONCILE, stated plainly rather than fudged:

    CONTROLS.md says the EIGHT bet pills ARE the buttons (direct tap, 72 px floor,
    48 px hard gap to SPIN).
    The pill law says a pill is 280 wide and a bar holds at most five.

    Eight pills at 280 = 2240 px, wider than the 1920 glass. Both laws cannot hold
    with eight slots on the bar.

  MY READING, for Barticus to confirm or bin: the bar carries the FIVE VERBS
  (MUTE · BET DOWN · BET reading · BET UP · INFO) at 280 each = 1400; SPIN stays the
  separate big control at 240 x 80 with its 48 px air; and the EIGHT DENOMINATIONS
  become the ladder that EXPANDS from the BET pill when it is chosen (the kmedia WALL
  pattern: a press opens the row, ←/→ walks it, Enter bets it, Esc closes). Direct tap
  survives — one press to open, one to choose — and the eight never have to fit a
  280-wide slot they were never measured for.

  If he wants the eight always visible, the pill law needs an explicit carve for a
  "ladder" surface (narrower slots, same height, same ink, same bed), and that carve
  must be written HERE, not invented by a painter.

## 8. TIMING TABLE (derived, so a retune moves the test with the code)

    fade out on spin commit ............ 220 ms, smoothstep, one group alpha
    fade in on last reel stop .......... 220 ms, smoothstep, one group alpha
    minimum full-alpha dwell ........... 400 ms before it may fade again
    a re-spin mid fade-in .............. continues from the alpha on the glass
    at alpha 0 ......................... not painted at all

  These are the numbers to implement; a change to one of them is a change to this
  table, in the same commit, or the spec drifts from the glass.

## 9. PROOF — what must be measured, not asserted

    a) while spinning, the bar's pixels are ABSENT (a census of the bar's rect finds
       the glass, not the bed) — and absent at the START of the spin, not after a frame.
    b) at the stop, the bar and its detail are BOTH present in the same frame.
    c) the crossfade: sample the group alpha across frames and require a monotone
       ramp of >= 10 frames — a two-frame step is a flash and fails.
    d) no re-paint at alpha 0 (a frame counter, not an opinion).
    e) the ink comes from the file: run the product twice, once on the house theme and
       once with `pillsbar_color` re-pointed to a probe hue, and require probe pixels
       = 0 on the first run and > 0 on the second, with the words still present in both.
    f) the focused pill is the one the machine is on, not the leftmost.
    g) SPIN keeps >= 48 px of air from the nearest bet control, at 1080 and at 4K.

## 10. WHAT THIS LAW DOES NOT DECIDE

  Whether the ladder is an expansion (my reading) or eight permanent narrow slots.
  Marked OPEN; the rest of the law holds either way.

## AMENDMENT — 2026-12-10 (Barticus, in the room, W13/W14)

Ruling, verbatim: *"the controls should a usersBar copy with & ROUND SPIN button in the middle
>>> all CFC'd >>> in the house & candy colors >>>> & black semi transparent background"* ...
*"when the SPIN is pressed the bar disappears & all the CFC'd controls/bars >>> all go & fade
back in AFTER the cards have stopped & then fades in with the results >>> & the bar comes back
too"* ... *"BUT THE PEEKS CAN STAY WHILE THE SPIN IS IN PROCESS >>> just from top to bottom is
the cards fully focused"*.

1. SHAPE. The bar is a usersBar copy: one stadium, `max(5 x 280, w x 0.80)` wide = 1536 x 80 at
   1920, dead-centre on the glass's centre line, radius = half its height. Five equal seats
   (32/31/31/31/31% of the remaining width after spacing), no separators, no idle pills.
   The middle seat holds the SPIN as a ROUND disc inscribed in it, dead centre.
2. BED. The bar's plate is the pack's own black at `bar_bg_alpha` = 0.93 — "black semi
   transparent background", the theme shows through at 7%. One solid frame ink; a gradient on
   a border is forbidden.
3. FOCUS. The focused seat wears the flat candy wash (pack 0.30), one hairline and the halo;
   unfocused seats are WORDS ONLY, in the sandy unfocused text ink, icon left of the word.
4. RETREAT. On SPIN the bar's alpha eases to 0 in 220 ms; the moment the last reel stops it
   eases back to 1 in the same 220 ms, and the result readout rides the SAME alpha, so the
   controls and the win arrive as ONE group. Never a toggle, never a pill at a time.
5. PEEKS STAY. The retreat is the bar's and the controls' only. The peek bands above and below
   stay lit through the whole spin: top to bottom, the CARDS are the only thing fully focused.
6. KEYS. ←/→ walk the five seats with HARD STOPS at both ends; an arrow at an end is a null.
   ↑/↓ move the focused pill's own variable — on PRICE the bet ladder, everywhere else a
   deliberate null. Digits 1..8 remain the direct bet shortcut.

## AMENDMENT — 2026-12-10 (reel borders and bed)

*"i dont think we need any borders running horizontally just vertically between each column &
the out side of the cards should be enough >>>> & a black background to it all 'same as the
other apps' transparency at '93% opacity' so the background shows through & we will make up
per game-theme backgrounds for every game"*.

7. BORDERS. VERTICAL ONLY: one line between each pair of columns AND the frame round the
   block's outside. Not a single horizontal line anywhere — no row rules, no tile tops. Every
   line is drawn ON the reel edge (stroke centre == cell boundary), so inside and outside agree
   with the glass.
8. REEL BED. Black at 0.93, the same as every other app. A per-game theme background is painted
   UNDER it and reads through at 7%; the theme never tints the reels themselves.

## AMENDMENT — 2026-12-10 (landing, full height, slot 2, and the KControls graft)

Ruling, verbatim: *"the landing is glitchy lookin NOT a solid thud into possition ... so no
tweaks on th logs when landing 'just the card locking into possition' CFC'd"* ... *"maybe just a
little longer for the fast middle spinning speed"* ... *"full height of screen for the cards"* ...
*"the KGcontrols have to disappear ASAP the spin has started ... fade away & NOT come back until
'all cards are stopped & correct weight has been called'"* ... *"in the slot2 possition it can
explain what the pill does for the up & down pills but sound & settings can have a proper peek"*
... *"all the controls & 'info on the bottom right' is BUT UGLY ... we have a copy & paste for you
to replace it with --> The media PLayers Kcontrols"*.

9. THE LANDING IS A LOCK. A symbol is drawn at its true size for the whole spin; speed is carried
   by motion blur alone. The 5% vertical stretch that decayed across the brake is RETIRED — that
   decay was the "glitch", a card shrinking as it arrived. At the stop the blur is already 0, so
   the last moving frame IS the resting frame. No bounce, no settle, no overshoot, ever.
10. THE FAST SPIN IS A LITTLE LONGER: symbol_pass 63 -> 68 ms and stop_base 1240 -> 1320 (the
   slow-in stays 620 ms, "slow down speed is now very nice"). The two motion tables — W8's
   vendored copy and the W5 engine's — carry the same numbers or the boot guard refuses to draw.
11. THE REELS ARE FULL SCREEN HEIGHT: the window runs the safe area top to bottom (24..1056 at
   1080p), three rows of portrait cells. The bar floats OVER it and retreats, so while the cards
   turn they are the only object on the glass.
12. THE RETREAT IS ASYMMETRIC: out in 120 ms ("ASAP the spin has started"), back in 220 ms, and
   the target is 1 only at `.idle` — never while a reel turns, while a line is evaluated, or
   mid-presentation. So the bar cannot return until every card is stopped AND the weight is called.
13. SLOT 2 IS THE EXPLAINER / THE PEEK. The line under the bar carries one string per seat: the
    seats that own a variable SAY what UP/DOWN do there (PRICE names the ladder and the 1-8
    shortcut, SPIN names its key), and the seats that hold a STATE show the state — SOUNDS its
    sound state, SETTINGS what is behind the door, RUNGS the ladder's own top number. A peek is a
    reading, never a caption about a caption.
14. THE FRONT END IS THE MEDIA PLAYER'S KCONTROLS. The slots, the banner, the CFC'd bar, the bed
    and the roller arithmetic are lifted from `kmedia/src/player/Player.zig` (the Kcontrols
    namespace) rather than invented: `src/w8/vendor/kcontrols.zig` carries the geometry with no
    cairo and no state so `kig test` proves it on a laptop. The BANNER carries the BETTING VALUE.
    The MIDDLE PILL IS THE ONLY ROUND ONE — it keeps a full pill's WIDTH in the bar and the disc
    inside it is BAR_H across, tangent to the bar's edges: "just another middle pill in the
    pillsBar, just round on the middle pill ONLY". Borders and colours stay in the system/user
    pack; the machine is untouched.

## AMENDMENT — 2026-12-10 (second ruling: CFC'd slots, the usersBar strip, and the protractor)

Ruling, verbatim: *"it needs the CFC'd 'SLots of 0,1 & 2 with 1 being true centered & 0 above & 2
below CFC' & the background behind it 'a tinted black' ... BUT the Bar should be the usersHome bar
for looks & movement '5 pills' ... so slot 0 has the 'bet cost' slot 1 has the usersBar copy '5
pills same movements sideways' & slot 2 has a peek of what the pill moves to ... BUT for the 3
inner pills when in focus they have what the pill does in slot 2 'SO spin now for Spin pill' ...
& the centered 'Spin' Pill should be much larger ... if i put a protractor in the very center of
the centerPill & stretched it out to the widest point -> the length of the pill = the longest the
protractor could stretch out from dead center of the pill BUT staying in the pill >>> if you then
drew a perfect circle with that length >>> that is the size & shape the SPIN pill should be"*.

15. THE CONTROLS ARE ONE CFC'd COLUMN, THE MEDIA PLAYER'S: slot 1 holds the bar, slot 0 the BET
    COST above it, slot 2 the peek/explainer below. They sit on ONE tinted-black slab (the pack's
    bar_bg, house 0.93 x 0.78) so words read over turning cards, and the whole slab rides the
    bar's alpha — it arrives and leaves as one object.
16. THE BAR IS THE USERSHOME PILLSBAR, NOT A COPY OF A COPY: same 1536 x 80 stadium, same five
    280-wide pills, same inset, same inks, same focus wash and one hairline. The pills SLIDE
    sideways as the CFC moves (the strip is eased, never toggled) and the slide is clamped to one
    seat, because the bar is a window and the pills scroll through it.
17. THE SPIN IS THE PROTRACTOR DISC: the longest line from a pill's dead centre that stays inside
    it is half its length, so the circle drawn from it is ONE PILL LONG across. The disc is
    therefore bigger than the bar it rides in (297 px against an 80 px track at 1080p), centred on
    slot 1 — the only pill in the system that changes size or shape. Every other pill is exactly
    what the usersHome draws.
18. SLOT 2 SPEAKS FOR THE FOCUSED PILL: the seats that own a variable say what UP/DOWN do there
    (PRICE), the SPIN says what presses it, RUNGS peeks its own top number, and SOUNDS/SETTINGS
    show their state — a peek is a reading, never a caption about a caption.
19. THE CARDS RUN THE HEIGHT: the reel grid starts under the message band and ends on the safe
    line; the controls FLOAT over them. Retire any assertion that the bar sits on the frame's
    line, or that the disc is inscribed in the bar — both are superseded here.

NOTE ON THE TWO TABLES: `src/w5/layout.zig` and `src/w8/vendor/layout.zig` still both exist. The
numbers are mirrored by hand and the boot guard REFUSES TO DRAW when the bar rects and the motion
tables disagree; the vendored copy carries the tests, because duplicate tests drift and lie.

## AMENDMENT — 2026-12-10 (third ruling: the usersHome movement, the focused disc, the dug-in slots)

Ruling, verbatim: *"it has the old movements stuck 'so no pills move left to right or right to
left ATM' it should move exactly as the usersHome pills move 'if we put your eyes there to follow
the movements' that is the pill movement we need"* … *"the 3 middle pills 'will not move the slots
anywhere up or down BUT the sound & settings will move down 1 or more slots to move the
features/variables inside so the slots will move'"* … *"the wrong pill is round"* … *"the whole
background is 'at the bottom' it NEEDS to be CFC'd >>> to the edge of the screen height wise in the
middle"* … *"the background of the round button is not good WAY too bright >>> house emerald green &
very transparent for the background pill color of the focused pills"*.

20. THE STRIP TRAVELS BOTH WAYS, FULL RANGE. dx is (2 - focus_x) x pitch with NO CLAMP: seat 0
    slides in from the left and seat 4 from the right, until the focused pill owns the centre
    line. That is the usersHome's own movement; "a window that scrolls one seat" was not it. The
    strip is eased, never snapped.
21. THE ROUND PILL IS THE FOCUSED PILL, ALWAYS. The disc is drawn on whichever seat holds the
    CFC, not on SPIN's index. The protractor rule sizes it (one pill long across) and only the
    focused seat changes shape.
22. THE THREE MIDDLE PILLS HOLD SLOT 1. SOUNDS digs the column down ONE slot, SETTINGS TWO; every
    other seat moves nothing vertically. One slot is 104 px of travel, eased like the strip. The
    slots opened above the bar carry the feature's own rows (slot_rows), and the bet cost and the
    peek leave with the column — those are slot-1 facts.
23. THE DISC IS CUT TO THE GLASS WHEN THE COLUMN DIGS IN: a pill-long disc at the bottom slot would
    hang off the screen, so its diameter is 2 x the air under its centre (184 px at slot 2). Still
    round, still centred, never clipped.
24. FOCUSED FILL = HOUSE EMERALD AT 0.14, NOTHING BRIGHTER. The wash behind the focused pill and
    the disc's face are the same emerald (pill_skin DEFAULT_FOCUS #017343) at 0.14 alpha; the ink
    hairline carries the seat, not a bright plate.
25. THE BED RUNS TO THE SCREEN EDGE. The tinted-black slab behind the column starts at the top
    slot and runs THROUGH the bottom edge of the glass, centred, so the screen squares it off —
    "at the bottom" was a floating card; this is part of the machine.

## AMENDMENT — 2026-12-10 (fourth ruling: the normal bar, the new control set, the live binary)

26. THE BAR IS THE USERSHOME'S BAR, RELABELLED — A NORMAL PILLS BAR. The protractor disc is
    RETIRED ("center pill WAY too big so maybe just make it a normal pills bar"). Every seat is
    the same 280x70 stadium; only the halo, the 0.30 wash of the seat's own ink and the 1.6 px
    hairline say which pill holds the CFC. `paintBar` in `src/w8/kcontrols.zig` is a port of
    `KidulWM/src/ui/users_bar.zig` `paintPillTrack` (house): pack bed, one solid frame ink, no
    separators, NO stroke or fill on an idle pill, Fantasque Sans Mono words in
    `idleTypeInk()`/`focusTypeInk()`. The game supplies geometry and truth; it invents no chrome.
27. THE CONTROL SET IS NEW, WHOLE, AND EXCLUSIVE:
        <- / ->   walk the five pills (hard stops; the strip travels)
        UP / DOWN the FOCUSED pill's variable — SOUNDS volume, PRICE bet, SETTINGS speed;
                  SPIN and RUNGS answer "no variable" rather than borrowing the bet
        SPACE     SPIN, from anywhere
        ENTER     press the pill under the CFC
        1..5      jump the CFC to that pill
        I / M     info / mute
        ESC       close INFO only — it never leaves the machine
        Q         leave the machine
    The old 1..8 bet-index shortcut is deleted. No key may act on a variable it does not own.
28. THE BINARY IS THE GAME BY DEFAULT. `--drive` (W13_DRIVE=1) is the scripted proof; without
    it the machine is live and stays up. A harness that runs its own script and exits is not a
    deliverable: every "the keys do nothing" report against it was true.
29. THE CONTROLS RETURN FAST: out 90 ms, in 70 ms ("it needs to be faster coming in after the
    spin finishes ... you seem to be waiting on it").
30. THE BED IS CFC, HEIGHT-WISE: a centred column the full height of the glass, squared off by
    the top and bottom edges. A slab that started at the top slot read as a bottom plate.


## AMENDMENT — 2026-12-10 (fifth ruling: THE HYBRID 3-OF-5 BAR — no SOUNDS, no SETTINGS)

  LOCKED by Barticus, in the room. This amendment SUPERSEDES §3 and the fourth ruling wherever they
  describe five pills: the bar keeps FIVE SEATS OF GLASS and three controls.

  HIS WORDS: "I dont think we need a sound button ... the sound 'is already on the remote' ... it has
  its own button/dial on the remote 'that controls ksounds volume' ... & the settings can also be in
  a 'gemes settings' for any self limits & the games settings 'speeds etc' are not for Granny to get
  confussed with >>>> per game speed settings set by us & are a part of the feel of the game >>>> SO i
  dont think we need 5 pills >>>> just 3".

### 1. THE THREE CONTROLS, IN FIVE SEATS

    seat 0   READOUT  the X value — what the focused multiplier is, and the coins it made
    seat 1   PILL     X, the bet multiplier (the variable ↑/↓ moves)
    seat 2   PILL     SPIN
    seat 3   PILL     LINES, the lines played (the variable ↑/↓ moves)
    seat 4   READOUT  the line number and the line structure of the lines in play

  A READOUT is text on the bar's glass with no pill, no halo, no hairline and no hit box: the seat is
  glass, the value is ink. The strip is still five seats wide, so the three working pills sit exactly
  where they sat before and the bar's proportions do not move a pixel.

### 2. THE PAIRS ARE LINKED — "the 2 left pills are in sync & hard stops on the first left pill"

  seats {0,1} are ONE control (X) and seats {3,4} are ONE control (LINES). ←/→ may rest on either
  seat of a pair; both move, both light, and the pair stops hard at its OUTER seat (0 on the left, 3
  on the right) — the strip never drags the readout off the glass. The focus is where it is; the
  variable is the pair's.

### 3. THE INK — "unfocusedText color ... focusedText color when in focus"

  A readout prints in the unfocused text colour while its pair is at rest, and in the focused text
  colour when the pair holds the CFC. Same rule as every pill's word, applied to the value.

### 4. THE NUMBER ABOVE — "the full price of bet is displayed above the SPIN pill"

  The BANNER above the bar carries the full price of the bet (multiplier x lines x coin) whenever
  SPIN or X holds the focus. It never appears as a second reading elsewhere: one number, one place.

### 5. THE BANNERS TELL THE TRUTH ABOUT LINES

  "the banners above the bar show a clear true representation of the lines playing 'with the actual
  line showing ... only the one played show lines between cards". Above the bar, a 5x3 card grid in
  1-2 px strokes: the actual lines of the set lines played, drawn BETWEEN the cards, no more and no
  fewer than the lines in play. Decoration is a lie; this is a diagram.

### 6. WHAT LEAVES THE BAR, AND WHERE IT GOES

  SOUNDS leaves: the volume is the REMOTE's (its own button/dial on ksound) and the pack's own sounds
  are part of the game (SOUNDS.md, amended). SETTINGS leaves the glass and becomes GAMES SETTINGS:
  self-limits live there, and the game's own speed is set BY US, per game, as part of its feel — an
  eight-year-old never meets a speed dial and neither does Granny.

### 7. ACCEPTANCE

  (a) five seats of glass, three pills, two readouts — and the two ends have no pill body, no halo,
      no hairline and no hit box;
  (b) ←/→ rest on 0..4 but the pairs move and light as one, with hard stops at 0 and 3;
  (c) ↑/↓ move the pair's variable: X (bet) on {0,1}, LINES on {3,4};
  (d) a readout is unfocused ink at rest and focused ink when its pair holds the CFC;
  (e) the full price of the bet is above SPIN and nowhere else;
  (f) the banner's card grid draws exactly the lines in play, between cards, at 1-2 px;
  (g) no SOUNDS and no SETTINGS is reachable from the bar by any key or any tap.

## AMENDMENT — 2026-12-10 (sixth ruling: THE TWO LADDERS — no peeks, three stops)

  LOCKED by Barticus, in the room. This SUPERSEDES the fifth ruling's five-stop walk and every "peek"
  in the bar's history. Five seats of glass, THREE STOPS, TWO LIVE LADDERS, ONE NUMBER ABOVE.

  HIS WORDS: "when left & on the 'X pill' in the far left empty pills space 'the current X amount is
  displayed' & when move too >>>>> we dont do small peeks >>> we CFC the X amounts 'with the current
  amount CFC'd in focusedText color & ALL the X values display above & below the 'current amount that
  is ALWAYS CFC'd' --> so the focus is always CFC'd & the 1,2 & 3 up & down display in the unfocused
  text colors & the amount walk up or down ... it also means that any right push cant get stuck 'it
  just goes straight back to focused on the SPIN' & the changes get CFC'd with a transparent black
  tinted background So the text size can be quite large"

### 1. THREE STOPS, HARD STOPS OUTWARD, INSTANT RETURN INWARD

    seat 1   X      at rest: the current multiplier, LIVE.  focused: the X LADDER
    seat 2   SPIN   the home the machine opens on
    seat 3   LINES  at rest: the current line count, LIVE.  focused: the LINES LADDER

  Left from SPIN is X. Right from SPIN is LINES. A push outward at either end is a HARD STOP on that
  control (X on the left, LINES on the right). A push INWARD is never blocked and never walks a step
  further — right from X lands on SPIN, left from LINES lands on SPIN, both at once. "Any right push
  cant get stuck."
  Seats 0 and 4 are NOT stops and are never focused: they are the ladders' home.

### 2. THE READOUTS ARE LIVE, ALWAYS

  Seat 0 prints the current X amount; seat 4 prints the current line number. Both are correct at every
  instant — mid-spin, mid-win, mid-ladder — because they read the machine, never a cached copy last
  painted. Glass and ink: no pill, no halo, no hit box.

### 3. THE LADDER — the whole table, one rung lit

  A focused control turns its far seat into a VERTICAL LADDER: the CURRENT value in lit ink and ALWAYS
  the focused rung, every other rung in the unfocused ink. Up = more/higher (a bigger X, more lines);
  down = less/lower. The ladder stands on ONE transparent black tinted plate — the tint is what lets
  the type be large. The value changes ON the rung: nothing slides, nothing scrolls, the eye never
  loses the lit line.
  THE X LADDER IS THE WHOLE TABLE: all eight rungs (1, 2, 4, 10, 20, 40, 100, 200) are on the glass at
  once, "ALL the X values display above & below the current amount".
  THE LINES LADDER IS A POSITION, NOT A TABLE: fifteen rungs at couch size would be fifteen whispers,
  so it shows the count with its neighbours where they fall in 1..15, and the CARDS carry the truth of
  WHICH lines (§5). The number in seat 4 stays live and large either way.
  He called the old small peeks dead: the ladder IS the peek, at full size, for as long as the control
  is held.

### 4. ONE NUMBER ABOVE

  The banner above the bar carries ONLY the current bet total. The two side controls show their own
  changes in their own ladders — never in the banner.

### 5. THE LINES ARE ALSO DRAWN ON THE CARDS

  A LINES change must be shown TRUE on the card grid: an overlay connecting the cards of every line in
  play, updating live as the count moves, over the top of the reels. The ladder says how many; the
  cards say WHICH. Both are asserted, never implied.
  RESOLVED 2026-12-14: the table is published (`work/W8-app/src/paylines.kig`, fifteen links,
  cross-checked against the maths probe by `tools/lines-crosscheck.py` in run.sh). The overlay now
  lights the links the bet covers — see CARDS-AND-LINKS.md, amendment 2026-12-14.

### 6. ACCEPTANCE

  (a) the CFC visits 1, 2, 3 and nothing else, with hard stops at 1 and 3;
  (b) right from 1 lands on 2 in ONE press; left from 3 lands on 2 in ONE press;
  (c) seat 0's number and seat 4's number are live and correct at all times, including in a spin;
  (d) a focused control shows its whole ladder, current rung lit, the rest in unfocused ink, on one
      tinted plate;
  (e) the banner above the bar shows the bet total and nothing else;
  (f) a lines change is drawn on the cards as the actual lines in play (blocked on the line table).

## AMENDMENT — 2026-12-10 (seventh ruling: THE NUMBERS ON THE ENDS — the ladder is dead)

  LOCKED by Barticus, in the room. THIS KILLS the sixth ruling's §3 — the vertical ladder is dead and
  must not come back. Two changes: the ends hold a NUMBER, and the lines are numbered and inked.

  HIS WORDS: "for both the X & the lines >>>> just a number is all that needs to be in the end pills
  >>> so 1->50X =(*)could be '45' so 1>=*<=50 >>> & for the lines 1>=*<=15 >>>>> so only a Granny
  friendly text/number on each side & no need to check mid spin 'becuase the numbers are lock for that
  spin' as they are the calculations for pay out & should be locked 'on SPIN' press as the calcs for
  payouts & losses etc >>>>> So the lines need to be CFC'd -> so a slighly tinted background & 'the
  lines with the numbers on their ends for what line that numbers adds to the users playable lines'
  >>>>> Start with the focused line always 'warning orange' & keep the 'focused number/line' always in
  orange & as they stack up the numbers lower than the focused line or orange >>> they fade back to
  purple/blue/ & when ALL 15 are focused they all go 'house emerald green'"

### 1. THE LADDER IS DEAD. THE END PILL HOLDS A NUMBER.

  No table, no stack, no scroll: one number, big, on bare glass, lit ink when its control holds the
  CFC and idle ink otherwise. THE X IS AN INTEGER 1..50 — every value, five credits a step, so the
  glass's number is exactly bet/5 — because a player should be able to land on "45", not on the fourth
  rung of a private table. THE LINES ARE 1..15.

### 2. THE NUMBERS LOCK ON SPIN

  The multiplier and the line count are the payout's own arithmetic: they are fixed the instant SPIN is
  pressed and they do not move until the spin settles. Mid-spin there is NOTHING to check, because
  there is nothing that can change — the glass cannot lie about a number it cannot move. (Asserted in
  the drive: from SPIN, RETURN, then ↑ ↓ ← →, and the number is the same on the far side.)

### 3. THE LINES ARE NUMBERED, AND INKED BY STATE

  The right end carries a slightly tinted plate with ONE BADGE PER LINE, so a player can see what each
  line they own adds up to. The inks are the ruling:
    THE FRONTIER — the line just added, the one the CFC is on — is WARNING ORANGE, always;
    THE STACK — every line below the frontier, already in play — cools to PURPLE-BLUE;
    THE WAIT — lines not yet added — sit at idle ink;
    THE WHOLE PACK — when all fifteen are in play, every badge goes HOUSE EMERALD (#008850), and the
    orange warning is gone because there is nothing left to warn about.
  (The cool ink is the house's blue-violet. `kmedia/docs/law/playing-chrome.md` bans a DARK PURPLE
  BORDER, not a cool number; if the two ever collide, the cool goes blue and this line is the reason.)

### 4. THE LINES STILL GET DRAWN ON THE CARDS

  Sixth ruling §5 stands untouched: the badges say HOW MANY, the cards must say WHICH — the overlay
  connecting the cards of every line in play, updating live. Blocked on the pack publishing its real
  line table, and nothing may fake it.

### 5. ACCEPTANCE

  (a) each end pill shows one number and nothing else — X in 1..50, lines in 1..15;
  (b) both numbers are locked across a whole spin (asserted mid-spin);
  (c) the line badges draw on one tinted plate in the right end's space, one per line;
  (d) the frontier badge is orange, the ones behind it cool, the ones ahead idle;
  (e) all fifteen in play turns every badge house emerald;
  (f) no ladder, no table, no scrolling column anywhere in the bar.

## AMENDMENT — 2026-12-10 (eighth ruling: THE GEM — the house's own two inks, and the gem on the frontier)

  LOCKED by Barticus, in the room. THIS SUPERSEDES the seventh ruling's §3 (orange frontier, purple-blue
  stack): orange and purple are DEAD. The bar speaks the house's language instead.

  HIS WORDS: "they can actually be the house gradient of emerald greens >>> Lighter being the focused
  one ... keep 'house text colors' so the ones that are being played BUT not the 'higest played number'
  ... & the higest line number in play 'the focused line-number' is house gradient with a small logo on
  each end as it looks like a gem 'meant too' so a litte house gem/logo on each end & '1-<gemLine>-2'
  white/green/sandy in our case"

### 1. TWO INKS, ONE MEANING EACH

  NO NEW COLOURS INVENTED FOR STATE. The bar already has one grammar: focusedText is "the CFC is on
  this", unfocusedText is "the house, and not the focus". The line badges obey it —
    NOT YET IN PLAY: unfocusedText at 0.40 (present, quiet);
    IN PLAY: unfocusedText, fully opaque (a real line, reading as house text);
    THE FRONTIER — the highest line in play, the one the CFC just added: THE GEM.
  A second, greener, shade-graded encoding would have competed with the focus grammar; the house's own
  inks do not.

### 2. THE GEM IS THE SIGNATURE MOVE

  The frontier badge is not a different-coloured number, it is a different OBJECT: a small lozenge filled
  with the house emerald GRADIENT (lighter emerald #1FAD70 at the top-left to house green #008850 at the
  bottom-right), its numeral in focusedText, and a HOUSE SAND GEM (#D9AE4A, the house gold) on each end —
  so the focused line reads "1 ◇ 5 ◇ 2", white/green/sandy, the way a gem in a setting is meant to.
  Shape and mark carry the state, not a hue or a shade: it survives colour-blindness, a bad TV panel and
  the view from across the room, where fifteen shades of green would not.
  THE GEM ALWAYS SITS ON THE HIGHEST LINE IN PLAY and keeps it when the pack is complete — it is the last
  line the CFC added, and it stays the answer to "where am I".

### 3. ALL FIFTEEN: THE PLATE ITSELF GOES EMERALD

  When every line is in play the whole plate takes that gradient, every numeral goes focusedText, and the
  plate gains a lighter emerald hairline. This is the pack-complete signature: one glance, no counting,
  no warning left to show.

### 4. WHERE IT LIVES

  Five across, three down (three short shelves — never a column of whispers), ALWAYS ON: it is
  information the player should never have to hunt for, so it is not gated on the CFC. It sits INSIDE the
  bar band at the right end, right-aligned to the seat: above the bar it crossed the reel cabinet's gold
  rim, and that is not allowed. The grid IS the LINES end's number, so that end carries no second numeral
  — the gem says the count.

### 5. ACCEPTANCE

  (a) in play is unfocusedText at full strength; not yet in play is the same ink at 0.40;
  (b) the highest line in play, and only it, wears the emerald gradient lozenge with two sand gems;
  (c) all fifteen in play turns the whole plate to the gradient with focusedText numerals;
  (d) the plate is inside the bar band, never over the cabinet rim, never under the banner;
  (e) no orange, no purple, no shade-graded green anywhere in the badges.

## AMENDMENT — 2026-12-10 (ninth ruling: THE PRICE AND THE OFFER — SPIN becomes STOP)

  LOCKED by Barticus, in the room. The banner above SPIN stops being decoration and becomes the
  machine's one piece of standing instruction.

  HIS WORDS: "the SPIN button 'the BET' price above & showing exacly how many Kcoins they will spend on
  the next 'SPIN' SO that should only fade away & be the first thing to come back in after 'a cerimony
  is performed' good or bad ... BUT while the cerimony is playing 'the bet price' changen to 'push SPIN
  to stop' & the spin button becomes the stop cerimony button >>>> & insta switches back to 'BET PICE'
  when the cerimony is finished ... & if the user pushes SPIN while the cerimony is playing 'instant
  back to waiting' with the bet price clearly stated above the SPIN"

### 1. THE PRICE

  The banner above SPIN states, in the house's words, exactly what the next press costs: BET <n> KCOINS.
  It is the player's money, so it is stated in the account's own unit, not in an internal one.

### 2. IT LEAVES WITH THE SPIN AND RETURNS WITH THE CEREMONY

  The price fades out the instant the reels turn (the standing bar law, unchanged) and it is the FIRST
  thing back in when the reels have all stopped — good result or bad, a win or a loss. A player must
  never have to hunt for what the next spin will cost.

### 3. DURING THE CEREMONY: THE PRICE BECOMES THE OFFER

  While the ceremony plays, the banner reads PUSH SPIN TO STOP and the centre pill's label becomes
  STOP. The controls are ON THE GLASS for the whole ceremony — an offer you cannot see is not an offer
  — and the press ends the ceremony at once: the same fast-forward path that the reels already take,
  so there is one way to finish a ceremony and no second state to keep in sync.

### 4. IT SWITCHES BACK INSTANTLY

  The moment the ceremony ends the banner is the price again. No second fade, no delay: the bar is
  already at full alpha, so only the words change.

### 5. A STOP IS NOT A STAKE

  Pressing SPIN during a ceremony must take no stake, start no spin and change no number the spin
  locked. It only ends the reveal.

### 6. ACCEPTANCE

  (a) idle: the banner reads BET <n> KCOINS;
  (b) reels turning: the bar is off the glass;
  (c) ceremony: bar at full alpha, banner PUSH SPIN TO STOP, centre pill STOP;
  (d) press: the ceremony ends immediately, phase leaves .presenting, stakes taken by the press = 0;
  (e) after: the banner is the price again, with the same number it had before.

### 7. STILL UNDECIDED (Barticus, same ruling)

  "the filling of the user KidulCoin account could also be dramatised BUT we havent decided where to
  put that yet". Not built, not planned, not to be improvised. It waits for its own ruling.

## AMENDMENT — 2026-12-14 (final form: five sections, five to the pill, a wiggle not a dial)

  Three briefs in one day, the last one ruling: "too much & its my fault ... not the amounts & 5 pill
  with 5 items THAT is sweet & the movement on all is over the top ... the logos to only move a 'little
  wiggle' so only the 5degree changes '-18,-9,0 +9 & +18' & back to 0 & only the wiggle while the
  'landing happened' otherwise still & your balls look amazing with the shading BUT they need to be a
  little smaller 'so maybe 7 ball spaces on the pill BUT only ever have 5 lit at any one time so a full
  fade out for 2 at all times' & keep the motion the same steady pace 'no increase when time to land' as
  it looks jumpy".

  SECTIONS: five, and section i IS reel i+1. Pills 1, 3, 5 carry the MARK, pills 2 and 4 the BALLS.

  FIVE TO THE PILL: `balls.per_space = 5` marks in a mark pill. Five reels, five lines, five pills, five
  to a pill.

  THE MARK: STILL unless its own reel is landing. Then `balls.wiggleDeg` steps the five through his own
  ladder — -18, +18, -9, +9, 0 — one step every 44 ms, and it is still again. Nothing outside
  {-18, -9, 0, +9, +18} is ever drawn (`balls.clampDeg`), and the last value is 0. The 9-to-3 dial, its
  5-degree stutter and its spring release are RETIRED by this ruling; they are in git if the verdict is
  ever reversed.

  THE BALLS: SEVEN slots, FIVE lit. `balls.slots = 7` sets the ball's size (smaller, as asked); a lit
  window exactly five slots wide slides across them (`windowSlide`, one breath every 5.2 s) and the
  window's own edges fade a ball in or out (`slotAlpha`). THE SUM OF THE SEVEN ALPHAS IS EXACTLY 5.0 at
  every phase — five lights' worth of ball in the pill, always, with the row's ends going dark. Their
  breath runs at ONE steady pace: `ballTempo` returns 1.0 for the whole spin, because the wind-up read
  as a jump. Only the ceremony keeps a tempo of its own (`ceremonyTempo`, 1.0 -> 1.45, a swell and not
  a leap). The shading (specular up-left, crescent down-right, both derived from the one ink) stays.

  THE CFC'D CARD: the mark, faint at 25%, behind BET, behind NO WIN and behind the winner's numbers
  alike — "the payout feature 'Kidul pays out in emeralds' but the logo looks great on the BET & NO WIN
  backgrounds in that transparency & the ms Kidul should be 'faint to give the mythical feel'". Never
  during a spin.

  THE COIN IS EMERALD GLASS (see CONTROLS-BAR §KCOIN / `kcontrols.paintKCoin`): a translucent emerald
  body that lets the card show through, a bright rim and inner ring, and a specular that TURNS with the
  coin. Gold is gone from the payout: "a clear separation from any known currency".

  THE MARK IS THE SAME BYTES as KidulWM's emblem.zig and kidul-browser's Emblem.kig (one master, one
  pin, three copies, docs/law/mark.md §3); `run.sh` step 1b fails closed on drift.

## AMENDMENT — 2026-12-14 (the banners: no pills, and a name for the X)

  "the focusd pill came back 'loose that & we are good' however the logos need to be a bit more
  transparent 'it just looks more mythical the more transparent' & loose the actual focused pill when in
  'spinning mode' and all the logos & pills are displayed ... NOW the last thing we need to do on the
  looks is 'the wording on the pills & the focused pills themselves "we can do better !!!"' ... the
  'X,SPIN & LINES' 'I think we can do WAY better than standard text' 'mini banners' that have 3 borders
  around the text '2 black & the middle one house green' around all text & letters when in focus & when
  not in focus the green turns to black to match the other 2 borders ... the texts stays following the
  unfocused text colors BUT 'make them look like titles in a banner' ... 'dont show any actual pills,
  just highlight the focused pill with the focused text' ... we probably need a name for 'X' like
  multiply OR some thing better ... & make the SPIN mini-banner special 'some thing you just want to
  touch on a touch screen if I have one' ... get a little creative on the banners with your 'subtitle
  text' taken to the next level".

  NO PILLS. The focused pill's halo, wash and hairline are RETIRED, in every state, including a spin
  where all five sections are on show. The distance veils behind the unfocused seats are retired with
  them — a black stadium behind a seat is a pill by another name. `skin.pillBedAlpha()` is no longer
  consulted by the bar.

  THE BANNERS. Each control is a TITLED PLATE with THREE NESTED RULES — black, house green, black —
  cut with the house chamfer (never a stadium). Focused: the middle rule is the house emerald and the
  type is `focusTypeInk`. Unfocused: the middle rule turns black to match the other two and the type is
  `idleTypeInk`. A banner is a title card: a NAME, and under it either the VALUE in the same face or a
  SUBTITLE.

    seat 0   MULTIPLY / the multiplier / THE BET
    seat 2   SPIN | STOP / THE DEEP | THE FALL     (the hero)
    seat 4   LINES / the count / IN PLAY

  The X is renamed MULTIPLY. The hero keeps a dim emerald in its middle rule at rest — it is the one
  control the hand is meant to want to touch — and its subtitle changes with the press: THE DEEP while
  SPIN, THE FALL while STOP. The two mark seats carry no banner at all: their logos are their word.

  THE MARKS ARE FAINTER: 0.78 in an unfocused seat, 1.0 in the seat the CFC stands on — "it just looks
  more mythical the more transparent". The CFC card's own mark follows: 0.17 of full ink.

  THE MESSAGE LINE above the machine may go entirely if it reads over a skin's art (his call, not yet
  made): "forget the text up top 'that may get removed if it shows over the top of the skins'".

## AMENDMENT — 2026-12-14 (second of the day): the banners are retired. One line, and permanent balls.

  "keep the balls there ALL THE TIME & have the movement 'hypnotising' & all the time moving at the same
  perfectly timed movement!! & only the 3 places change pills 1,3&5 change to the logo while spinning
  ... the finish wiggle should be the best wiggle 'not too much' but it signals the end of the SPIN, so
  a little extra for the last pill of logos ... there should be no tint on the end pills 'it looks
  silly' & the small text under & over Granny has NO HOPE of seeing ... on 1 line 'eg: 50 Times -> Spin
  <- Lines 15' ... & no pills borders on any pills if in focus or not >> the only change should be the
  color of the text ... the 3 borders around 'every individual letter' might be able to be done".

  THE BANNERS OF THE PREVIOUS AMENDMENT ARE RETIRED — the plates, the subtitles and the three nested
  rules around the plate are gone. What survives is the idea one level down: the three rules now trace
  EVERY LETTER of the type, black / house green / black, and the middle one is lit only on the CFC. The
  fill is the ink. THAT is the whole of the focus treatment: no plate, no tint, no border, no pill —
  only the colour of the text changes.

  ONE LINE PER SHOW PILL: "50 Times" / "SPIN" | "STOP" / "Lines 15", one size (1.45 x the bar's text
  size), one baseline, centred in its own seat. The number lives inside the phrase; there is no
  separate readout and no small type anywhere.

  THE BALLS ARE PERMANENT. The two ball sections breathe on every frame of the machine's life — idle,
  spin, ceremony, broke — and every row in the bar shares one slide and one breath (the per-section
  phase offset is deleted), so the whole bar pulses as one object. The tempo is 1.0 for ever: no
  wind-up, no swell, no jackpot hurry.

  THE THREE SHOW PILLS CHANGE: text at rest, LOGOS while the reels turn. The last logo's landing is the
  end of the spin, so its wiggle is the FINISH WIGGLE — the same 44 ms ladder, two rungs longer and
  four degrees wider (-22, +22, -14, +14, -7, +7, 0) — and it runs on the ceremony's own clock, because
  the ceremony used to clamp the reel clock and that wiggle never played at all.

## AMENDMENT — 2026-12-14 (third): the focused pill returns, the balls learn to breathe.

  "i think actually want the focused Pill back with its border & background BUT not like we have done it
  before >>>> -> the same shading as you have over the length of the focused pill -> so cut perfectly
  down the center & strecth that same gradient for the length of a standard pill in the unfocused text
  color & have the text in the focused text color on top & still unfocused for all unfocused text
  ... the balls 'one needs to be the exact oposite of the other' ... if they go out & in to the center
  the same time ... when nothing is spinning on the machine they should stop moving 'maybe stop & start
  on the middle' ... they pause for a couple seconds or so & then go through the whole set of motions
  once only & pause again ... change SPIN -> 'Spin' ... the logos ... make them about 65% opacity".

  1. THE CFC'S PILL IS BACK, and it is the ONLY pill on the bar: one hairline edge (the house green, or
     the theme's `paint.stroke`) and one BED that is a single gradient cut at the centre and stretched
     the width of the seat, painted in the UNFOCUSED ink — a pool of the idle type's own colour fading
     to nothing at both ends. The type on top is the focused ink. Unfocused seats still paint nothing.

  2. THE TWO BALL ROWS ARE MIRRORS: one slide drives both, the second reads it from the far end
     (`mirrorSlide`). They travel toward the centre together and out together, and they are centred at
     the same instant. Never side by side again.

  3. THE BALLS REST WHEN THE MACHINE DOES: turning while a spin or a ceremony is running; at rest an
     idle clock holds them CENTRED (the two outer slots dark) for 2.6 s, runs ONE full excursion — out,
     back through the middle, to the other end, home — in 2.6 s, and holds again.

  4. THE WORD IS "Spin" / "Stop" — capital then lower case, to sit with "4 Times" and "Lines 15".

  5. THE MARKS ARE 0.65 OPACITY, flat, everywhere. No lift under the CFC.

## AMENDMENT — 2026-12-14 (fourth): colours, the border law, and the hero frame.

  "that shading will work on different shaped pills 'which i think we set at square, rounded or chamfered'
  only ... NOW the colors we should fix now & take the exact measurement of the text size we are using now
  '& remove the pillsBar border' ... & the border around the focused pill should be the same unfocused
  color as the shading behind the focused text 'unfocused text color' & the green that comes from the
  house border color can go to black ... the ball movements >>> it seems like it skips out to start BUT
  i think the solution is to only have them appear to be moving 'from the center out' & when stopped 'they
  stop' ... the logos ... they need to be about 65% opacity max & maybe as low as 45% ... make the
  background of the cards transparent too 'just the text at full opacity' ... the same border around the
  hero tile in the libraries, we put around the 'No Win & Bet' banners around the CFC'd card ... maybe do
  it around the whole machine for winners ceremony".

  1. SHAPES: the focus bed is drawn on `paint.pill_shape` — stadium (rounded), chamfer, square. Those
     three are the whole catalogue: a design picks one and the bar's pills, the bar's frame and the hero
     frame all wear it. The bed is one symmetric gradient in the UNFOCUSED ink, cut at the centre and
     stretched the length of the seat; its hairline is the SAME ink (the house green is gone from it).

  2. THE BAR HAS NO FRAME. The house's green stadium outline is deleted — `paint.stroke` is the only way
     a frame exists on the bar, and only a theme that asks for one gets one. The bed is the bar.

  3. TEXT, MEASURED: one size for all three phrases — 1.45 x `bar.text_size`, which on the 1920x1080
     glass is a 50.75 px em, cap height measured at 30 px. One line, one baseline, no readouts.

  4. THE BALLS: they leave the CENTRE and come home (`balls.centreSlide`) — zero velocity at both ends,
     so a spin starts with a push and never a skip. Idle: frozen, centred, outer two slots dark, no
     breath. The idle two-beat of the previous amendment is deleted: he looked at it instead of the game.

  5. THE MARKS: `kcontrols.mark_alpha = 0.45`, one number for every emblem on the bar. (At 0.65 the
     emblem's best green still landed on 115/255 over the bar's bed, which is why "there is no
     transparency" — measured, then lowered.)

  6. THE CARDS ARE TRANSPARENT: `render.card_bed = false`. No wash, no gradient — the glyph, its halo and
     its name stand on the machine's own dark at full weight.

  7. THE HERO BORDER (`kcontrols.paintHeroBorder`): two hairlines in the UNFOCUSED ink — the outer edge
     and an inner echo five px in — on the pill's chosen shape. It lives in two places: around the CFC'd
     card whenever the machine is not spinning (faded in with the banner's own ink, so BET and NO WIN
     bring it in together and it stays until a spin takes the glass), and during a win ceremony around
     the whole machine, ten px clear of the reel window so it can never fight a skin's own frame.

## AMENDMENT — 2026-12-14 (fifth): THE RING IS BALLS. One plate, no frames, and a body on every reel.

  "make the border balls 'like the moveing border i did in media libary' so they stand out more & dont
  interfear with the skins >>> so the balls go around ALL the cards for the win ceramony if we can make
  that work & the balls 'border' should be just inside the outer cards darker tint >>> for the info cards
  - 'No Win & Bet price' - a border of balls around the CFC'd card >>> & when a card is pressed to spin
  'it disappears'"

  "the hero border is a moving border of your balls 'not a line border' ... the ONLY border left should be
  the moving border around the tinted card of the 'Bet & No Win' info ... i told you to REMOVE the border
  & keep the focused pills border just not the bars border ... you left the pillsBar border when is the
  'Times pill' the other pills dont show the border ... any border on the bar or pills needs to be removed"

  "make the grid darker & one colour for the winning cerimony 'the dance' ... maybe that should be no
  $win line ... the cards have nothing visable when at full speed ... for a second or 2 'there is nothing
  showing on the machine' & it would be good to see some thing at all times ... can we slow the speed
  untill theres no blinks or is that going to reduce the speed and play style. GSI"

  1. THE HERO BORDER IS RETIRED; THE RING IS BALLS. `paintHeroBorder` (two hairlines) is deleted. The
     replacement is `kcontrols.paintHeroBalls`: the media Library's marquee, ported whole — one lap every
     five seconds, a pitch floor of 18 px at 1.0 scale, fill 0.44 of the pitch, two pulse heads half a lap
     apart, each ball the house's own sphere with its socket and its specular. It walks the pill's chosen
     shape (stadium / chamfer / square) as a perimeter and wraps on the arc length, so a corner is a
     corner and not a slowing-down. The FLOOR IS 0.55, not the Library's 0.34: the Library's bulbs sit on
     a lit card with a backing frame line, ours sits on the dark plate with no line at all, and at 0.34 the
     ring read as dents in the card rather than balls on it. Size, speed and motion are the Library's.

  2. WHERE IT LIVES. (a) At rest: the ring hugs the CFC'd card — NO WIN, the BET price, and the whole wait
     for a press — nine px inside the card's own edge, fading with the banner's stage alpha so it arrives
     and leaves with the words. (b) A WIN CEREMONY: the ring hugs ALL FIFTEEN cards for the WHOLE ceremony,
     nine px inside the grid, so a skin can come right up to the cards' edge and make its own border on the
     info and pills bars without the ring ever crossing it. (c) A SPIN: neither. The press takes the glass.

  3. ONE PLATE, FOR THE WHOLE CEREMONY. The per-card dance is retired. Every card the plate touches is one
     colour (0.86) from the first frame of the ceremony to the last, so the lines read the same on every
     card and the ring is the only thing moving. The ceremony tint itself is default-OFF (0.0): a skin owns
     it, and until a skin asks there is no plate at all — the cards' own dark is the plate.

  4. NO FRAME ON A WIN. The gold win frame and its 16% interior wash are deleted ("maybe that should be no
     $win line"), and the lines overlay no longer draws at rest. A winner is read from the winner's own ink.

  5. THE BEDS ARE OPT-IN. `bar_bed`, `pool_bed` and `jp_bed` all default to 0, the jackpot pill's fill and
     its frame are gone, and the bar's frame is black: THE BED IS THE BAR. Every one is still a theme key,
     so a design adds a plate back where it wants one. Bars, info bars and the machine itself are holes cut
     in the glass by default.

  6. THE FOCUS BED LIVES ON A PILL, NEVER ON A READOUT — and it is painted BEFORE the empty-label
     `continue`. A readout's seat is the whole end of the bar, so a bed drawn there reads as a FRAME AROUND
     THE BAR; the fifth ruling of 2026-12-10 already says whose pill a readout's focus wears (its pair's),
     so the bed goes to `bar.pillSeat()` and the readout only ever changes ink. A section seat (the balls'
     pill) has no word of its own, so a bed drawn after the `labels[i].len == 0` skip never appeared at all:
     the bed belongs to the SEAT, not to the seat's text.

  7. ALWAYS A BODY ON THE REEL. `drawSymbol` returns before drawing anything unless `show_text` and
     alpha >= 0.5 — a gate that was harmless while a card wash carried the low-alpha frames and became a
     blank machine the moment `card_bed` went false (measured: a flat 64.9 mean across all five reels for
     the whole cruise — "nothing showing"). At speed the GLYPH is the card: three overlapping copies per
     visible row, the middle one at full weight and stretched by the blur, the two outside it at the gate's
     floor. The SPEED is not touched: slowing the reels would have hidden a draw gate, not fixed a pace.

  8. PROOF. `frame-times.png` joins the harness (ten frames), because a readout's focus is a state that
     only exists when the bar walks and no other frame can show it. Presence is measured, not eyeballed: the
     seat means move to the pill and only the pill (seat 1 from 63.2 to 76.0 on the Times frame, seat 3 to
     76.0 on the LINES frame, seat 2 at 70.7 on SPIN's), and every column of the window is sampled across a
     cruise to prove no reel is ever flat.

## AMENDMENT — 2026-12-14 (sixth): THE RING IS CHAMFERED, AND THE REEL IS A REEL.

  "ok lets chamfer the corners 'so each ball a tiny bit smaller' & the corner ball cuts the corner & keep them
  moving all the time 'as that is the main focus point' & unlike the bottom bar 'it should be stealing the
  focus' so the balls a little smaller an have 1 ball each corner 'on a 45 degree angle'"

  "&&& the spining of the cards now looks horrible 'what options do we have???' before 'we couldnt see anything
  & now it doubles over itself in parts & just looks messy ... but before was WAY better than it is now' any
  ideas on how to make it look clean but still showing something moving 'ideally the full logos/cardArt can be
  seen but looks mesmorising' & not like a mess on screen ... the speed looked good with the backgrounds seen
  while moving BUT the actual cards we want to present is transparent backgrounds & crystal clear
  logo/cardArt moving 'to the human eye, just as a real slot maching appears'"

  1. THE RING WALKS A CHAMFERED RECT. `kcontrols.hero_cham = 22 * scale`. Four 45-degree cuts, in both
     homes — the CFC'd card and the fifteen-card ceremony — because a card's ring is the card's shape, and
     the card is chamfered. The walk never touches a corner vertex: the straight runs start at the cut
     (`off = cut`, not the corner radius, which is zero for a chamfer) and the diagonals are walked.

  2. ONE BALL PER CORNER, ON ITS 45. Each cut's midpoint carries a ball at 1.35 x the walk's radius,
     breathing on the five-second lap so it is the stillest bright thing on the glass. It is the
     punctuation of the frame and it OWNS its corner: the walk steps around the corner ball's disc
     (`1.35r + 0.6r`) so no ghost ball can ever double up in the notch. The ring is the focus point —
     it is never off, it never rests, and it is the loudest thing the engine draws.

  3. THE BALLS ARE SMALLER: `hero_fill` 0.44 -> 0.36. Same pitch, same count, same lap: at 0.44 on a dark
     plate with no frame line the ring read as beads welded to the edge; at 0.36 it reads as balls AROUND
     the tile.

  4. THE REEL IS A REEL, NOT A SMEAR. Three stretched ghost copies were a FAKE blur — they doubled the
     glyph instead of moving it, and with the cards transparent there was nothing to hide the doubling in.
     The vendor's motion already carries the speed: one pitch per 68 ms is 57 px per 60 Hz frame, so a
     symbol crosses a cell in four frames and the EYE does the blurring, exactly as a physical reel does.
     So: one crisp copy per strip row at its true position, full weight, no stretch, no ghosts, no
     desaturation. Transparency is not a handicap here; it is what makes the art readable at speed.

  5. THE NAME IS AN AFFORDANCE, NOT ART. `drawSymbol` takes `show_name`; at speed it is false. A small
     name under a large glyph reads as a duplicate symbol — "T" plus "T" — which is the mess he saw. The
     name belongs to a settled card, so it returns the frame the reel stops.

  6. PROOF, AND THREE REAL BUGS FOUND BY IT. (a) The chamfer argument was passed into `corner` and `ch`
     stayed 0.0 — a positional slip that made the whole cut silently absent; proved by printing the value
     the painter actually RECEIVED, not by looking at pixels. (b) `heroPoint`'s bottom-left diagonal ran
     from (x+c, y+h-c) to the raw corner instead of (x+c, y+h) -> (x, y+h-c), a Z-kink in one corner.
     (c) The straight runs began at the raw corner, not at the cut. All three are now covered by a test
     that walks 480 points of a chamfered ring and asserts every one lies on an edge or on a cut.

## AMENDMENT — 2026-12-14 (seventh): THE GAPS ARE EVEN, ALL ROUND, OR THE RING IS A MISTAKE.

  "there is weird gaps on the corners & it make it look off. match all the gaps on either side of the corner
  balls 'the bigger ball in the corners actually looks good BUT the different gaps look really bad >>> so
  just ensure they are perfectly even gaps all round"

  1. A SPAN, NOT A SAMPLING. The chamfered ring is laid out span by span: the four corner balls are PINNED
     on their cuts, and each straight edge between two of them carries a whole number of walk balls at ONE
     edge gap. Sampling the whole perimeter and skipping near the corners (the first attempt) left a hole
     whose size depended on where the skip landed — the "weird gaps" exactly.

  2. THE GAP IS MEASURED ON THE CHORD. The corner ball sits half a cut IN from the edge, so arc length and
     what the eye reads are not the same thing: an arc-even ring leaves every corner gap about a pixel
     short. A span is therefore solved as `S = 2*dx + n*(2r + g)` with `dx = sqrt((big + r + g)^2 - mid^2)`,
     which puts the first and last walk balls exactly one WALK GAP from their corner ball, edge to edge.
     Bisection on `g` (the residual is monotone in it); no fixed-point iteration, which diverged on a squat
     span and clamped to a quarter-radius gap — a visible hole again.

  3. ONE RING, NOT TWO. Both spans are solved together; the (n_h, n_v) pair that brings the horizontal and
     vertical gaps closest to each other wins. A rect's two arc lengths differ, and the ball count is whole,
     so the remainder has nowhere to go: the gaps agree to a fraction of a pixel, which reads even.

  4. SIZE IS NOT ANIMATION. Corner balls keep a FIXED 1.35 x radius and breathe in LIGHT only. A breathing
     radius opened and shut the gaps either side of each corner twice a lap, which is a gap that moves —
     worse than a gap that is merely different.

  5. THE PROOF. `the corner gaps ARE the walk gaps, solved on the chord the eye reads`: for the card at 1x
     and 1.5x, the fifteen-card ceremony, and two extreme rects, each span closes exactly on its corner
     ball, the corner-to-neighbour chord is exactly `big + r + g`, the two directions agree within a
     fraction of a pixel, and the corner ball is the bigger one. Measured on the glass: the top edge reads
     10 balls at exactly 18 px pitch, and both corners show a single big ball on the 45 with no hole.

## THE BUTTON HANDS BACK ASAP (Barticus, 2026-12-17) — LOCKED

  "our cerimonies are WAY TOO QUICK, NOT the 'no win' cerimony BUT the looser cerimony holds the button
  & i think we need to stop it doing that, so the button snaps back after the spin has finished when
  looser BUT on the winners cerimony -> the Button should say 'Cancel' NOT 'STOP' as stop seems too harsh
  ... ATM it some times needs a double or tripple press to spin again as it hasn't released back to
  spin'able again ... SO basically while the spin in on 'can not trigger' BUT ASAP the last card lands,
  the SPIN should be ready to go again ASAP"

Four rules, and the reasons they exist:

1. **THE SPIN VERB IS THE BUTTON, NOT THE SEAT.** `.verb .spin` used to be refused unless the CFC focus
   sat on the SPIN seat — so one press after a walk, a bet change or a lines change was thrown away, and
   the player pressed twice. The focus routes ↑/↓ to a pill (`pressBetAt`); it has no business refusing
   SPIN. `pressSpinAt` no longer looks at the seat.
2. **A LOSS NEVER OWNS THE PILL.** During a loss the pill reads SPIN and the press SPINS, in the same
   frame: the NO WIN banner keeps its turn on the glass, but it is a caption, not a gate.
   `completePresentation` is called and the press carries straight on into the next spin.
   (The loss ceremony used to call `fastForward` — the press ended the ceremony and did nothing else.)
3. **A WIN'S WORD IS CANCEL.** Same act as the old STOP, kinder word: the press ends the celebration and
   the pill is SPIN again. The ButtonState enum is `spin, stop, cancel, spinning`, and `render` prints
   CANCEL from the state, never from the phase.
4. **EVERY ENDING HANDS BACK BY ITSELF.** The last 130 ms of any ceremony (`ttb_ms`) is already SPIN,
   and `completePresentation` lands on `.idle` — so a ceremony that is simply left alone also returns a
   spinnable pill. The only states that may refuse a press are: mid-spin (irrevocable), the info panel
   (modal), and broke (no credits).

**A press is never silently wasted outside those three states.** If a new gate is added, it needs a
reason in this file, and a test that fails when it eats one.
