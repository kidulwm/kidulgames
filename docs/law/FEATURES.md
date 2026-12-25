# THE FEATURE — what everyone plays for

  DRAFT 2026-12-17, prepared for Barticus by bobdotrix. NOT LOCKED: it carries the sourced industry
  maths, what the house already ships, and the decisions that are his to rule. Nothing here is code
  until the rulings land at the bottom.

  His brief, verbatim: "features we havent even thought about ... what they are is 'free spins'
  triggered by a set of certain cards that warrant the free spins 'they are what everyone plays for' as
  they also double & tripple throughout the 'free spins' ->> so that is where the jackpots get triggered
  'a set of cards appear while the feature is running & pending "im not sure what triggers the mini or
  maxi or mega?" i dont think its bet size ? --> can you find out what hte calcs are for the features of
  a pokie ? -> & also look at the timings of the celebrations & possible features".

## 1. WHAT THE HOUSE ALREADY SHIPS (W8 / THE REEF)

Already in `src/w7/feature.kig` + `paytable.kig`, and already proven in the RTP work:

| | value | where |
|---|---|---|
| trigger | 3+ SCATTER anywhere on reels 1-4 | feature.kig header, MATHS §M5 |
| free games | 3 -> 10, 4 -> 15, 5+ -> 20 (hard cap, A9 cl 4.22) | `paytable.freeGames` |
| multiplier | a CARD per free game: 2x, 3x, 4x, then 5x for the rest — multiplies THAT game only, not cumulative | `paytable.cardMultiplier` |
| mean multiplier | 4.400 (10 games), 4.600 (15), 4.800 (20) | `paytable.meanMultiplier` |
| announce | VENI / VIDI / VICI — three words, one per beat | `feature.WORDS` |
| retrigger | NO: scatters still pay inside, they do not re-trigger | M6.2 |
| feature maximum | 4,380.632x (4,380,632 credits) | `loop.feature_max_x` |
| trigger rate | ~1 in 118 spins | `references/maths-band.md` |

So the shape he described — cards award the spins, and they double and triple through it — is the shape
we already have. What is MISSING is the thing he asked for second: **the pool tiers firing during the
feature**, and the sound and the ceremony that go with all of it.

## 2. HOW THE INDUSTRY TRIGGERS FREE SPINS (sourced)

- **Scatters, counted per REEL, positional independence.** "Three or more scatter symbols landing
  anywhere on the reels — regardless of payline alignment — trigger the bonus." A common variant
  restricts it to reels 1, 3 and 5 to lower the frequency and pay more per event.
  (runtheslots.com/learn/slot-machine-free-spin-bonus)
- **Graduated counts.** "3 scatters: typically 8-15, 4: 15-20, 5: 20-30, sometimes with an additional
  multiplier." We sit at the TOP of that band (10/15/20) with a 2-5x ladder: generous, deliberately.
- **Multipliers.** "Common values 2x, 3x, 5x ... some use progressive multipliers that increase with each
  spin or retrigger." Tiered triggers exist: "3 scatters award 12 free spins at 2x, 5 scatters award 20
  free spins at 5x." Our per-game ladder is the progressive variant, which is why the mean multiplier
  climbs with the scatter count (4.4 / 4.6 / 4.8) for free.
- **Retriggers** extend the round, capped in practice at 100-255 spins to stop a runaway. We cap at 20
  games and forbid the retrigger entirely — stricter, and it keeps the certificate simple.
- **The trigger is fixed by the strips.** "Trigger probability is fixed by the machine's math — it cannot
  be influenced by bet size, timing, or prior spin history." That is TRUE OF THE FEATURE, and it is not
  true of the jackpots: see §3.

## 3. WHAT TRIGGERS A JACKPOT — the answer to his question

**In the Aristocrat house style, YES, bet size changes the odds — linearly, and only because the prize
does not scale.** Straight from the QLD GMDC 2022 jackpot paper (Liam Sanders, Aristocrat):

> "Probability of triggering Jackpots is directly and linearly proportional to the amount bet."
> bet 1c -> 1 in 100,000,000 for the GRAND; bet 10c -> 1 in 10,000,000; bet $1 -> 1 in 1,000,000;
> bet $2 -> 1 in 500,000.

His own arithmetic for why: "GRAND jackpot pays $500, odds 1 in 5000, at $1 wager RTP = 10%. At $2 the
prize can't double and RTP MUST remain the same. Therefore we must change odds." That is the whole
mechanism — the pool is FIXED money, so a doubled bet must double the chance or the contribution eats
the RTP.

Corroborated by a shipped game's rules (Lightning Link Magic Pearl, Aristocrat via BetMGM): "a
percentage of each bet contributes to the [GRAND]; an increase in wager proportionally increases the
odds of winning [GRAND]." Same page, the tier mechanics we care about: coins COLLECTED (6+ starts the
Hold & Spin; 15 collected at the end awards the GRAND), and a jackpot "may be won randomly after any
bought game" — a second, hidden path.

