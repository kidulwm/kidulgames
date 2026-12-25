# THE RANK — levels, badges, and a bonus that looks exactly like a win

  LOCKED 2026-12-13 by Barticus, in the room. Bounded by MONEY-LINE.md (no money, no purchase, no
  cash-out), STAKE.md (price x rungs, integers), PACKS.md (a machine is a pack), THE-SET.md (one maths,
  many faces) and KIDULCHAIN.md (where the coin is actually booked).

## 0. HIS BRIEF

  "the most important thing about gaming ... it is still the same thing that all games die without ...
  achievement & level advancements ... a loyalty bonus for the kids games that their account gets the
  coin credited in same format that the pokies pay out & same payout ratios ... levels give you bigger
  & better pokies & that is for us once the template is flawless every time ... just a new skin & raise
  the jackpots ... the gambling cohorts would already have the blueprint to what is addictive
  achievements & the gaming companies have the blueprints for engagement via levels & progression, so
  we need to merge the two."

## 1. THE TWO BLUEPRINTS, NAMED — TAKE, OR REFUSE

Both industries solved this and neither told the truth about it. Here is the whole merge in one table.
The middle column is what the machine does; the right column is the harm it exists to prevent.

| mechanism | industry name | our ruling | why |
|---|---|---|---|
| spin anticipation | "time on device" | TAKE, honest | it is the machine's nature; the animation tells the truth |
| variable reinforcement | variable-ratio schedule | TAKE, slow | keep the rhythm, never the speed: cycle >= 5 s, no autoplay, no turbo |
| near-miss clustering | "near-miss weighting" | REFUSE | weighting strips so the jackpot sits one stop off turns a loss into a story; shuffle so a near miss is chance-only and publish the strips |
| losses disguised as wins | LDW | REFUSE the staging, keep the maths | a sub-stake return is a credit and a lit line, never a WIN banner, sound or count-up |
| comps on turnover | loyalty / players club | REFUSE as the engine, ALLOW capped | a rebate that scales with spend pays the house's best customers for harm; ours is capped (S4) and can never be the main road to a rank |
| jackpot ladders | linked / tiered jackpots | TAKE | this IS the level system — the ladder is the reason to keep playing |
| free spins | feature | TAKE | bounded, sequential, no buy-in |
| XP curves and prestige | RPG progression | TAKE | the ladder of ranks, the sawtooth of stars |
| mastery and collections | completionism | TAKE | the honest version of "one more" — skill and coverage, not money |
| daily quests and expiring streaks | FOMO retention | REFUSE | a streak that punishes absence is a hook on a child's evening; returning is welcomed, never ransomed |
| session-length optimisation | "time on device" | REFUSE | see S8; the measure of success is a game they leave satisfied, not one they cannot leave |

**The one sentence the merge turns on:** the gambling side knows how to make the *next spin* feel
inevitable; the gaming side knows how to make *ten hours* feel like progress. We want the ten hours. So
the spin is a machine, and the progression is a ladder — and the ladder is never for sale.

## 2. THE INVERSION — rank is earned by PROOF, never by spend

Venue loyalty accrues by spend: sit longer, spend more, get more. That is the mechanism that turns a
players club into a harm.

Ours inverts it:

    RANK RISES ONLY ON BADGES. BADGES ARE EARNED ONLY BY PROOF OF PLAY.
    NO AMOUNT OF TURNOVER BUYS A RANK. NO AMOUNT OF SITTING BUYS A RANK. NOTHING IS FOR SALE.

A rank therefore measures how much of the machine a player has *seen and mastered* — not how long they
stayed and not what they staked. It is the only form of loyalty that a parent can be glad their kid
has, and it is the same ladder a 60-year-old Granny climbs and enjoys.

## 3. THE LADDER — twelve ranks, and what a rank actually unlocks

    RANK   NAME          XP    +GAP  REQUIREMENT SHAPE                    UNLOCKS
    1      Beginner        0      -   entry                                MATH-1 base stand
    2      Regular        40    +40   any 2 badges                         + 2nd pack (skin)
    3      Sharp          80    +40   a mastery badge with 1 star          + jackpot tier 2
    4      Collector     130    +50   the first collection set             + collection tab, set completion
    5      Seasoned      200    +70   any 6 badges                         + jackpot tier 3
    6      Veteran       270    +70   a mastery badge with 2 stars         + bonus-round stand (feature skin)
    7      Adept         350    +80   any 2 families represented           + jackpot tier 4
    8      Honed         440    +90   any 12 badges                        + the daily tournament seat
    9      Champion      530    +90   a rank-7 badge with 1 star           + jackpot tier 5
    10     Master        620    +90   any 3 families represented           + prestige skin set
    11     Elder         800   +180   rank 10 + collection complete        + jackpot tier 6 (top)
    12     Ratu          960   +160   every family, every set              + the house stand, your name on the wall

  AMENDED 2026-12-13 by G1 (W23), with the proof as the evidence: the first cut put "any 3 families" at
  rank 6 under a 285-XP threshold, and the validator showed that gate forces 470 XP — a cliff, not a
  ladder. The family gates moved to ranks 7/10 where the XP actually sits, and the two collection gates
  stayed at the top. The thresholds and shapes above are the ones `tools/rank-table` walks and passes:
  every rank's shape spans its own threshold, the top rank is attainable from the published catalogue
  (1,030 XP available, 960 needed), and LOYALTY (40 XP) can never carry more than the smallest rank step.

