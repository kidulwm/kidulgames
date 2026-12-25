# KGCONTROLS — the Kidulizing of the pokies bar (LOCKED 2026-12-09, Barticus)

  His words, the whole brief in one breath:

    "put a similar 'bar at the bottom CFC'd with some options in slot1 or slot2 of the
    'pills bar placement' for the 'Kcontrols in the media Player' & how its scrolls >>>
    we do the same for the games >>> so a banner above 'the games logo' & the selections
    CFC'd with the options 'landing each time on the "SPIN" button in focus -> so the
    middle remote button tap spins it again ASAP' >>> each time the CFC'd 'KGcontrols'
    come up where & how the Kcontrols for the media does >>>> in house colors OR users
    theme colors throughout >>>> with gsi"

  And the reference on the glass: the Egypt SLOT UI stock layout — banner over the reels,
  5x3, and a bottom bar of three option pills, a SPIN standing proud in the middle, and
  Lines / Balance / Bet readouts to the right.

  WHAT WE TAKE FROM THAT LAYOUT, AND WHAT WE DO NOT:

    take    the SHAPE: banner above the logo, glass in the middle, controls below
    take    SPIN as the CENTRE and the biggest thing on the bar
    take    the meter pills that carry a stepper inside them (Lines - 12 +)
    refuse  Gamble, Autoplay, and Buy — CONTROLS.md already bans them, and the reference
            is a licensed skin, not a law
    refuse  gold, scarabs and bevels — the ink is the pack's, and geometry is brand-locked

## 1. IT IS KCONTROLS, RENAMED. NOT A NEW BAR.

  "the kmedia controls & the blueprint for the games controls". The blueprint is not a
  description, it is code with his measurements in the comments, and every number below
  is copied from kmedia/src/player/Player.zig rather than remembered:

    BAR_H       80.0    "house TRACK HEIGHT — one number, every bar"
    PILL_W     280.0    the pill's width, every bar, every app
    slotPitch   96.0    BAR_H + ROLLER_GAP (80 face + 16)
    ROLLER_GAP  16.0    "the roller's own gap — NOT the house gap"
    SLOT_MINOR_H 75.0   BAR_H * 0.9375 — the neighbours do not eat the strip
    BAR_GAP     56.0    the Goldilocks gap
    BAR_BTN     56.0    ROUND = interactive

  The CFC'd bar is ALWAYS SLOT 1 — the bar's own seat, "exactly where the house bar sits
  on Home", and the footprint never changes: bars scroll through the aperture, the bed
  does not. KGcontrols takes that seat, unchanged. Slot 0 and slot 2 are the roller's
  neighbours (0.9375 of the face) and are not ours to fill.

## 2. THE BED IS KCONTROLS' BED, TO THE NUMBER

  The slab is 93% black — the pack's own bed, `pillsbar_bg` at `pillsbar_bg_alpha`,
  full width, a rectangle with the chamfer living on the bars themselves and never on
  the bed. kmedia's comment: "the bed is a full-width rectangle, the chamfer lives on the
  bars themselves", and "It was its own colour; now it is not" — the same word applies
  here before anyone has a chance to give the game its own colour.

  The bed overshoots the roller (`BED_PAD`) so the banner has headroom above it. In the
  game the banner IS the thing that lives in that headroom (§4).