Four trigger families, straight from the deck: **Symbol Driven** ("probability of winning the jackpot
equals the probability of hitting the specific combination"), **Deterministic / Mystery**,
**Random**, **Hyperlinks**.

**The Mystery / must-hit-by variant, with real numbers** (PA Code § 670c.1, must-hit-by progressive):
the meter takes "a percentage of a player's qualifying wager" as incremental contribution, and pays
"when a qualifying player's contribution increases the meter in excess of a random dollar value
preselected by an RNG, between a set minimum and maximum". Published configuration table: contribution
rates **0.5% - 5%** of the wager, and min/max pairs from **$100-$200 up to $250-$1,000** depending on the
wager tier. So the honest mystery jackpot is: *contribution rate published, window published, trigger
random inside the window* — nothing hidden except the exact point.

### What this means for the Reef

1. **Bet never "unlocks" a tier.** Bet changes the ODDS (industry) or the contribution (must-hit-by). If
   we ever publish tier-by-bet ("MEGA at max bet only") that is a different, much worse product — it is
   the "must bet max" compulsion, and it is exactly the harm shape we refuse.
2. **A pool tier is NOT in the paytable.** Already law (RANK.md): "the jackpot is a funded POOL tier with
   a published ceiling; a paytable jackpot is a maths change needing its own certificate and it collides
   with Queensland's 92% ceiling." Keep it: the pool is funded from turnover, the trigger is a fixed
   symbol event, and the certificate covers the trigger, not the pool's size.
3. **Our chips are free, so we can take the symbol-driven path and skip the bet-scaling entirely** — the
   reason Aristocrat scales odds with bet (RTP holds for a fixed prize) does not bite us, because our
   contribution is not the player's stake in a licensed lane. Publish it and it stays honest.

## 4. THE JACKPOT CARDS — the proposal he sketched

His words: "a set of cards appear while the feature is running". The mechanic that fits our feature and
the industry's Hold & Spin collection:

- A JACKPOT CARD is a rare symbol that appears ONLY inside the feature (never the base game: a base-game
  card that cannot complete is the near-miss trick, refused).
- Cards COLLECT at the top of the screen as they land; the count persists across the whole feature.
- At the END of the feature, the count decides the tier: **3 cards -> MINI, 4 -> MAXI, 5 -> MEGA**
  (numbers to be ruled). The pool pays at its current value, and the meter resets to its start-up.
- A tier can only be claimed if its pool is FUNDED; an unfunded tier shows POOL UNFUNDED and cannot fire
  (already law: the machine never shows a prize it cannot pay).
- The card is a symbol on the strips, so the probability is published with them, and the whole thing
  enters the RTP proof as "feature jackpot EV", re-derived, never hand-waved (maths-band rule 5).

## 5. TIMINGS — the ceremony, sourced and derived

**The spin cycle.** House law is a ~9.7 s cycle and no event under ~5 s; GB's RTS 14 puts the floor at
2.5 s. Speed is the strongest single predictor of harm, so it does not come down for excitement.

**Free games must not be turbo.** They are the most exciting spins on the machine and the easiest place
to break the 5 s law. Proposal: 2.6 s per free game (stops + landings + win count), 0.9 s for the
multiplier card flip before it, and the whole feature carries the same five landing beats as a paid spin.

**The count-up** (why the number ticks, and how long): the industry arithmetic is a fixed rate in
multiples of the bet — at 5x-bet per second, a 5x win is 1 s, 20x is 4 s, 50x is 10 s. Past a threshold
the rate steps up so the ceremony is capped: "5x per second up to 50x, 50x per second beyond" gives
100x in 11 s, 500x in 19 s, 1,000x in 29 s. A 1,000x at the flat rate would be 3 min 20 s of a number —
which is why every real machine caps it.
  House derivation, to rule: **rate 5x bet/s to 40x, then 25x bet/s, hard ceiling 12 s**. Every win over
  ~140x finishes at 12 s. (The number is a design choice; the CAP is the law.)

**The ceremony tiers — IMPLEMENTED 2026-12-17** (`loop.ceremonyFor`, four bands measured off the stake,
locked by a test). These replaced `600 + 2100 x drama`, which topped out at 2.7 s for any win —
"our cerimonies are WAY TOO QUICK":

| band | name | ceremony (implemented) |
|---|---|---|
| 0 (a loss) | NO WIN banner, never a gate | 950 ms |
| < 1x stake | a lit line + a credit, NO ceremony | 800 ms (LDW law) |
| 1x - 10x | WIN | 2,000 ms |
| 10x - 50x | BIG WIN | 3,000 ms |
| 50x - 140x | MEGA WIN | 4,500 ms |
| >= 140x | EPIC / a pool tier | 6,000 ms |

**Anticipation** (honest only): when the payout needs the last reel, extend its stop by 1.5-2.5 s with a
rising tone. Never weight the strips to manufacture it — that is the near-miss trick, refused.

**The three words.** One beat each, 0.55 s: VENI / VIDI / VICI = 1.65 s, then the first card.

## 6. SOUNDS — what the feature adds to SOUNDS.md

SOUNDS.md already settles the classes: BED (the user's kmedia), REVEAL (landings, then the win), UI
(the pills). The feature adds names to REVEAL, not a new class, because ksound plays one thing at a time
and the machine publishes a SCHEDULE:

    trigger sting      0.6 s   the three words land under it
    card flip          0.25 s  once per free game, before its spin
    free-game landings same five beats as a paid spin
    win rising tone    follows the count-up, peaks as the figure stops
    jackpot sting      2.0 s   only when a card tier fires
    pool roll          0.8 s   the meter counting to its new value at reset

The bed ducks for the whole feature (it is a REVEAL, not a UI tick) and returns after the last count-up.

## 7. RULINGS — ANSWERED BY BARTICUS 2026-12-17 (his words, then the mechanics)

  "yes MUST be funded by the 95% -> now i think it is only inside the feature where you get to the pots
  ... SO 1 feature where 4 other features are triggered within to get to the MEGA -> & 1 feature that
  triggers 3 other features within = MAXI --> 1feature+2features-triggered-within = MINI -> BUT all must
  be 5 of the prized cards in a played line ... the reel2 = X3 wins inside the feature, reel3 = X4 ... &
  reel4 triggers X5 ... if the feature is triggerd within a feature & the current feature is running at
  4X & you get 3X more, so every win inside the feature now gets 7X'd"

RULED, in force:

1. **THE POOLS ARE FUNDED BY THE 95%.** No separate house contribution. The jackpot EV comes out of the
   published 95%, which means the base game and the feature pay less because the pools exist. This is a
   MATHS CHANGE: the certificate is re-derived once, at the end, and the pools' share is a line in it.
2. **THE POTS LIVE ONLY INSIDE THE FEATURE.** No random outside trigger, no base-game card. The feature
   is the door, and that is what makes the feature the thing everyone plays for.
3. **FREE SPINS RETRIGGER INSIDE FREE SPINS AND ACCUMULATE.** The old "no retrigger, cap 20" is retired.
   The chain is the product.
4. **THE CHAIN GIVES THE TIER.** Depth is counted in FEATURES, not spins: the base feature is depth 1;
   a feature triggered inside it makes depth 2; and so on. MINI needs depth 3, MAXI depth 4, MEGA
   depth 5 — and a triggering event of **five PRIZED CARDS on a played line**, counted per reel, inside
   the feature. Depth alone pays nothing.
5. **THE MULTIPLIER IS REEL-BOUND AND ADDS.** A card on reel 2 adds x3, reel 3 adds x4, reel 4 adds x5
   to a running feature multiplier that applies to EVERY win for the rest of the feature (and every win
   in every nested feature). It accumulates: 4x running + a 3x card = 7x; a nested feature that adds 5x
   makes 12x. It does not expire with the feature's end; it is the feature's own number.
6. **EVERY MACHINE PUBLISHES A MAXIMUM TOTAL PAYOUT** — the "just in case the feature never ends"
   backstop. It is the prize cap: highest bet x highest multiple, computed BEFORE the ladder is frozen,
   printed on the machine, and it is the number the maths is proved against.
7. **EVERY CARD LANDS ON ITS OWN SOUND**, distinct per card, loud enough that "the whole room knows when
   the feature is underway".
8. **A PICK-A-CARD BEFORE THE POT.** The last step before a pool pays is a pick: X matching cards must be
   revealed in X reveals. This is the honest place for the tension, and it is the ladder's shaper (see
   §8 — without it the top tiers come out too close to the bottom ones).
9. **CEREMONIES ARE TOO QUICK — length them.** Not the loss (see the button law), the WIN. And the pill:
   **CANCEL, not STOP**, on any win; one press and it is SPIN again.

## 7b. THE OLD OPEN QUESTIONS (kept for the record)

## 7. RULINGS NEEDED (mark them, then this becomes law)

1. Card counts for the tiers: 3 / 4 / 5 -> MINI / MAXI / MEGA, or something else?
2. Can a card fire more than one tier in one feature (5 cards -> MINI + MAXI + MEGA, or top tier only)?
3. Can the feature RETRIGGER? (industry allows it, capped; we currently forbid it and cap at 20 games)
4. May a jackpot fire OUTSIDE the feature (the industry "hidden random" path), or is the card the only door?
5. Count-up cap: 12 s with a step-up past 40x — accept, or a different number?
6. Feature cadence: 2.6 s per free game — accept?
7. Does the pool contribution come out of the RTP (published as part of the 95%) or sit on top as a
   separately funded house contribution? (This decides whether the certificate changes.)

## 8. SOURCES

- Liam Sanders, Aristocrat — "Jackpots", QLD GMDC 2022 deck, lca.asn.au (bet-proportional odds, the
  arithmetic for why, the four trigger families, must-hit-by contribution table).
- Lightning Link Magic Pearl rules — help.nj.betmgm.com (coin collection, 15 -> GRAND, "% of each bet
  contributes", "increase in wager proportionally increases the odds").
- runtheslots.com/learn/slot-machine-free-spin-bonus (scatter triggers, graduated counts, multipliers,
  retrigger caps, trigger fixed by strips).
- PA Code § 670c.1 must-hit-by mystery bonus (contribution 0.5-5%, random target between published
  min/max).
- michaelorlov.com/blog/slot-win-count-up.html (count-up rate arithmetic and the cap; labelled example,
  not a machine's own numbers).
- House: kidulgames docs/law/RANK.md (pool tier, not paytable), RAILS.md, SOUNDS.md,
  skills/gambling-compliance references/maths-band.md (1-in-118, re-derive after any change).

## 8. THE CHAIN MATHS — what his design actually costs (computed 2026-12-17)

  Simulated, not asserted: 10 free games at the trigger, a nested feature adds 10 more, cap 60 games,
  80,000 features per row, the 5-prized-card line at 1 in 300 free games. Tier = the depth the first
  5-card line lands at.

| retrigger per free game | mean games in a feature | MINI | MAXI | MEGA |
|---|---|---|---|---|
| 1 in 40 | 13.3 | 1 in 332 features | 1 in 909 | 1 in 1,739 |
| 1 in 25 | 16.3 | 1 in 158 | 1 in 323 | 1 in 263 |
| 1 in 16 | 22.2 | 1 in 103 | 1 in 134 | 1 in 75 |
| 1 in 10 | 33.6 | 1 in 70 | 1 in 83 | 1 in 25 |
| 1 in 6  | 48.8 | 1 in 64 | 1 in 69 | 1 in 11 |

**READ IT CAREFULLY — this is the answer to "does that sound right?"** The ORDER is right and the
mechanic is sound, but the RATIOS are not what the 3/4/5 ladder suggests: the deeper a chain runs the
more games are still on the table, so the MEGA ends up only 2-5x rarer than the MINI, and at a lively
retrigger rate it can be COMMONER than the MAXI. A ladder that pays a pool five times the next one on
one-fifth the odds is a broken ladder — the whole turn is lost (all three tiers must be reachable and
each must feel like the next rung).

Three honest ways to fix it, in the order I would take them:

1. **THE PICK-A-CARD IS THE LADDER** (his own idea, §7.8). At depth 3 the pick needs 3 matching cards in
   6 reveals; depth 4 wants 4 in 8; depth 5 wants 5 in 10. Each extra match multiplies rarity by ~2.5x
   to 4x, which gives a real ladder without touching the retrigger rate.
2. **Cap the chain** instead of letting it run: depth is checked at the END of the feature (the deepest
   reached), and the tier is awarded on a 5-card line only at that depth. Rarer by construction.
3. **Make the prized card itself the gate**: it does not appear at all until depth 2, so the 5-in-a-line
   cannot fire early.

**The multiplier is the bigger RTP lever, and it must be tuned, not felt.** Simulated mean multiplier per
free game over a 10-game feature with cards at 3/4/5 on reels 2/3/4:

| card chance, per reel per free game | mean multiplier |
|---|---|
| 1 in 20 | x3.72 |
| 1 in 12 | x5.50 |
| 1 in 8  | x7.77 |
| 1 in 6  | x9.98 |
| 1 in 4  | x14.50 |

Today's certificate pays a mean x4.4 (the 2-3-4-5 ladder). The accumulating multiplier must land near
that number or the feature's RTP share doubles and the base game has to give it back. **1 card in ~14-16
per reel per game is the starting point** — then the pools' EV is subtracted and the strips are retuned.

**And the backstop is not optional**: with a retrigger chain the feature can, in principle, never end.
The published maximum total payout (ruling 6) plus a hard cap on total games (60 is a sane top) is what
makes it provable. Never ship a chain without both.

## 9. THE RETRIGGER IS INDEPENDENT, AND THAT IS THE WHOLE LADDER

  "every feature starts again for the chance of another feature so the chances to get 2 out of 100 in the
  next '10 spins makes it even harder if i am correct" (Barticus, 2026-12-17)

**Correct, and it is the reason the ladder works.** Each free game is its own roll at the same rate as the
base trigger; a retrigger starts a fresh feature inside and every retrigger carries games with it. At a 1 in
100 rate: 9.1% of features retrigger once, 0.42% twice, 0.011% three times — but with 10 games added each
time, the DEPTH reached lands at 1 in 10 / 1 in 79 / 1 in 505 / 1 in 2,941 features for depths 2-5. That is a
6.4x then 5.8x step between rungs: exactly the ratio a three-tier pool needs. The compounding, not the raw
binomial, is what makes his design behave.

Two rules follow, and they are law:

1. **A retrigger must be genuinely independent** — the same scatter rule, the same strips, no "hot" mode,
   no memory of the last feature. Any memory at all breaks the table above and the certificate with it.
2. **A retrigger must carry games.** A retrigger that deepens the chain without adding spins is not a
   feature, it is a label.

The full numbers, the cost of the pools (2.82% of RTP at a 50x/500x/5,000x ladder) and the 50 Lions
benchmark are in MACHINES.md §3-4.

## 10. POMPEII — THE CABINET BLUEPRINT (researched 2026-12-19; §10.3a-10.3b RULED the same day)

  Barticus, 2026-12-19: "i found a machine that is a good one to play 'Pompeii' Its an old one I think
  from aristocrat BUT the features show a 'X' amount on the winning cards as they grow ... the X values of
  'X4-X10' show on the respective feature card ... if you can find any info on that game, like all the
  features & feature lengths etc, that is a good blue print to start of with" and, a minute later,
  "exploding volcano as the feature is a good feature card to use as an example".

### 10.1 WHAT THE PUBLISHED GAME ACTUALLY DOES

Aristocrat's **Pompeii** (classic, Reel Power), as published in its rule screen and reproduced by two
independent review pages:

| | value |
|---|---|
| format | 5 x 3, **243 ways** (Reel Power: wins on adjacent reels from the left, any row; no paylines) |
| stake | 25 coins a spin (total bet = coin x 25); online range $0.25 - $150 |
| WILD | **Mount Vesuvius** (volcano), **reels 2 and 4 only**, pays nothing of its own |
| SCATTER | Caesar's **gold coin**, any reel, pays on its own: 125 / 500 / 1,250 coins for 3 / 4 / 5 |
| FREE GAMES | **3 -> 10, 4 -> 15, 5 -> 20**; **retriggers** inside the feature with 3+ coins |
| MULTIPLIER (inside the feature) | a win using a volcano on **reel 2 = 3x**, on **reel 4 = 5x**, using **both in the same win = 15x**; per-win, not cumulative |
| symbols | dolphins (top), helmet, armour, chariot, A/K, Q/J/10/9 (9 and 10 also pay 2-of-a-kind), coin, volcano |
| pays (coins per 25-coin bet) | dolphins 2,400 / 1,000 / 500 for 5 / 4 / 3; helmet 2,000 / 500 / 100; armour 1,000 / 200 / 100; chariot 1,000 / 100 / 50; A and K 200 / 100 / 50 and 20 / 15; Q/J/10/9 100 / 20 / 10 |
| RTP | **94.02%** (Play Alberta, on the 243-ways original) · 95.40% · 95.45% (SlotCatalog, FreeSlotsHub). Versions differ; a venue build is settable above its state floor (NSW/VIC 85%, QLD 85-92%) |
| volatility | high |
| progressive | none in the classic |
| top combination | 96x total bet (five dolphins); the same five with both volcanoes in the free games = **1,440x**. AskGamblers prints a 2,500x max win — the sources disagree, so treat any cap as version-specific and UNVERIFIED until a rule screen is photographed |

Versions (they share a name and very little else): **Pompeii (classic, 243 ways)**; **Pompeii Legends
Classic** and **Legends Deluxe** (2014 refresh, Reel Power 25-line and 25+15); **Pompeii (US online)** —
20 lines, Bonus Wheel, progressive jackpot won only through the wheel; **Where's the Gold? Jackpots
Pompeii** / **Pompeii Rising Jackpots** — wheel + progressives; **Pompeii Megareels Megaways** — a
different studio entirely.

### 10.2 WHAT POMPEII CONFIRMS THAT WE ALREADY RULED

This is the useful part: the house arrived at Aristocrat's shape independently, and now has a source.

| Pompeii | ours (verified in code / law) |
|---|---|
| volcano wild on **reels 2 and 4 only** | kraken wild on **reels 2 and 4 only** (`strips.kig`) |
| wild pays nothing on its own | `linePay(.wild, 5) == 0`, locked by a test |
| scatter anywhere, pays on its own | scatter on reels 1-4, pays 6,680 / 26,232 / 131,176 (`paytable.scatter`) |
| 3 / 4 / 5 scatter -> **10 / 15 / 20** games | identical (`paytable.freeGames`) |
| free games use the base strips and paytable | identical (M6.1) |
| **retrigger exists** inside the feature | ruled in 2026-12-17 (§7.3), retires the old no-retrigger rule |
| the multiplier is **reel-bound and wild-driven** | ruled in 2026-12-17 (§7.5): reel 2 +3x, reel 3 +4x, reel 4 +5x, accumulating |
| high volatility, the feature IS the game | our trigger is ~1 in 118 spins; base game is a metronome of small wins by design |

So the design instinct is sound and already ours. What follows is what Pompeii does NOT do, which is where
the work is.

### 10.3 THE X ON THE CARD — where the numbers come from, honestly

**No published rule sheet for any Pompeii version shows a multiplier that GROWS on the card.** Their
volcano multiplies a win (3x / 5x / 15x) and the number never changes during the round. So the "X4 -> X10"
growth Barticus saw is either a venue build we could not find documented, or his synthesis of it — and
either way it is now **our ruling to write, not Aristocrat's to copy.** Say it that way in the machine.

Two readings of his words, and they cost different money:

  (a) **THE CARD CARRIES A RUNNING TOTAL.** The feature has one number. It starts at 4x; every eruption
      pushes it up; the card on the glass always shows the CURRENT total, so the player watches X4 -> X7 ->
      X12. This is exactly ruling §7.5 (reel-bound, adding) with the value made visible, and it is
      uncapped only in the sense that it stops where the published maximum payout stops.

  (b) **A FIXED LADDER 4, 5, 6 ... 10, ONE NOTCH PER ERUPTION.** Cheaper, provable, and it matches "the X
      values of X4-X10" literally. The feature's own multiplier is capped at 10x and the cap is printed.

House preference: (b) then (a) as a later tier, because (b) can be certified today and (a) needs the
published-maximum backstop plus a re-derivation. Not a ruling yet — it is his.

### 10.3a RULED BY BARTICUS 2026-12-19, IN FORCE

  "no1 a >>> no2 15x >>> no3 The eruption was just an example of what we could do, 'just something extra
  that the card can do when the feature goes off' >>> we do our own thing per game/per feature >>
  'something to keep in m ind for game design'"

1. **THE CARD CARRIES A RUNNING TOTAL — reading (a).** One number per feature. It starts at 1x; a card on
   reel 2 adds 3, reel 3 adds 4, reel 4 adds 5 (ruling §7.5, unchanged); the value shown on every feature
   card is the CURRENT TOTAL, and every win in that game and every later game of the feature — including
   every nested feature — is multiplied by it. First card on reel 2 shows X4, which is where his "X4" came
   from; the ladder runs up from there.
2. **THE TOP RUNG IS 15x.** The running total is capped at 15, the cap is printed, and 15x is the number
   the published maximum payout (ruling §7.6) is computed against. It is also the same ceiling Pompeii
   reaches with both volcanoes in one win — reached here by accumulation, not by luck on two reels.
3. **THE ERUPTION IS AN EXAMPLE, NOT THE PATTERN.** His words: "just something extra that the card can do
   when the feature goes off ... we do our own thing per game/per feature ... something to keep in mind for
   game design." So it is a PRINCIPLE, and it is law:

### 10.3b THE EXTRA ACT — a design law, not a mechanic

  **Every feature card earns one act of its own, and the act belongs to the world it lives in.** The
  volcano erupts because a volcano does; a kraken does not erupt, it takes the reels or raises the water.
  The act is chosen when the world is designed, decided per game and per feature, never copied between
  games, and it is what makes a feature card feel like an inhabitant rather than a symbol with a number.
  It must be: (i) triggered by the card landing, never by a timer; (ii) audible on its own beat (ruling
  §7.7); (iii) the place the ladder's new value is revealed; (iv) worth a drawing of its own at the bar of
  SYMBOL-CRAFT S6 — a feature wears a frame, and its act is why.

### 10.4 THE VOLCANO CARD — the design, as it should be built

  1. ONE SYMBOL, TWO JOBS. The wild is the feature card. It substitutes, and it carries the multiplier.
     That is Pompeii's whole economy and it is why two reels decide the round: when the wild is also the
     multiplier, the player learns to watch for exactly two reels. Ours already has the two-reel wild.

  2. THE ERUPTION IS THE CEREMONY. Landing the card inside the feature erupts it — ash, light, a 0.6 s
     sting — and the value is STAMPED onto the running total. The stamp is the moment the room learns the
     number; it is the same beat as our card-flip (§5, 0.9 s) but louder, and it is where ruling §7.7
     ("every card lands on its own sound") lives.

  3. THE NUMBER IS ON THE CARD, NOT IN A CORNER. Whatever the ladder rung is, the card shows it — big, in
     the card's own material (see SYMBOL-CRAFT S6: a feature wears a frame). A multiplier in a HUD corner
     is a statistic; a multiplier ON the symbol is a threat.

  4. IT GROWS BY ERUPTION, NEVER BY SPIN COUNT. Time alone must not raise the number: the ladder moves on
     the card landing, so the player is watching the reels, not a clock. This is also what keeps it honest
     — no "hot" mode, no memory, nothing that a strip change cannot reproduce.

  5. THE CHAIN IS THE FEATURE. A retrigger inside the feature restarts the rounds AND keeps the total: the
     running number is the reason to want the chain, and the deepest chain is what the pools are keyed to
     (§7.4: MINI/MAXI/MEGA on depth 3/4/5 with five prized cards on a line).

  6. THE ACT BELONGS TO THE WORLD (§10.3b). The eruption was an example. The kraken does not erupt — it
     takes the reels, it raises the water, it opens an eye. What matters is that the room, the card, the
     act and the words are the same story, which is exactly the mismatch found in the comparison pass
     (jungle gems in a cave). A Roman deck would earn the volcano; the reef has to earn its own.

### 10.5 THE LENGTHS, and what to copy vs refuse

  COPY: 10 / 15 / 20 free games; a retrigger that carries games; the same strips in and out of the
  feature; the feature being the entire product (their base game is deliberately dull — high volatility,
  small wins, one big round).

  REFUSE, and the reason is in this house's own law: **their per-win multiplier hides the ladder.** A win
  that happens to use one volcano pays 3x with no number ever shown; a player cannot learn the ladder from
  the glass. Ours puts the number on the card and publishes the mean (§8: x4.4 / x4.6 / x4.8 today).

  ALSO REFUSE: a paid wheel or a jackpot that only a wheel can reach (the US variants). It is a second
  maths product in one cabinet and it is where bet-scaling creeps back in (§3).

### 10.6 WHAT MUST BE DERIVED BEFORE ANY OF THIS SHIPS

  1. **DERIVED AND BUILT 2026-12-19 — the ruled card, at the density that holds the certificate, and the
     certificate re-derived.** The total starts at 1, adds 3/4/5 from reels 2/3/4, caps at 15, multiplies
     the game the card lands in and every game after it. Cards are dealt **1 in 19 per seat per free game**,
     three seats, independent. The mean is COMPUTED rather than sampled — a 15-state Markov chain over the
     running total, eight subsets per state (`paytable.meanMultiplier`), so the certificate stays a fact:

     | | exact |
     |---|---|
     | mean multiplier, 10 games | **4.408359x** |
     | mean multiplier, 15 games | **5.801764x** |
     | mean multiplier, 20 games | 7.025276x |
     | weighted across the trigger split (1 in 87.1 / 1 in 1,975) | **4.4672x**, against the retired ladder's 4.4084x |
     | largest possible sum over 15 games | **223** (13 after the first game, then 15s) |
     | the total reaches 15x within 10 games | 8.7% of features |

     The ladder a player actually watches, exact expected total per free game: **1.63, 2.26, 2.89, 3.52,
     4.14, 4.75, 5.35, 5.94, 6.52, 7.07** — it climbs every single game, which is the whole point of the
     ruling, and 15x is the rare top.

     **What it cost, on the certificate (MATHS M6/M7, re-derived):** feature contribution **31.5628% ->
     32.1525%**, total RTP **90.0308% -> 90.6205%** (+0.59 pp), and the published TOP PRIZE **4,380.632x ->
     14,049.368x**, because the feature's own ceiling over fifteen games goes 69 -> 223. All three are
     printed by the machine and asserted by tests; the top prize moves 3.2x and that is the ruling's real
     price, not a rounding error.

     The earlier sampled table (1 in 22 through 1 in 18) is superseded by the exact chain above; it served
     to pick the density and is kept in the session record, not in the law.

  2. The visible cap (10x, or the published maximum payout) is the prize cap: highest bet x highest grid x
     highest ladder, computed BEFORE the ladder is frozen, printed, and proved (ruling §7.6).
  3. Retrigger independence and a game cap (60) — §8's table already shows what each retrigger rate costs.
  4. The feature must stay ~1 in 118 and every free game >= 2.6 s: an eruption is not a reason to speed up.
  5. Re-derive the RTP with the pools subtracted. Pompeii's own 94.02% is a reference point for what a
     feature-led game looks like on a certificate; we are not copying the number, we are copying the shape.

### 10.7 SOURCES FOR THIS SECTION

  - 10onlinecasinos.com/au/pompeii-pokie (Reel Power explanation, wild/scatter placement, 10/15/20,
    retrigger, 3x/5x/15x, full coin paytable, version table, RTP version map) — read 2026-12-19
  - slotsgamblers.net/us/slots/pompeii-slot (Play Alberta 94.02%, release 2012, 96x / 1,440x top
    combinations, "no max-win cap published", scatter pays 125/500/1,250, bet 25 coins, $0.25-$150)
  - askgamblers.com/casino-games/online-slots/reviews/pompeii-aristocrat (free spins table, retrigger,
    multipliers, 2,500x max win claim — the conflicting figure)
  - aristocratgaming.com game pages for the wheel/jackpot variants (Where's the Gold? Jackpots Pompeii,
    Pompeii High Limit) — those are the versions with Bonus Wheel + progressives
  - Nothing found: a par sheet, a hit frequency, or any documented growing card multiplier. Recorded as
    UNVERIFIED rather than invented.

## 11. BONUS TIME — the burst (PROPOSED 2026-12-19; RULINGS NEEDED at §11.4)

  HIS WORDS, at the machine, the night the tokes ran out: "i go through the ktokes too quick ... a
  feature that let you bet as big & as fast as you physically can 'in a set amount of time' ... MAX
  BET for 20 or 30 seconds 'for free' & then goes back to normal play 'users last bet' when time
  finishes".

  WHAT HE IS ASKING FOR. A timed burst: the cabinet takes the bet tier to the top and hands the player
  the CLOCK instead of the money. Their only job is to press SPIN as fast as they physically can until
  the timer dies; then the bet falls back to the one they walked in with. It is a feature about
  EFFORT, not about odds — the machine pays for twenty seconds of a human being frantic.

### 11.1 THE LAW IT MUST NOT BREAK (CONNECTIONS-AND-BET §3)

  "A feature is a payout of a collected stake, never a promise against one." A burst spin carries NO
  stake, so every credit it pays is pure return against cost already collected. Therefore the burst's
  whole expected value — trigger frequency x spins deliverable in the window x the max-tier paytable —
  must be priced into the spin that triggers it and enumerated by the guard (BET §4). The burst is
  not a gift and it is not advertising; it is a purchased payout that arrives all at once, and the
  certificate must say so before a single line of it is drawn.

### 11.2 THE SHAPE (mechanics, so the rulings can be answered)

  - ENTRY: from the feature chain ONLY, never from the bet buttons. No new verb. The input map stays
    SPIN, BET UP, BET DOWN, INFO, MUTE — the burst adds a CLOCK, not a control (KGCONTROLS law).
  - THE BURST: every spin inside the window pays at the top rung and the MAX tier with ZERO stake.
    Wins credit at face value and are ordinary wins; the wallet law and the tear-healing record are
    unchanged.
  - THE CLOCK STARTS ON THE FIRST SPIN OF THE BURST, not on entry. Time spent reading the banner is
    time the player already paid for; a player who does not understand what just happened must not
    lose half the window to comprehension.
  - FAST means the reel motion SHORTENS inside the burst — a genuine quick spin, so the only ceiling on
    spins-per-window is the player's own hands. The 2.6 s land ceremony is for watching a paid spin;
    the burst is for action. Speed is a ruling, not a rounding (§11.4.3).
  - EXIT: at expiry the bet returns to the player's LAST OWN BET, applied at the NEXT spin start and
    never mid-spin. A stake may not change under a spin already in flight.
  - A SPIN IN FLIGHT at expiry completes and pays at MAX. The player pressed the button inside the
    window; the window does not take it back.
  - NO PAUSE. The clock does not stop for animations, wins, or the banner. A timer that pauses is a
    timer that can be farmed.

### 11.3 THE PRICE — what the certificate pays for this

  Spins per window at the burst's own cadence: at the current 2.6 s ceremony T=20 s yields ~7 spins
  and T=30 s ~11; a quick spin at ~1.2 s yields ~16 and ~25. E[burst] = P(trigger) x E[spins] x
  E[pay at max tier], and the feature contribution moves by exactly that product. The trigger density
  is then SOLVED, not chosen (BET §3(ii)): pick the density that moves the contribution by a stated
  amount and print both numbers.

  THE PRIZE-CAP WALL (GAMING-RULES-AU §8): the burst sits exactly on the wall — top rung, top tier,
  and a reachable ceiling multiplied by the burst's own spin count. The day a credit is worth anything
  this certificate cannot ship in a capped jurisdiction, and today is the day that is cheap to record.

### 11.4 RULINGS NEEDED (mark them, then this becomes law)

  1. T — 20 s, 30 s, or both at two different trigger rarities?
  2. The tier during the burst — always MAX, or "one above the player's own", so a cautious player is
     not thrown to the top of the ladder unasked?
  3. Speed — does the land ceremony shorten inside the burst (quick spin), and to what?
  4. Does the countdown run through the ceremony and the win animations (a real clock), or only while
     the reels are idle?
  5. Can the player end the burst early and bank the unused time?
  6. Does the burst keep the player's rung (lines) and lift only the tier, or lift both?
  7. DAY.md — do free spins at MAX count against the daily spend meter, and does the meter print them?

### 11.5 WHAT MUST BE DERIVED BEFORE ANY CODE

  1. The trigger density that pays for the burst, and the re-derived RTP with it in — printed by the
     machine and asserted by a test, exactly as §10.6.1 did for the card ladder.
  2. One new term in the guard's enumeration: the burst's expected value over the full outcome space,
     not a sampled estimate.
  3. The spins-per-window table for each T at each spin cadence, so the certificate names its inputs.
  4. The top-prize figure re-derivable AFTER the burst's ceiling is known — witness plus odds printed
     beside it (GAMING-RULES-AU §8), never a multiplied-out bound.

