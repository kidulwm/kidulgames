# CONNECTIONS AND BET — the ladder, and the law that cannot be broken (LOCKED 2026-12-09)

  His words:

    "there should be options for 'extra connections' so a low token spin has to get the
    1 line accross the center to win & the more connections that can get added cost more
    tokens BUT gives you more chances to win >>> incrementally all the way to where 1 of
    the same anywhere on each column wins BUT cost alot more to play >>>> & then you have
    the option to bet '1/4 all the way to 50X the major prize ALSO costing alot more per
    push >>>> big risk = big reward >>>> BUT THE HOUSE ALWAYS WINS or it dies >>>> so all
    payouts are calculated to payout only after recieving the full 100% of the 70% we give
    back, & that MUST BE LAW that can NOT be broken at ALL COST"

## 1. WHAT THE LADDER IS

  Two independent ladders on one machine, and they are different questions:

    CONNECTIONS   how MANY ways a symbol can win  — 1 line ... 243 ways
    BET           how MUCH rides on the push      — 1/4 ... 50X the major prize

  RUNG 1, the cheapest, and it is the rung a child can explain: ONE LINE STRAIGHT ACROSS
  THE CENTRE. Three of a kind on the middle row, left to right, and you are paid. Nothing
  above, nothing below, no diagonal, no scatter. That is the "low token spin".

  RUNG MAX: one of the same symbol ANYWHERE ON EACH COLUMN wins — the all-ways rung, 243
  ways on a 5x3. It is the most chances money can buy and it is priced as such.

  IN BETWEEN, incrementally, and each rung is priced by what it is worth. The rung list is
  DATA (a table of line sets), not a formula with a taste in it, so it can be tuned
  without touching the evaluator.

  THE COST RISES WITH EVERY RUNG. That is not a design choice, it is the invariant in §3:
  a rung that adds chances without adding cost is a hole in the house's return, and the
  law in §3 forbids one.

## 2. THE BET TIER — over the top of the ladder, not instead of it

  The tier multiplies BOTH the stake and every payout by the same number: 1/4, 1/2, 1,
  2, 5, 10, 25, 50. The major prize multiplies with it, so "50X" is honest — the top tier
  really does carry fifty times the prize, and fifty times the price.

  BIG RISK = BIG REWARD, exactly and only: the variance per push rises with the tier and
  with the rung, and the expected return does not move by a credit. That sentence is the
  whole of the player's bargain and it is provable (§3), not a marketing claim.

## 3. THE HOUSE ALWAYS WINS — the theorem, and why it cannot be broken

  Let Ω be the outcome space of one push at rung r (the reel stops, uniformly over the
  strips), p(ω) the probability of an outcome, and pay(ω) the credits the paytable returns
  for it. Everything below is arithmetic over a FINITE space, so it is exact, not sampled.

  E[r] = Σ_ω p(ω) · pay_r(ω)            expected credits returned by one base-tier push

  (i)  SCALE INVARIANCE. If payouts are multiplied by m and the stake by m, then
       RTP(m) = (m·E) / (m·Cost) = E/Cost = RTP(1). For ANY m > 0, including 1/4 and 50.
       So no bet tier can change the return, ever. This is one line of algebra and it is
       the reason the tier ladder is safe.

  (ii) DERIVED STAKES. The stake for a rung is not chosen, it is SOLVED:

           Cost[r] = E[r] / R           with R = THE RETURN PERCENTAGE (this law: 0.70)

       so RTP[r] = E[r] / Cost[r] = R for every rung by construction — not by monitoring,
       not by audit, by construction. A new rung cannot be added without its price being
       computed, and a hand-picked price is exactly the failure this law exists to stop.

  (iii) THE ONLY FREE VARIABLE IS THE PAYTABLE. The player's freedoms (rung, tier,
       nothing else) are all inside (i) and (ii). So the machine's whole risk lives in
       one place: the pay(symbol, k) table. Solve it once, guard it forever.

  THE COROLLARY HE ASKED FOR, in his words: "the house always wins or it dies". The house
  takes 30% of turnover at EVERY setting — one line, or 243 ways, one credit or fifty
  major prizes — because 100% is collected and 70% is returned, structurally. There is no
  configuration a player can reach that pays the house less than 30%, and no configuration
  a paytable edit can push over 70% without the guard refusing the machine.

  AND "PAYOUTS ... ONLY AFTER RECIEVING THE FULL 100%": the stake is debited and made
  DURABLE before any win may be credited (W4's wallet already heals a torn record; this
  is the same rule at the game level). No payout can be computed against a push that has
  not been paid for. Free games pay because their triggering push was paid for; a feature
  is a payout of a collected stake, never a promise against one.

## 4. THE GUARD — the law as a test, not a paragraph

  A machine may not take a stake until it has proved its own return. The guard:

    * enumerates E[r] for EVERY rung over the full outcome space (no sampling)
    * computes Cost[r] = E[r] / R and rounds to whole credits
    * requires |E[r]/Cost[r] - R| <= 0.0001 for every rung and every tier
    * if a rung fails on rounding, it adjusts THE PAYS for that rung — the paytable
      absorbs the error, the price never does
    * runs inside `kig build test`, and the game REFUSES TO START if the loaded pack
      fails it

  "at ALL COST" means the refusal is the feature: a build that cannot prove 70% on the
  glass does not open a wallet.

## 5. THE CARRIED DEBT — 90.0308% and 70% are both true, and only one may lead

  Written here rather than quietly re-derived, because two laws now disagree and the
  guard prints both sides so nobody has to trust a memory:

    MATHS.md + W7-evaluator   PROVEN_TOTAL_RTP = 0.900308   at a FIXED 1,000-credit stake
    THIS LAW                  R = 0.70

  They conflict only because MATHS.md CHOSE a price (BET = 1000) and then measured. This
  law says the price is not a taste, it is E/R — so the same paytable can satisfy it.

    READ A — DERIVED STAKE (default, and the law's own reading). The paytable stays
      exactly as W7 proved it; the PRICE of the 243-ways push rises from 1,000 to
      E/0.70, and every rung is priced the same way. Nothing is re-solved, no payout
      number moves, and 90.0308% becomes a fact about a price we no longer charge.
      Recommended: it changes a price, not a paytable, and prices are the only thing
      this law gives the house.

    READ B — RE-SOLVED PAYS. Keep the 1,000-credit price and scale every pay by
      0.70 / 0.900308 = 0.77751. But pays are WHOLE CREDITS, so this is a SEARCH, not a
      multiply: a fractional scale breaks every pay into a rounding problem, which means
      the paytable, W7's proof, W9's top prize and W8's glass all move.

  Ruling needed, one word: A or B. Until he says, nothing is re-solved and the guard
  refuses to let the machine open with a bare 70% claim and no arithmetic behind it.
  A wrong paytable is a money bug; a silent reconciliation of two laws is a crime.

## 6. WHAT THIS LAW DOES NOT DECIDE

  The rung list itself (which line sets, how many rungs, their names on the glass). The
  reference's "Lines - 12 +" suggests the player sees a LINE COUNT; ours may read
  "CONNECTIONS 1 / 5 / 25 / 243". That is a presentation decision for the bar, and it
  belongs to KGCONTROLS.md §3 once the rung table exists.