## 3. WHAT IS ON THE BAR — five pills, SPIN in the middle

    slot 1, centred on x = 960, five pills, SPIN dead centre:

        [ SOUNDS ]   [ PRICE ]   [ SPIN ]   [ RUNGS ]   [ FIFTH ]

  AMENDED 2026-12-09, HIS SECOND RULING ("my bad, I think 5 is better"): the bar goes back to five,
  and the middle three are the transaction — the stake is PRICE × RUNGS (STAKE.md §1), so the two
  variables sit one press either side of the button and SPIN is dead centre at idx 2 of 0..4. The
  ends are the performance: SOUNDS at the far left, and the fifth seat argued below.

  THE FIFTH PILL — ASKED, ARGUED, AND RECOMMENDED (pending his word)

    HE ASKED: "on the far sides you had Mute->Sounds & what is the best pill for the other side??
    Should it be a Quit pill or we already have the Quit button on the remote? SO Info? & what info
    does it actually need/want? we dont really want to play with settings do we?"

    QUIT — NO, emphatically. The ↖ corner already IS quit/retreat, the same corner in every KSD app
    (REMOTE §1). Worse: a Quit pill on a five-pill bar sits one press from SPIN, and on a touch bar
    that is a mis-touch that ends a session in the middle of a win. Never put an exit where a hand
    lands.
    INFO — NO, because it is a THIRD DOOR TO THE SAME ROOM: the ↗ corner is INFO, the left peek is
    the tables, and a pill would open that page a second way. What a paytable actually needs to say is
    small and fixed (see §4.2), and none of it is wanted often enough to hold a permanent seat.
    SETTINGS — NO, and his instinct is right for a better reason than he gave: a setting is where a
    machine hides what it will not put on the glass. THE MACHINE HAS NO SETTINGS PAGE. Anything it
    genuinely needs is a KNOB ON ITS BAR (sound, speed); accessibility — reduced motion, contrast,
    type size — belongs to the SHELL's one settings page and applies to everything, because an
    accessibility setting you can only find inside a slot machine is one nobody with a disability
    will find.
    HISTORY — genuinely useful and nearly free (every spin emits a signed slip, CORRECT-WEIGHT §5),
    but it is a PAGE, not a state: it belongs as a tab of the ↗ INFO page, not a permanent pill.
    AUTOPLAY — NO. The reveal IS the product: five landings you can hear and watch, then the number.
    Autoplay turns the machine into a video and hides the number, the exact opposite of THE FIGURE.
    BET MAX — NO. It is the anti-figure: one press that moves value, making the stake something you
    did not dial. Our own law forbids a single press moving value (REMOTE G6).

    SO: SETTINGS — HIS RULING, and SPEED IS DEAD BY HIS OWN REASON: "the speed was silky smooth so in
    no way alter the spin speed". The reveal's pace is a measured constant, not a knob (DAY.md §1), so
    the seat goes to SETTINGS and SETTINGS holds exactly ONE object: TODAY'S PLAN — the allowance, the
    interval, background play, and the notice (DAY.md §2).

    THAT IS NOT A DRAWER, AND THE OLD PRINCIPLE SURVIVES IN AMENDED FORM: one settings surface, one
    object in it, and nothing inside it that is not visible on the glass. No per-game config, no hidden
    switch, no "advanced" anything. A person who opens SETTINGS is planning a day, not configuring a
    program.

    The fifth pill is therefore decidable: SETTINGS. SPEED, HISTORY, INFO, QUIT and a settings DRAWER
    are all refused above, each for its own reason.

  WHY SPIN IS THE MIDDLE OF BOTH BAR AND RING: it is the middle of the glass and the middle of the
  remote. Focus lands on it every time the bar arrives, so the middle remote button is "spin that
  again" with no walking, no aiming, no counting presses. "so the middle remote button tap spins it
  again ASAP". That is the whole gesture: the bar comes up, SPIN is already lit, press the middle
  button, done.

  THE VARIABLES LIVE INSIDE THEIR PILLS AND THE PILL KEEPS FOCUS: ↑/↓ walk BET's eight denominations,
  ↑/↓ walk SOUNDS' volume rungs, and the pill never gives up the CFC to do it. His words verbatim —
  "up or down moves that variable while staying on the same pill on the mainPillsBar" — and they
  delete a level of navigation: there is no stepper surface to enter, nothing to commit and nothing
  to cancel, because THE VALUE IS LIVE THE MOMENT IT IS SHOWN.

  BALANCE and WIN ARE NOT ON THE BAR. They go in the banner (§4). The bar is for things
  a hand touches; meters on a bar are how a bar grows past five pills and stops being a
  bar. The reference puts Balance on the bar because it has no banner worth the name; we
  have one.

  The eight denomination pills that CONTROLS.md listed are SUPERSEDED and were never buildable at
  280 px each (8 x 280 = 2240 > 1920). They live as eight RUNGS inside the BET pill, and the pill's
  number is mirrored in THE FIGURE above SPIN (§4.1) — one value, two renderings, one frame.

