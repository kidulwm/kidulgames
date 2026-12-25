# THE AUSTRALIAN RULES — sourced, and three corrections to what we believed (2026-12-09)

  All figures from work/W3-rtp/CITATIONS.md (49 sourced rows) and MATHS.md (417 lines), enumerated
  by work/W3-rtp/sim/reef_rtp.py. Nothing here is legal advice.

## 1. THE 70% IS DEAD

  Barticus' belief: "they have to pay out 70% of the profit". The number appears in no instrument.
  The statutory minimum return to player is **85%** in the three states checked.

    NSW  Gaming Machines Regulation 2019 cl 11(2) — "not less than 85%". Hotels and clubs IDENTICAL.
    VIC  Gambling Regulation Act 2003 s 3.6.1(2)(a) — "not less than 85%", venue-level, calendar year.
    QLD  "between 85% and 92%" over the machine's lifetime (Business Queensland guidance; Gambling
         Help Queensland). Casinos: 85% or higher.

## 2. THE HOTEL/CLUB SPLIT DOES NOT EXIST

  CORRECTION: I told him we would report hotel and club minimums separately. They are the same
  number in NSW and VIC. The real split in Australian EGM law is VENUES vs CASINOS, not hotels vs
  clubs. W3's docket instructions were wrong on this point; the citations are right.

## 3. "RTP IS A FLOOR, NOT A CEILING" IS FALSE IN QUEENSLAND

  CORRECTION: I told him paying more is free of legal consequence. In QLD it is not — 92% is a
  CEILING for clubs and hotels, not just a floor, and a machine that returns more would be outside
  the permitted band. In NSW and VIC there is effectively no ceiling (VIC's parameter table shows a
  99.99% maximum).

  AND THE ECONOMICS ARE NOT FREE EITHER. W3's design pays 90.03%, five points over the floor.
  That is 33.5% of gross revenue — roughly $50,000 per machine-year at one million spins. It is
  affordable today for one reason only: **KCoin is not money**. The moment it is, "payout more to
  keep her happy" is a five-figure annual gift per machine, and in QLD it is also illegal.

## 4. THE MACHINE — IDENTIFIED, WITH ONE HOLE

  Class: **Aristocrat "Pompeii"**, Reel Power, 5x3, 243 ways. The chant is documented: a male
  chorus sings "Veni, Vidi, Vici" when gold coins land on the first three reels (Penn Museum,
  Expedition 50(2), 2008).

  THE HOLE: Aristocrat's own help text gives multipliers of 3x (wild reels 1-3), 5x (reel 5) and
  15x (both) — **no 4x**. Barticus remembers 4x and 5x. We therefore keep a 2x-5x ladder (his
  numbers all fit) and record the 4x as OUR CARD, not as Pompeii's. If he plays it again and
  photographs the help screen, we settle it in one minute.

## 5. CRYPTO BUYS NOTHING LEGALLY

  No payment-rail loophole. NSW defines the offence by device and prize; QLD by the act of play and
  the amount bet; licensing attaches to venue and machine regardless of rail. Online is worse:
  Interactive Gambling Act 2001 s 15 prohibits these services to Australians, and since 11 June 2024
  digital currency is a banned payment method for online wagering. AML/CTF: a gaming venue is a
  reporting entity (s 6 Table 3) and VASPs must register with AUSTRAC from 31 March 2026 — two
  regulated parties, not zero.

## 6. AGED CARE: NO PATHWAY

  NSW s 56(1), QLD s 56 and VIC approved-premises rules all require a liquor or hospitality
  licence for premises where gaming machines operate. A nursing home is not a gaming venue and
  cannot become one by installing a cabinet. **Build the game, not the machine** — token play in a
  lounge is lawful precisely because nothing is staked.


## 8. THE TOP PRIZE MUST BE ATTAINABLE

  MATHS.md claimed a theoretical maximum of 1,866.24x bet (a full screen of whales). The Zig
  evaluator walked all 3,200,000 combinations and measured the real maximum: **62.784x** (62,784
  credits at a 1,000 bet). The reason is simple and was missed: the whale appears on reels 1, 3 and 5
  only, so a screen full of whales cannot occur. The arithmetic ceiling is a fantasy that the strip
  layout forbids.

  RULE: the Electronic Game Information, and anything printed on the glass, states the ATTAINABLE
  maximum, not the arithmetic ceiling. A top prize nobody can win is misleading information, and
  misleading information on a gaming machine is an offence in its own right — a different offence
  from operating without a licence, and one we could commit even with tokens, in a brochure.

  THE TOP PRIZE IS ONE PAID SPIN, FEATURE INCLUDED. W9-max settled the whole figure with a witness,
  not an argument: 48,536 (the richest four-scatter trigger grid, enumerated) + 62,784 x 69 (fifteen
  free games, each on the top grid, ladder 2+3+4+5x12) = **4,380,632 credits = 4,380.632x at a 1,000
  bet**. Witness: paid spin at stops {17,17,17,17,16} pays 48,536, then every free game at {7,7,7,7,7}
  with multipliers 2,3,4,5x12. A re-walk of all 3,200,000 found 2 trigger grids and 1 free grid that
  achieve it. The naive sum (62,784 + 4,332,096 = 4,394.880x) is the only overstatement available,
  because a triggering grid must show four scatters and therefore cannot also be the top base grid —
  that 0.325% is exactly the kind of lie arithmetic tells when nobody checks.

  So the glass prints 4,380.632x ONE PAID SPIN INCL. FEATURE as the top prize, and 62.784x as BASE
  GAME ALONE — labelled NOT THE TOP PRIZE. The smaller true number may never be dressed as the bigger
  one, in either direction.

  TWO CONDITIONS ON THAT NUMBER. First, A WITNESS OR IT IS A BOUND: any top-prize figure on the glass
  must come with a reachable configuration that produces it, printed in the proof log. An upper bound
  multiplied out of two maxima is exactly the error this whole section exists to prevent. Second, THE
  ODDS SIT BESIDE THE NUMBER: this prize is 1.65e-104, so the INFO screen prints "odds 1 in 10 to the
  104: reachable, and nobody will ever see it". A number that cannot be won in the life of the
  universe is true and legal, but a player told only the number has been misled by omission.

  THE PRIZE-CAP WALL (recorded before it bites): at a 1,000-credit bet — our ladder's top, 5 dollars
  if a credit were ever worth half a cent — this top prize pays $21,903, which is outside a $10,000
  maximum-prize cap of the kind several Australian regimes impose. Tokens make that academic today.
  The day a credit is worth anything, THIS CERTIFIED MATHS CANNOT SHIP in a capped jurisdiction: the
  bet ladder's top must come down, or the feature's ceiling must, and either way the enumeration is
  re-proved and the certificate reissued. No slider is touched without a new certificate.

  If we want a big number on the glass, we change the strips so it is reachable, and then the whole
  enumeration is re-proved and the certificate reissued. We do not print the fantasy.

  This is what the "enumerate everything" test earns: a Monte Carlo would never surface a prize that
  is never won, because it is never won.

