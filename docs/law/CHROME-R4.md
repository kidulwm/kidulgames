# CHROME-R4 — THE MACHINE'S OWN TOP BAND (DRAFT, awaiting his verdict)

Status: RULED 2026-12-17 (his morning answers below). R4a, R4b, R4c and R4d are BUILT and on the glass.
R4e is specced and BLOCKED on one question about the bet's arithmetic — see the foot.

His words, whole:

  "So the chrome changes for a docket for tomorow is 'we drop the machines top down about 8px, just so it is
  under the tops of the moon & beacon --> then we "black movie edge the top BUT the bottom 1/3 is a bobs
  special shading turn fading out to transparent at the bottom of the black top edging --> Then we move the
  mega/mini/maxi back up to the top BUT the numbers can fill the black top edging & the names show on glass
  look balls "1 letter on each ball, so 4 black glass balls with the mini/maxi/mega on the balls & the tokes
  pot numbers can fill the black section with some padding BUT we loose maybe 10 px max of the top of the
  machine BUT gain the whole left side back for a sceen to show through -> SO the games name can move to the
  left side just under the temp & the whole space is free below for colors/sceens && on the right we move
  the my tokes up under the clock & the bet & calcs can be CFC'd & the space around can also be for designs
  of the sceens we make"

## R4a — THE MACHINE SITS UNDER THE PAIR (BUILT 2026-12-17)

  window_h 864 -> 855, so window_y 47 -> 56 (it is derived from the bar, and the bar does not move).
  Rows must stay whole: (855 - 24) / 3 = 277 exactly. Nine px, not eight, because eight is not divisible
  by three and "whole cells" is older law than this one. The frame's ink lands on 68, fourteen below the
  rails' first plate top (54) — "under the tops of the moon & beacon", by measure.
  Tested: the old "level with the moon" assertion (< 32 from the safe line) is now "at or below the pair's
  plates, within a hand's width" (safe.y + 30 .. safe.y + 34). 219 tests.

## R4b — THE BLACK MOVIE EDGE

  A black band across the machine's top, inside its frame, whole width, with the LOWER THIRD turning from
  black into a shading that fades to transparent at its bottom edge. It is a letterbox, not a panel: it has
  no border of its own (the machine's frame is the only border), and it never ends in a hard line — the
  fade is the bottom edge.

  Proposed measure (needs his eye): band top = the frame's inner edge (68 + 1), height 104, so the last
  35 px are the fade. Anything drawn in the band (pot values, name balls) sits in the top two thirds.

## R4c — THE POTS COME BACK TO THE TOP BAND

  MEGA, MINI, MAXI leave the left rail and stand in the black edge again:
    - the VALUES fill the black section, with padding (they are the glow; the band is their bed)
    - the NAMES are four black-glass balls per pot, ONE LETTER EACH: M-I-N-I, M-A-X-I, M-E-G-A
    - the balls are the same material as the corner discs and the bar's pills: bare body, no ink at rest,
      no outline unless focused (CHROME-R3 §19 applies unchanged)
    - the ~10 px cost to the machine is R4a. That is the whole price.

  Open (his eye): the arrangement of three pots in one band. My proposal — MEGA centred with its value
  above the four balls of its name; MINI left and MAXI right, each value to the inside of its own balls, so
  the band reads left-to-right as MINI | MEGA | MAXI with the big one in the middle. The old rail order was
  MEGA top, MAXI middle, MINI bottom; nothing in the band needs to honour that.

## R4d — THE LEFT COLUMN IS A SCENE WINDOW

  With the pots gone the left rail is free: the game's name moves to the LEFT side, just under the
  temperature widget, and everything below it is clear glass for the pack's own art and colour — the scenes
  we cut from the geometry dump. Nothing permanent in that column except the name.

## R4e — THE RIGHT COLUMN

  MY TOKES moves UP, under the clock. BET and the calcs become CFC'd (they join the walk, they are not
  furniture), and the space around them is scene art like the left column.

  Open (his eye): whether BET/calcs keep a seat on the bar (like Times/Lines) or take an info slot. My
  default: they take the bar's seats, because the bar already IS the CFC and a control that is CFC'd is a
  control the pointer can reach.

## QUESTIONS FOR HIM

  Q1  Four balls per name, one letter each — M-I-N-I / M-A-X-I / M-E-G-A — twelve balls in the band. Yes?
  Q2  The band's arrangement (MEGA centre, MINI left, MAXI right)? Or MINI top line / MAXI bottom line?
  Q3  Band height 104 with the bottom third in the fade — or taller, so the numbers can be bigger?
  Q4  The left column: does the game's name keep the title art that is currently under the clock, or does
      that art move to the left column too?
  Q5  BET/calcs: bar seats, or info slots?


## R4b/R4c — BUILT 2026-12-17, after his ruling

His answers: "no1 = 1 line only -> text & numbers on the same line ... mega comes up centered but the
mini/maxi come in together ... for now its probably better just fit them all up there correctly & the
movements & fades 'if needed' can come later -> so just focus on the size of the buttons & text/number
sizes so it looks right"; "no 2 -> mega centered, maxi left & mini right side if they all fit"; "no 3 -> yes
... the black its self or the movie edging should also be say 81% opacity behind the full opacity numbers &
then start to fade at the bottom of the numbers out to zero just in behind the moon & beacon ... it is only
to give it a non-harsh line at the top".