### 4.0b THE BALANCE — the one number that is always true

  HE ASKED: "do we have a 'how many coins the user has to spend' showing anywhere yet? because I think
  that is one of the most important things to show, the live tokens, so every spin auto updates the
  users tokens and displays them. Where at the moment? it should be on the left or right of the screen
  at the bottom somewhere, with all the focus on the next Spin."

  WHERE IT WAS: in the banner, at the top (this file, §4). THAT WAS WRONG AND IT IS AMENDED. The banner
  is what you read while idling; the balance is what you check at the moment of spending, and at that
  moment the eye is at the bar and the hand is on the middle button. A number you must look up is a
  number you can be wrong about.

  WHERE IT GOES: at the BOTTOM LEFT of the glass, level with the bar's baseline, OUTSIDE the pill
  track — not on the bar, not in it, not a pill, never focusable, never behind a menu. Credits on the
  left because money comes in on the left; the bar's own left end is SOUNDS and there is clear glass
  between them.

    AND IT COMES OUT OF THE BANNER. ONE NUMBER, ONE HOME. The banner keeps WIN and the pools
    (MINI · MAXI · GRAND) — the things you watch while idling — and stops reporting credits, because
    two renderings of the balance is two chances to disagree.

  HOW IT MOVES, which is the part that must not be a tween:

    THE STAKE LEAVES AT THE PRESS, in the same frame SPIN is pressed. Not at the settle, not at the
    clear: the money is committed the instant the button is.
    THE AWARD ARRIVES AT CLEAR, when the result is proven (CORRECT-WEIGHT §2). A pending win does not
    fund the next spin — unproven money is not money — so the number shown is always money that can
    actually be spent.
    ANY ANIMATION IS A RENDERING OF A FIGURE ALREADY BANKED. The count-up may climb the balance for the
    pleasure of it, but the banked value is final at clear and PLAY ON snaps every counter to it. A
    counter still climbing when the money is already there is a counter lying at its leisure.

  AND IT IS LEGIBLE WITHOUT BEING LOOKED FOR: at 1080p and three metres, at least 40 px caps, house
  type, right-aligned to its own left edge so the digits never jitter, with the wallet's coin glyph. It
  is the SECOND-LARGEST number on the glass — smaller than THE FIGURE only, because the stake outranks
  the balance: nothing you are about to spend may look smaller than what you are reading.

  AND IT IS NAMED, AND IT MOVES WHEN IT CHANGES: the readout carries a coin glyph and the word WALLET,
  in the calm ink at 60-70% of THE FIGURE's cap height, and a spin produces a brief DELTA — the amount
  that just left, or just arrived — beside it for about a second, then gone. That is the "every spin
  auto updates the user's tokens" made visible without a lie: the banked number is instantaneous and
  final; the delta is the movement, not a tween of the total (STAKE and CORRECT-WEIGHT own the truth of
  the figure, this paragraph owns the telling of it).

  THE PEEKS CARRY THE DETAIL, THE GLANCE IS ALWAYS ON. He offered "maybe in the peeks" — a peek is
  SUMMONED and hidden, so a wallet that lives only in a peek is a wallet you have to search for, which
  is the thing he rules out ("a glance away & not a search"). So: never behind a summon, and the RIGHT
  PEEK holds the detail a glance cannot — today's plan, the allowance, the unspent remainder and the
  day's net (DAY.md §3), next to the pools it already carries.

  BLIND, AND THIS CLOSES AN OPEN QUESTION: the balance is mirrored in braille continuously, announced
  on every change, and read in full from the ↗ INFO page and the right peek. That answers REMOTE §3's open item — how a
  blind player asks for the figures — without needing a key at all, so that question is CLOSED rather
  than pending.