## 8a. THE CAP — 17,000X, AND WHY IT IS NOT THE TOP PRIZE (ruled by Barticus, 2026-12-23)

  "We never pay out more than we have" is a rule about the CEILING against the BANK, not the average
  against the RTP. The Pompeii card climb (b99911c) moved the feature's own ceiling from 69 to 223 over
  fifteen games, which moved the top prize from 4,380.632X to **14,049.368X** — 3.2x, at a probability
  of 10^-103.8. The average did not move: this is tail, not generosity.

  RULED: the cap is **17,000X per paid spin**, applied once at settlement.

  THREE NUMBERS, AND THEY ARE NOT INTERCHANGEABLE:

    the ceiling   14,049.368X   what the maths can pay. Enumerated, certified by W9. THIS is what the
                                glass states, because §8 says the top prize must be attainable.
    the cap       17,000X       what the bank may be asked for. Above the ceiling on purpose.
    the bank      >= 17,000X    what the house must hold to keep the promise. At a 1,000-credit bet
                                (1 credit = 1 cent, so $10) that is $170,000 in the worst case.

  A cap BELOW a reachable win truncates it — a lie in the other direction, and it makes the ceiling no
  longer the ceiling. A cap ABOVE the ceiling advertises an unattainable prize — the offence §8 names.
  So the cap must sit above the ceiling and be printed as a bound, never as a prize.

  WHAT THIS COST, IN THE TREE, FOR FOUR DAYS: the glass drew "4,380.6X" from the retired ladder while
  the engine paid against 14,049.368X. Understating the top prize 3.2x is the same offence as
  overstating it. The number is now read from paytable.TOP_PRIZE_CEILING_CREDITS, and W9 fails its own
  witness if the ceiling ever exceeds the cap.

## 8b. THE ALLOWANCE, THE MINT, AND WHY THE TOP PRIZE IS PAYABLE (2026-12-23)

  Question put: 14,049.368X against a 1,240 daily allowance is roughly eleven thousand times the whole
  day's pool. Is the machine promising something it cannot pay?

  No — and the reason is already LOCKED law, not new generosity. MONEY-LINE §6: the bank never empties.
  A press that would be refused for a short till first fills it from the session's mint, and every fill is
  COUNTED as a ledger term (`credits + staked == start + won + minted`). The token is worth nothing, so
  the mint can make good on any certified prize. The top prize is therefore not bounded by the pool: it
  is bounded by the CEILING (14,049.368X), CAPPED at 17,000X (8a), and PAID by the mint.

  What the glass owes is not a smaller prize — it is the truth about its size:

  1. the prize in X of BET, derived from the constant the payout path uses (8a);
  2. THE ODDS BESIDE IT — 1 in 10^103.8, certified by W9's witness. A true number with its odds hidden
     is still misleading by omission;
  3. the allowance and the civil day on the info page, so a parent sees the DAY, not just the prize;
  4. the stake clamp the wallet already enforces: a bet can never exceed the balance.

  AND ONE REFUSAL: the prize is never expressed as a multiple of the allowance. That framing invites a
  comparison the machine cannot honour in spirit even when it can in arithmetic.

## 9. THE FEATURE LADDER — MATHS WINS, PRESENTATION FOLLOWS

  The docket, and the CEO in conversation, said "three words, then exactly two cards, 4x then 5x".
  The maths says the multiplier ladder applies PER FREE GAME, and that is the only model that yields
  the 31.56% feature contribution. Maths wins; a presentation note is not a law of nature.

  PRESENTATION RULING: the feature ENTERS on the three words, then the multiplier climbs as a card
  sequence across the free games, so 4x and 5x remain the memorable visible beats the owner
  remembers. The player sees cards climbing; the machine uses the ladder. Nothing is misrepresented:
  the card shown is the multiplier actually in force.

## 10. WHAT THIS FIXES IN THE PRODUCT

  * v0 stays token-only; that is not caution, it is the only lawful path into the room we want.
  * The published RTP we print on the glass is 90.03% (enumerated exactly over 3.2M combinations,
    re-derived by Monte Carlo) — above the floor, under QLD's ceiling, and honest.
  * If he ever wants real value, the design has to move to a licensed venue in a state whose band
    permits the rate we chose, or lower the rate to fit QLD.