Ranks unlock **content and ceilings**, never stake and never odds. STAKE.md is untouched: price x rungs
is the same ladder at every rank. A rank may never raise the maximum bet, the RTP or the hit rate.

## 4. BADGES — four families, and the rule that stops them becoming a grind

    FIRST       discovery: the first spin, the first feature, the first 100x, the first perfect set.
    MASTERY     skill: hit a named target, clear a skill game, complete a stand without a miss.
    COLLECTION  coverage: every card face seen, every pack played, every sound heard.
    LOYALTY     return: sessions across separate days, a set finished across a week.

Two rules make this stop at "rewarding" and never reach "compulsive":

  1. **Every badge is one-time XP. Only STARS repeat** — capped at three — so no badge can be farmed by
     volume. XP is never awarded for a spin, only for a badge.
  2. **The LOYALTY family is capped in value, not just in frequency** — a daily rebate of 0.25% of
     turnover, ceiling 50 koin/day, and it may never contribute more than the smallest share of a rank
     requirement. It is a thank-you, not a treadmill.

## 5. THE BONUS CEREMONY — paid in pokie format, at pokie ratios

A badge completing is a *moment*, and it is paid like the machine pays:

  - the machine runs **the same award presentation as a line win** — the payline art, the credit
    count-up, the sound at the award's tier, in the same place on the glass;
  - the coin is credited to the **HAND WALLET** as a settlement block (KIDULCHAIN.md), never to PLAY;
  - the amount is drawn from the **published bonus ladder**, expressed in minimum coins:

        1 star   10 x minimum stake
        2 stars  20 x
        3 stars  50 x
        rank up  100 x

  - the copy says **BONUS**, never WIN. Shape and sound may match a payout; the word may not lie. A
    bonus is never awarded on a losing play-ledger spin — that would be LDW entering through the
    achievement door, and it does not.

The ladder above is a starting band to be derived and printed like the RTP band, not quoted as law from
memory. Bonus coin comes from a published reserve; when it is empty the ceremony says so ("POOL
UNFUNDED") exactly as the machine already must.

## 6. THE STAND CONTRACT — the answer to "just a new skin and raise the jackpots"

A new machine is **three** knobs, not two, and only one of them is art:

    SKIN          a pack directory: card faces, sounds, theme. MATH-1 underneath, untouched.
    JACKPOT TIER  a POOL ceiling — funding rule and published reserve — not a paytable row.
    RANK GATE     which rank may play it.

**The jackpot must live in the pool, never in the paytable.** This is the one trap in the brief. A
jackpot as a paytable multiplier is a maths change: it needs its own certification, its own RTP proof
and — in Queensland — it collides with the 92% ceiling. A jackpot as a funded pool with a published
ceiling and a funding percentage keeps **one maths certificate across every tier and every skin
forever**. That is how "the template is flawless every time" becomes true: the maths is frozen once,
and a new game is a pack, a pool tier and a door.

## 7. HOW A RANK RISES — mechanically

The wallet returns the account's rank; the engine reads it at stand entry and loads the variant. Rank
rises when the badge ledger crosses the requirement in S3 — evaluated by the wallet, not the game, and
written as a settlement block. Nothing in the engine may raise a rank locally; a rank is account state
that survives exactly like coin does.

## 8. WHAT WE REFUSE — and this list is law, not taste

    no purchase path, no cash-out, no transfer, no market value        (MONEY-LINE)
    cycle >= 5 s, no autoplay, no turbo, no unattended spin            (speed is the strongest harm)
    no near-miss weighting; strips shuffled and published
    no LDW staging; no bonus that pays for a loss
    no streak that punishes absence, no expiring FOMO timer
    no rank, jackpot or feature that can be bought
    success is measured by a session a player is happy to leave

## 9. THE FIRST STANDS — fruit is the proof the architecture is right

    FRUIT STAND      a pack on MATH-1: fruit faces, fruit sounds. The popularity test and the
                     commercially recognisable door — and, per THE-SET, the proof that a new machine
                     really is just a pack.
    FRUIT SLICE      a skill stand, not a pokie: badges for slicing, no stake, no rungs. It is the
                     recruitment hook and it pays the FIRST and MASTERY families without turning a
                     fruit game into a wager.
    Then STANDS 3..6 are skins + pool tiers, and the whole point of this file is that none of them
    needs a maths conversation.