### 4.1 THE FIGURE — the amount, at the point of spending

  His ruling: "the amount of coins they are just about to bet MUST be front & center so nobody can
  say 'i didnt know i was betting that much' — JUST ABOVE THE SPIN BUTTON, under or in the middle of
  the game title."

  AMENDED 2026-12-09 (his second ruling, which settles the one thing the first left ambiguous): "the
  betting amount the next Spin will take should be front and center & just above the bar ... loud &
  clear so no confusion for old Granny". SO IT SITS IMMEDIATELY ABOVE THE BAR — a band whose bottom
  edge is a fixed gap above the bar's top edge, centred on SPIN's x, in the same column as the button
  it describes. NOT up under the title: the title is a banner at the top of the glass and the stake is
  a number at the bottom of the glass, and they never compete for the same look.

  So THE FIGURE is its own element: one number, directly above the bar, directly above SPIN. It is the
  stake of the NEXT press, and it is the largest number on the glass except a win.

    IT IS LABELLED WITH WHAT IT DOES, not with what it is. The label is a two-word verb phrase in
    small caps above the number — "NEXT SPIN" — because "bet" and "stake" and "credits" are all nouns a
    person can mistake for the wallet, and "NEXT SPIN" cannot be mistaken for anything but the press.

    IT IS THE STAKE, NOT THE PRICE — the product, not a factor (STAKE.md §5) — and it shows the
    multiplication above the total: "243 x 1,000" small, "243,000" large. With two variables a single
    number cannot be verified by the person spending it, and a number that cannot be verified is a
    number somebody will argue about.
    IT IS NEVER SMALLER than the balance or the win in the banner. The number you are about to spend
    outranks the number you are reading.
    IT WEARS THE CFC WHEN BET HOLDS FOCUS — same token, same hairline, same 0.30 fill as any pill, so
    the biggest thing on the glass is also the thing the arrow keys are moving. His "focused CFC'd &
    unmistakeable".
    IT NEVER LIES BY ANIMATION. Pill and figure are one value rendered twice, updated in the same
    frame. No tween in which the pill says 50 and the figure says 200.
    IT IS LEGIBLE AT THREE METRES at 1080p: cap height at least 48 px, one weight heavier than the
    banner's numbers.
    IT SHOWS ITS UNIT ONCE, with the same coin glyph the wallet uses — a figure without a unit is a
    number, and a number is what people misread.
    AND THE TEST: hand a screenshot to someone who has never played and ask "what will this press
    cost?". If they hesitate, the figure has failed, however handsome it is.

### 4.1b THE THREE SEPARATIONS — the stake and the wallet may never be confusable

  He named the danger himself: two large numbers near each other are how an old woman bets her week.
  "the actual cost of the next press on the Spin button should be loud & clear so no confusion for old
  Granny." So the stake and the wallet are separated three ways, and any one of the three alone would
  be enough — all three together are the point.

    1. POSITION. The stake is CENTRED on SPIN, immediately above the bar. The wallet is at the BOTTOM
       LEFT, outside the bar's track. They are never stacked in the same column and never adjacent.
       Refused for exactly this reason: "up at the bottom centred in the bottom border" — that puts the
       wallet directly beneath the stake, in the same column, two big numbers one above the other, which
       is the confusion itself wearing a tidy layout.
    2. LABEL AND GRAMMAR. The stake is a verb phrase about the press ("NEXT SPIN"). The wallet is a
       noun about possession ("WALLET", or the house's own word for it). A person who reads only the
       label still knows which is which.
    3. INK AND SIZE. The stake wears the figure's ink and is the largest number except a win. The
       wallet wears the CALM ink — never the same token, never a neighbour of the figure's — at 60-70%
       of the figure's cap height. Same unit glyph, different weight: they are the same substance in
       two roles, and the roles are visible at a glance.

  AND THE ACCEPTANCE TEST FOR THE PAIR, which is harsher than the one for the figure alone: crop both
  numbers out of a screenshot, show them side by side without the screen, and ask which one the next
  press would spend. A wrong answer, or a hesitation, fails the layout.

## 4. THE BANNER — above the logo, and it is where the meters live

  "a banner above 'the games logo'". One band, the full width of the bed, sitting in the
  headroom the slab already reserves, above the logo and the reels.

  It carries: the game's name, WIN, the pools (MINI · MAXI · GRAND) and the feature state (free games
  left, and the connection rung in words when it is not the base rung). Readouts only — nothing on the
  banner is pressable, and NOT the balance: the balance left the banner on 2026-12-09 and lives at the
  bottom-left of the glass beside the bar, where the hand is (§4.0b). One number, one home. The ink is §5's, the type is the pack's, and the banner's band
  starts at the bed's top edge, which is exactly how kmedia's fanArt band gets its
  headroom for free.

