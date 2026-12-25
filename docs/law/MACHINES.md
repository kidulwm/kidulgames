# THE RULESET LIBRARY — one machine at a time, and 50 Lions as the benchmark

Written 2026-12-17 for Barticus: "we can add new machines with different settings until we find the most
popular 'set of rules' & we go forward with similar rules to the popular games — there is a very popular
game called 50 Lions, if you can find the rules for that one, we'd have a head start".

## 1. 50 LIONS — the rules, as its own help screens state them

Aristocrat, released October 2002; its first 50-line game; sister game 50 Dragons. Figures below are the
published online version (venue machines may be set differently — the RTP is configurable, as ours is).

| Item | 50 Lions |
|---|---|
| Grid and lines | 5 reels x 4 rows, **50 lines**, all lines always played |
| Wild | **Diamond** — substitutes for everything but the scatter, and **has no pay of its own** |
| Scatter | **Protea flower**, and it lands **on reels 1, 2 and 3 ONLY** |
| Trigger | one flower on each of reels 1-3: pays **4x total bet** and awards **10 free games** |
| Free games | extra **diamond wilds are added to reels 2-5 as the feature runs** — each free game carries more wilds than the one before |
| Retrigger | **once only, for 5 more games. Maximum 15 free games in one feature** |
| Top line pay | **1,000x the line bet** for five lions (stacked lions can cover the screen: 50x the top prize) |
| Published RTP | 94.71% (medium to high volatility) |
| Jackpot | **no progressive** |
| Extra | an optional gamble feature on some versions |

Sources: Aristocrat-derived help text as reported by 10onlinecasinos.com/au/50-lions-pokie/ and
comped.com/slots/50-lions/ (RTP, grid, 50 lines, wild/scatter behaviour).

## 2. WHAT IT TEACHES US — five lessons, in order of value

1. **THE TRIGGER IS NARROW AND THE FEATURE IS FAT.** The scatter is on three reels only, so the trigger is
   rare and unambiguous; all the generosity is inside the feature. That is exactly the shape we ruled in
   FEATURES.md — pots live inside the feature, the feature is the door.
2. **THE BUILD-UP IS THE DRAMA, NOT THE CHAIN.** 50 Lions does not deepen a chain; it makes each free game
   better than the last (wilds pile on). Our accumulating cards (3/4/5 per reel, adding) are the same idea
   with a multiplier instead of a wild, and they are the reason a quiet feature can finish loudly.
3. **ONE RETRIGGER, FOR FIVE.** The most popular machine of its kind deliberately does NOT stack features.
   It gives 15 games at most. This is the answer to "does the chain make it harder" — yes, and the house
   that has the tills says: one extra is enough, caps are popular.
4. **HIGH-VOLATILITY DOES NOT NEED A CHAIN.** 94.71% with medium-high volatility, no progressive, no
   laddered pools. Popularity came from the feature, the build-up, and the 1,000x lion line.
5. **IT PLAYS ON 50 LINES WITH A NO-PAY WILD.** The diamond pays nothing on its own: every wild is only
   ever a helper. Cheap to reason about, and it keeps the paytable honest.

## 3. THE HARDENING HE ASKED ABOUT (his instinct, confirmed)

"every feature starts again for the chance of another feature ... 2 out of 100 in the next 10 spins makes
it even harder if i am correct" — **correct, and here are the numbers.** Base trigger 1 in 100 spins, each
free game an independent roll at the same 1 in 100, each retrigger adding 10 more games, cap 60:

| retriggers inside one feature | exact binomial, 10 games | depth reached (simulated, 200k features) |
|---|---|---|
| 0 | 90.44% | depth 1 |
| 1 | 9.14% | depth 2 = 1 in 10 features |
| 2 | 0.415% | depth 3 = 1 in 79 features |
| 3 | 0.0112% | depth 4 = 1 in 505 |
| | | depth 5 = 1 in 2,941 |

**The ladder this produces is a GOOD ladder** — 1 in 79 / 1 in 505 / 1 in 2,941 is 6.4x then 5.8x between
rungs, which is the shape a three-tier pool needs. The compounding is why: every retrigger adds ten more
rolls, so each extra depth is a smaller step than the raw binomial suggests. His design works at 1 in 100 —
provided the retrigger is genuinely independent and every retrigger carries games with it.

## 4. WHAT THE LADDER COSTS (pools funded by the 95%, FEATURES §7.1)

At a 1 in 118 feature trigger, a 1 in 100 retrigger per free game, and a 50x / 500x / 5,000x ladder:

| tier | one in ... features | one in ... spins | EV as % of turnover |
|---|---|---|---|
| MINI (edge 3) | 79 | ~9,300 | 0.54% |
| MAXI (edge 4) | 505 | ~59,600 | 0.84% |
| MEGA (edge 5) | 2,941 | ~347,000 | 1.44% |
| **the three pools** | | | **2.82% of RTP** |

So the pools cost about **2.8 points of the 95%** and leave ~92% for the base game and the feature. That is
a jackpot machine's shape, it is affordable, and the bank still holds: the MEGA is funded 70,000 KTOKENS
of turnover ahead of it at a 1% contribution. Retune the ladder before the strips, never after.

## 5. THE VARIANT PLAN — machines, not arguments

We do not decide the popular rule set in a meeting. We ship variants and count.

| variant | skeleton | scatter placement | retrigger | tier driver | cards |
|---|---|---|---|---|---|
| **A — LION** | 50 Lions, honoured | reels 1-3 only | once, +5, max 15 | none (feature only) | build-up wilds |
| **B — CHAIN** | FEATURES.md as ruled | reels 1-3 only | every free game, +10, cap 60 | depth 3/4/5 + five prized cards on a line | 3/4/5 adding |
| **C — LADDER** | B with the pick | reels 1-3 only | every free game, +10, cap 40 | pick-a-card 3-in-6 / 4-in-8 / 5-in-10 | 3/4/5 adding |

Rules for the plan (and they are law once Barticus signs):

1. **One variant, one strip set, one certificate.** A variant is a machine with its own name and its own
   published RTP, not a switch inside one machine. A player can see which one they are on.
2. **Every variant obeys the absolute**: the bank never empties, the button hands back, the pots are inside
   the feature, the maximum payout is published.
3. **The count is honest**: plays per session, session length, features reached, tier hits, and whether the
   player came back. If we cannot count it, we do not crown it.
4. **The popular one becomes the template**, and the others stay in the library — "similar rules to the
   popular games" is what a library is for.
5. **Every variant ships with its maths worked out in a table like §4**, before a single strip is drawn.

## 6. WHAT IS NOT TAKEN FROM 50 LIONS

- **not the 94.71%.** Ours is 95.00% on the certificate and we are not copying a nineteen-year-old number;
- **not the no-pay wild as our top symbol** — our prized card is a card, it does work;
- **not the gamble feature.** A double-or-nothing press after a win is a compliance problem in a kids'
  machine and a bad idea in any machine that wants to be gentle at the start.
