# THE CARD'S NUMBER — the running total, on the glass, with its extra act

DOCKET: the feature card, ruled by Barticus 2026-12-19 (law `docs/law/FEATURES.md` §10.3a and §10.3b).
IMPLEMENTED and PROVED 2026-12-19. Nothing here is proposed: every number below was produced by the
binary or by the suite on this machine, today.

## 1. WHAT WAS RULED

  "no1 a >>> no2 15x >>> no3 The eruption was just an example of what we could do, 'just something extra
  that the card can do when the feature goes off' >>> we do our own thing per game/per feature >>>
  'something to keep in m ind for game design'"

  A. THE CARD CARRIES A RUNNING TOTAL. One number per feature: starts at 1; reel 2 adds 3, reel 3 adds 4,
     reel 4 adds 5; it stops at 15; the value painted on the card is the CURRENT TOTAL, and it multiplies
     the game it lands in and every game after it.
  B. THE TOP RUNG IS 15x, printed, and it is what the published maximum payout is computed against.
  C. THE ACT. Every feature card earns one act of its own, and the act belongs to the world it lives in.
     Fired by the card landing, never by a clock; audible on its own beat; the moment the new value is
     revealed. The volcano was an example. The reef's act is **the kraken rises**.

## 2. WHAT THE CODE NOW DOES

`src/w7/paytable.kig`
  `MULT_START` 1 · `MULT_CAP` 15 · `CARD_ONE_IN` 19 · `cardAdd(reel)` 3/4/5 · `applyCards(total, dealt)`
  `ladderMaxSum(games)` — the ceiling, DERIVED (13 after the first game, then 15s: **223** over fifteen).
  `meanMultiplier(games)` — EXACT, not sampled: a 15-state Markov chain over the running total, eight
  subsets per state. The retired `cardMultiplier` ladder (2-3-4-5 then flat 5) is GONE, not deprecated.

`src/w7/feature.kig`
  The cards are dealt on their own rolls (three seats, `rng.below(19) == 0` each) so a seed still
  reproduces the round; dealt BEFORE the win settles, so the card that lands this game multiplies THIS
  game. `GameResult` gains `cards` (0-3) and `act`; `Result.finalMult()`.
  `ladder()` retired with the mechanic it described.

`src/loop.kig`
  `feature_max_credits` 4,380,632 -> **14,049,368** (14,049.368x), `feature_ladder_sum_15` 69 -> **223**,
  `rtp_percent` 90.0308 -> **90.6205**. The feature presentation says the new total on every game, and on a
  game where a card turned it says **"THE KRAKEN RISES"** and plays `card_act` — the act, on its own beat.

`src/render.kig`
  `paintFeatureCard` — the plate the view has carried since W7 and **NOTHING PAINTED**: the badge rect
  (`l.feature_badge`, 112x112, docked on the machine's top-right corner, already in the layout's own
  tests) existed and drew nothing. The whole feature ran in silence — words, free-game count and total
  alike. Now: the machine's dark bed, a frame in the deck's one ink (SYMBOL-CRAFT S6), the total set big
  in the house's white, the three words smaller under the same plate.

`src/main.kig`
  The banner's claims corrected (90.0308 -> 90.6205, 4,380.632X -> 14,049.368X). The feature proof frame
  now waits for a badge that IS a card (`isCardBadge`: digits then X) *and* a game whose `act` is true;
  the first attempt broke on `present_step` alone and photographed the VENI beat while the log claimed a
  card — the frame and the claim agreed only after both conditions were required.

## 3. THE NUMBERS

```
tests                    233/233 pass (was 230; the ladder's three tests replaced by the card's four)
run.sh                   rc=0, steps 1 -> 7 green (vendored pins, crosscheck, build, 18 frames,
                         200-spin session BALANCED, illegal-press probe, glass closed after 30 frames)

mean multiplier, exact   10 games 4.408359   15 games 5.801764   20 games 7.025276
weighted (M5 split)      4.4672x, against the retired ladder's 4.4084x   (+1.37%)
the ladder a player sees 1.63 2.26 2.89 3.52 4.14 4.75 5.35 5.94 6.52 7.07   (expected total per game)
reaches 15x in 10 games  8.7% of features
ceiling over 15 games    223   (13 + 14 x 15)
feature contribution     31.5628% -> 32.1525%
TOTAL RTP                90.0308% -> 90.6205%   (+0.59 pp, re-derived from the 3.2M enumeration)
TOP PRIZE                4,380.632x -> 14,049.368x   (the ruling's real price, printed not hidden)
```