BUILT, exactly that:
  - the band: 0.81 black from the frame's inner edge (68) to the numbers' foot (156), then a real gradient
    to zero by 196. No bottom edge. Painted AFTER the reels, inside the machine's boot group.
  - ONE line, y = 76, 80 tall, all three pots on it: MAXI flush left, MEGA centred on the glass's mid-line,
    MINI flush right. MAXI | MEGA | MINI, as he ordered.
  - names as four black-glass balls, one letter each, d = 30, pitch 36, letter 13.8 — the corner disc's
    bare body (no tint, no ink) with an 18% hairline.
  - values at full white on the dimmed band; the numbers are the only thing in the band that is not dimmed.
  - THE MEASURE THAT CANNOT DRIFT: field = the pot's ceiling characters x 31 px (the 56 px mono advance
    rounded up), balls + gap fixed, so a group is one fixed measure and a long total is centred in it. The
    blockchain-length totals he foresees already have their ceiling in the layout, and the marquee already
    exists in paintJackpotInk — nothing to add when they arrive.
  - MOVEMENT (his "we can fade in & out of mega -> mini/maxi" and "marquee them all & stop a few seconds")
    is NOT built. He said the movements and fades can come later; sizes and fit first. The layout is the
    thing that makes them possible without another round.

## R4d — BUILT 2026-12-17

He ruled: "yes the title moves from the right to left 'any where on the left' but pending where the skin
design goes, we can adjust the position of the title per game 'on that left side'". The card now stands on
the left strip's own axis (title_cx 132, the axis the pot stack used before it moved), 215..439, 216 wide.
The house default is not a law about position: a skin moves it anywhere on that side, per game.

## R4e — RULED AND BUILT 2026-12-17

His ruling: "LBP is stationary 'unless it goes up with levels' SO a per level LBP setting -> then the X is
connected to the X button & moves with it & the same for the Lines - the L is connected to the live Lines
button & moves with it ->> So the 3 are variable, with 2 activated by the pillsButton & the other moves with
the level the user is on".

BUILT as law:
  - lbp is a Machine field, the LEVEL's ktokes per line, clamped 1..10, moved only by setLevelPrice
  - the identity: BV = X x lbp x L, and wallet.bet IS BV — resyncBet() after init, after every X press and
    every LINES press. One u32 for the stake, the rail and the calc, or three lies.
  - the SPIN card and a direct bet index are READOUTS: they state "1 X 2 X 15 = 30" and move nothing. A
    ladder on the card was a second total wearing a uniform.
  - an allowance that cannot cover X x lbp x L is refused at init.
  - the paint: MY TOKES under the clock with room; BET with no pill — calc small, '=' between, the total
    the big figure, flush right down the column.
  - the boot bet seeds the wallet and the first frame overwrites it with the identity: --bet 20 boots a
    machine whose bet is 30, because 1 x 2 x 15 is what the glass says and the press must agree.

THE THREE THINGS STILL OPEN (none of them arithmetic bugs — decisions):
  1. MID-SESSION LEVEL-UP. If lbp moves while a player is on the glass, the next spin costs more than the
     last one. Ruling needed: does a level-up apply from the next idle SPIN press (with a badge), or only
     on a fresh session? A feature's free spins must be priced at the bet that triggered them, so a
     level-up that lands mid-feature must NOT re-price the feature. Recommendation: level-ups queue, the
     price changes at the next idle press, and a free-spin feature runs at its trigger's price.
  2. THE LBP LADDER IS DATA, NOT ARITHMETIC. Per level: a frozen ktokes-per-line table (1..10, integer),
     with the top prize at each rung recorded, because every prize, pot and ceremony band is a multiple of
     the stake. The certificate is per rung.
  3. THE POTS MOVE WITH THE PRICE. At lbp 10 the MEGA ladder shows ten times today's figures. R4c's field
     widths are cut to each pot's ceiling characters, so this fits — and it is exactly why the fields are
     cut to a ceiling now rather than to a number.

## R4e (superseded) — the spec that was blocked

His words: "the tokes & bets 'the bets will need more room & maybe NOT a pill' ... we should show the actual
calc & change it live when the machine changes 'so its just Times x Lines x LBP' & the sum underneath with
an '=' sign between -> so the calc can be smaller than the bet size/total -> 'the total is the important
figure for the user & the calcs are just a nice to have' ... 'MyTokes' to just under the clock 'with room'
... that allows us to 'look for the best place given each background colors & features'".

So the shape is settled:
  - MY TOKES takes the top of the right column, under the clock, with room.
  - BET is BIGGER and not necessarily a pill: the TOTal in large type, the calc small above or below it,
    an '=' between — `1 x 2 x 15  =  30`.
  - the title and the tokes are the two movable things; everything else is locked.

WHAT BLOCKS IT — A REAL FINDING, and it is not a chrome question. The machine has TWO bet numbers:
  - `wallet.bet` — what the press actually stakes (loop.kig:938, 951, 954) and what the rail shows.
  - `betValue()` — X x ktokes_per_line(2) x lines, i.e. the calc he wants on the glass. It is used for a
    status line and the view, and it is NOT what is staked.
Booting with no flags, X=1, lines=15: betValue() = 30, and the press stakes 30. Booting `--bet 20` sets
wallet.bet = 20 and the press stakes 20, while betValue() still says 30 and the hero art says "BET 30
KTOKES". Two numbers, one machine: the rail's BET is the wallet's, not the calc's.

So R4e cannot be painted honestly until one question is ruled: WHEN THE BET UP/DOWN KEY MOVES, WHAT MOVES —
X, or LBP, or both? The calc has to be an identity (`X x LBP x L = total`) whose total is the number that
leaves the wallet, or the display is decoration on top of a different number. That is a maths law, not a
chrome one, and it is his to set.