## 5. THE INK — the pack, which is either the house colours or the player's

  "in house colors OR users theme colors throughout". One reader, one file, no private
  colours anywhere in the game — the same nine keys and the same chain as every bar in
  the house (`$HOME/.config/kidulwm/theme.toml`, then `/etc/`, then `/usr/share/`):

    pillsbar_color        one ink: the bar frame AND the focused pill's hairline
    pill1..pill5_color    one ink per SLOT (1 focused, 2 calm, 3 danger: MUTE, 4, 5)
    pillsbar_bg + alpha   the bed — house #0A0A0B @ 0.93, the 93% slab
    pills_bg + alpha      a pill's own bed — transparent: a pill is a hole in the slab
    pills_fill + alpha    none | flat | slot — house: flat @ 0.30, on the focused pill only
    glow                  house pack only, clipped to the bar

  Slot inks are assigned by MEANING, not by position: the focused slot is the ink for
  "this is live", slot 2 is the calm ink for steppers, slot 3 is the danger ink and it is
  MUTE. A theme author who re-points slot 3 must know they are recolouring the mute.

## 6. WHEN IT ARRIVES, AND HOW — the same way Kcontrols do

  Two motions, both derived from the wall clock and both a ramp, never a toggle:

    ARRIVAL  the bar scrolls into slot 1 the way kmedia's roller turns — the aperture is
             fixed, the row moves through it. Nothing is ever painted at alpha 0, and no
             pill pops in on its own: the row enters as one object.
    RETREAT  during the spin the bar is not on the glass (CONTROLS-BAR.md §1). It leaves
             by the same ramp it came in on — no flash, no blink, 220 ms smoothstep, a
             400 ms dwell once fully in, and a re-spin mid-fade continues from the alpha
             already on the glass.

  FOCUS ON ARRIVAL: SPIN (pill 2), always. Not the last pill used. A re-spin is the most
  common act in the game by an order of magnitude, and the CFC must be standing where
  that act is.

## 7. THE MIDDLE BUTTON, AND THE REMOTE

  The bar is the CFC. ←/→ walk the five pills with hard stops at both ends, Enter presses
  the focused pill, ↑/↓ leave the bar. The remote's middle (OK) button presses whatever
  is focused — which, on arrival and after every spin, is SPIN. So a player who never
  touches anything but the middle button is playing at full speed, lawfully, with no
  aiming.

  During a spin there is no bar and therefore no focus: the middle button is the
  fast-forward (CONTROLS.md's second job of SPIN) and it stays a key, never a pill.

  AMENDED 2026-12-09 (Barticus, same day): the hard stops at both ends now have ONE NODE
  BEYOND them — the left peek past MUTE and the right peek past INFO — see THE-RING.md.
  ←/→ still walk the five pills with hard stops; the stop is now a hop, and ↑/↓ still
  leave the bar whenever no peek holds focus.

## 8. GSI

  Recorded verbatim: "with gsi". Reading, marked OPEN for his word: the sign-off rides
  the bar's right end in the frame ink, one word, small — present on every arrival, never
  animated, never separate from the group fade. If he meant the spoken sign-off and not a
  visible mark, the bar has one thing less and nothing else changes.

## 9. PROOF — the measurements this law is judged by

    a) slot 1's rect is byte-for-byte the rect kmedia's bar occupies at 1080 and at 4K
    b) BAR_H 80, PILL_W 280, slotPitch 96, bed alpha 0.93 — read from the pack at runtime,
       printed by the binary, not asserted in a comment
    c) focus lands on pill 2 (SPIN) on every arrival, including after a win and after a
       feature
    d) one middle-button press after a stop starts the next spin with zero other input
    e) the banner carries BALANCE and WIN and nothing on it is pressable
    f) the bar group's alpha ramps monotonically over >= 10 frames in and out
    g) re-pointing pillsbar_color in the theme file changes the bed and the frame with no
       rebuild (the FILE path, not just the ramp)

  This law does not decide the ladder's numbers. That is CONNECTIONS-AND-BET.md.