## 4. THE PICTURES (both are the program's OWN buffer, `--shots`, not a desktop grab)

  `docs/art/proof/frame-feature.png`    the first card of a 10-game feature: badge **4X**
  `docs/art/proof/frame-card-act.png`   the same feature at its last game: badge **15X**

Measured inside the badge rect (1520,68)-(1636,184): **752** bright pixels on 4X, **1061** on 15X —
the number is on the glass and it climbs. A plate that draws nothing measures 0, which is exactly how the
first cut of the painter was caught: it set the total in `ink` (the file's DARK ink for light paper) and
read 0 bright pixels on a dark plate.

## 5. THE THINGS THIS PASS FOUND, WHICH ARE THE REAL RESULT

1. **The feature had no glass at all.** The badge was carried in the view and painted by nobody: free
   games, the three words and the multiplier were all silent for every build so far. A ruling about "the
   number on the card" was one painter away from being true and had nothing to do with the maths.
2. **A stochastic ladder needs an exact mean or the certificate stops being a fact.** The mean is now a
   Markov chain, not a simulation, so `proof.kig`'s closed form still reproduces to its own tolerance.
3. **The ruling moves the top prize 3.2x.** 69 -> 223 over fifteen games. That is the honest cost of a
   climbing card, and it is why the cap and the published maximum are the same decision.

## 6. NOT DONE, AND SAID SO

- **The deploy.** `the KSD drive` is mounted read-only and the host guard refuses the remount, so the new
  binary is NOT on the drive yet: the drive still runs the 2026-12-16 build
  (`a7f6418a…`, 7,016,976 B). Staged and ready. Deploy needs one sanctioned remount.
- **The act is a beat, not a drawing.** It fires, it is named, it has its own clip (`card_act.wav`,
  generated: a rising fifth, 0.62 s, -12 dBFS headroom because ksound governs loudness) — but the drawn
  eruption / kraken is art, and art goes through the tier gate.
- **The plate sits on the machine's corner, over the top-right cell.** It is the rect the layout already
  published and tested; whether it reads best there or in the machine's head band is his call on the glass.

## 7. THE SECOND PASS — THREE MORE CLAIMS THAT WERE STILL LYING

Found only because the run's own report lines were read instead of trusted, one turn after the first pass
was called done:

1. **THE INFO PANEL still printed the old maths.** `render.kig` drew `90.03%` and `62.784X`, and the line
   under them read "62,784 credits at a 1,000 bet. The highest grid these strips can land." The maths had
   moved to 90.6205% and 14,049.368X; the panel is the one place a player can READ the published maximum.
   Now 90.62% / 14,049.4X / "14,049,368 credits at a 1,000 bet. Fifteen games, every one the top grid, card
   at 15x."
2. **THE SELF-REPORT typed the prize.** `main.kig` printed `= 4,380.632x` as a literal in a format string
   while `topPrizeCredits()` already returned the card's ceiling. It now computes the multiple from the
   credits it prints and the bet on the meter: `14049.366x` at bet 30 (the .366 is bet rounding; the
   published figure is 14,049.368x).
3. **THE AUDIO HAND CANNOT CARRY A SESSION.** Making `assets/sfx` actually resolve on the host (a symlink
   to `W13-surface/assets`) exposed it inside one run: every clip is a fire-and-forget `pw-play` child,
   a 200-spin session fires hundreds, and the children outrun their own teardown until PipeWire answers
   `error alloc buffers: Too many open files` and the harness stalls. `run.sh` now runs the scripted proofs
   with `W13_NO_SFX=1` (a clip cannot change a ledger) and the workshop does NOT resolve assets/sfx until
   `sfx.kig` caps its players — one player, or a queue. The drive's staged `assets/sfx/` is unaffected and
   still not deployed.

The lesson is the same one twice in a day: **a number that appears on the glass is a claim, and every claim
needs a reader that derives it.** The banner, the panel and the self-report each carried a copy of the old
maths in a string that no test could see.

Final state of this pass: `run.sh` rc=0 through step 7, INFO panel truthful, prize derived, glass closed
after 30 frames, no audio storm.
