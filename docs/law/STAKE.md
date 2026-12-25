# THE STAKE — price per rung, rungs played, and a product that is exact every time

  LOCKED 2026-12-09 by Barticus ("each variation is a multiple of the other represented in Kcoins &
  the math NEEDS to be flawless EVERY TIME"). Cited by W14, W15, W16. Bounded by MONEY-LINE.md (no
  cash-out, transfer or purchase path in v0) and by THE-SET.md (the same maths at every rung).

## 0. HIS BRIEF

  "Spin is the middle button & there is 2 types of raises or lowers — no1 is the price per line, so
  in real terms its 25c 50c $1 $1.50 etc in increments, ours should be in the 10s of 1000s as they
  are not real coins for now; and on the opposite side should be the amount of lines per spin, and
  up or down should raise or lower the amount of lines per spin; each variation is a multiple of the
  other represented in Kcoins & the math NEEDS to be flawless EVERY TIME."

## 1. TWO VARIABLES, AND THE PRODUCT IS THE STAKE

  LEFT OF SPIN — PRICE PER RUNG. What one rung costs.
  RIGHT OF SPIN — RUNGS PLAYED. How many are bought this spin.
  THE STAKE = PRICE × RUNGS, and nothing else. No service charge, no rounding, no minimum, no
  "house edge in the arithmetic". Two integers in, one integer out.

  "LINES" IS THE WRONG WORD FOR THIS MACHINE AND IT MUST NOT BE BUILT. A line machine pays on 1..20
  fixed lines; this machine is 243-ways, where every position on every reel is in play and the
  count is 3^k. So the right-hand variable is THE RUNGS (1 · 3 · 9 · 27 · 81 · 243), W15's subject,
  and a rung is a real purchase: fewer rungs cost proportionally less and pay proportionally less.
  Calling it "lines" would be a lie in the mouth of the machine, and it is the kind of lie a
  regulator reads as an attempt.

## 2. THE MONEY TYPE — integers, and a minimum coin that makes exactness possible

    ALL MONEY IS AN INTEGER COUNT OF KTOKENS (renamed 2026-12-13 from Koin/KCoin — CURRENCY.md). u64. No f32, no f64, no decimal library, no "%.2f",
    anywhere in the money path: wallet, stake, award, pool, slip, ledger.

  And the unit that makes exactness possible:

    THE MINIMUM COIN. The smallest award the machine can make is 1 Kcoin, and THE PAYTABLE IS STORED
    IN INTEGER MINIMUM COINS AT THE SMALLEST PRICE. Every price is a whole multiple of the minimum
    coin; every award is a whole number of minimum coins; so scaling by price and by rungs multiplies
    integers and stays an integer, always, at every reachable combination.

  That single decision is the whole of "flawless every time". Take it away — store a multiplier as
  0.975, hold a pay as 7.5 coins, let a float anywhere near the ledger — and the machine is off by a
  coin, silently, forever, and no amount of testing finds it because the tests compute the same way
  the bug does.

  CI MUST GREP THE MONEY PATH FOR FLOATS, exactly as it greps for a cash-out path (MONEY-LINE §4):
  a float in ledger.zig is a finding, not a style note.

## 3. THE TWO LADDERS

    PRICE (per rung)   1 · 2 · 5 · 10 · 20 · 50 · 100   × THE MINIMUM COIN
                       A multiple ladder, not an arithmetical one: every step is a whole multiple
                       of the coin, and every rung is a number a person recognises from money —
                       1, 2, 5, 10, 20, 50, 100 is how prices have been written since coinage.
    RUNGS (per spin)   1 · 3 · 9 · 27 · 81 · 243
                       The ways ladder, 3^k for k = 0..5. W15 owns the reel geometry of each rung
                       and the integer edge that makes the intermediate rungs honest.

  Seven prices and six rungs is 42 reachable stakes. EVERY ONE OF THEM MUST BE EXACT and every one
  of them must be affordable-or-greyed (§6). Forty-two combinations is small enough to exhaustively
  test, so they are exhaustively tested — the whole matrix, every combination, in CI.

## 4. THE PRODUCT IS EXACT, AND THE RETURN IS THE SAME AT EVERY RUNG

    stake = price × rungs                      exact, integer, computed once per change
    award = price × award_units_at_243         exact, integer, and award_units is a paytable integer
    RTP   = Σawards / Σstakes                  IDENTICAL AT EVERY (price, rungs) — within the same
                                               tolerance the enumeration already uses, and it must be
                                               identical because the game is LINEAR in rungs: buying
                                               1/243 of the rungs buys 1/243 of the return.

  AND IT IS PROVED, NOT ASSERTED. W5 already enumerates 3.2 million slips to prove 92.03%. This law
  adds the requirement that the enumeration is run AT 1 RUNG AND AT 243 RUNGS (and at 27 as the
  honest middle) and the RTP agrees at all three. A rung whose return drifts is a rung that is either
  a maths bug or a hidden edge, and both are the same crime: a number that is not the number.

  REQUIRED CHECKS, all machine-measured:
    a) for all 42 combinations, stake == price * rungs, exactly, asserted in CI;
    b) the award at rung k equals exactly k/243 of the award at 243, for every winning slip, integer
       arithmetic, no remainder — the paytable must be built so this is TRUE, and a pack whose
       paytable cannot satisfy it is invalid;
    c) RTP at 1, 27 and 243 within the enumeration's tolerance of each other;
    d) no overflow: the largest reachable stake and award fit in u64 with room to square them (the
       grand pool is a sum of stakes, and sums of stakes get big).

## 5. THE FIGURE SHOWS THE MULTIPLICATION

  With ONE variable a single number was enough (KGCONTROLS §4.1). With TWO it is not, because a
  player cannot verify a product he was never shown. So THE FIGURE carries the arithmetic:

        ┌─────────────────────────────┐
        │      243  ×  1,000          │   small, one line, the factors in stake order
        │        243,000              │   LARGE — the stake of the next press
        └─────────────────────────────┘

  "SO NOBODY CAN SAY I DIDN'T KNOW I WAS BETTING THAT MUCH": the big number is the answer and the
  small line is the proof of it. A person who can read "243 × 1,000" cannot be surprised by
  243,000, and a person who cannot read numbers hears the multiplication spoken in the same breath
  as the total (G9's one vocabulary: "two hundred forty three rungs at one thousand, two hundred
  forty three thousand").

  THE FIGURE IS THE STAKE, NOT THE PRICE. The price lives on its pill; the stake lives above SPIN.
  A pill that showed the price in the figure's seat would be the exact mistake this law exists to
  prevent — the number you read would be one 243rd of the number you spent.

## 6. AFFORDABILITY — the warning tell, the hard stop, and the two ways to be over

  AMENDED 2026-12-09 (Barticus: "the Spin goes warning orange if the selected amount is above the
  users available Kcoins & the movement is refused, hard stops on the over amount in the warning
  colour, and the warning colour goes back OFF after a down press").

  THERE ARE TWO WAYS TO BE OVER, AND BOTH ARE HANDLED:

    1. MOVING OVER. An up press that would push the stake past the balance is REFUSED: the value does
       not move, the pill takes the warning tell, and the reason is said in words ("not enough Kcoins
       for 2,000 at 243"). The ladder HARD-STOPS THERE — no wrap to the bottom, because a wrap is how a
       person leaps from the cheapest bet to the dearest without meaning to, and no silent clamp.
    2. FALLING OVER. A loss can leave the balance below a stake that was legal a moment ago. The stake
       is NOT auto-reduced (that is the machine deciding how much of your money to spend) and it is NOT
       cleared behind the player's back; instead SPIN TAKES THE WARNING TELL and refuses, in words, and
       the player downs the stake or the rungs themselves.

  THE TELL IS PERSISTENT WHILE TRUE AND CLEARS ON THE FIRST PRESS THAT HELPS. It does not blink, does
  not pulse, does not time out: it is a state, not a notification. The first press that moves the stake
  back inside the balance — down on either ladder — clears it. His words: "the warning colour goes back
  OFF after a down press."

  AND THE COLOUR NEVER CARRIES THE MEANING ALONE (house rule): the warning is amber AND a different
  hairline on the same pill AND a spoken sentence, so a greyscale screen or a screen reader gets the
  whole message from the non-colour tells.

  WHAT IS STILL TRUE FROM BEFORE: a stake the balance cannot cover is never hidden (a hidden option is a
  lie about what the machine offers) and never silently reduced. Pressing SPIN at an unaffordable stake
  is refused with the reason in words — never a silent nothing, never a spin at a lower stake.

  AND THE BALANCE RULE THIS DEPENDS ON: the stake leaves at the press and the award arrives at clear
  (KGCONTROLS §4.0b), so the balance is always spendable money and the comparison above is always
  against money that exists.
    AND THE BALANCE IS A PACK PARAMETER WITH A SANITY CHECK: the pack must state a starting balance
    that buys between 200 and 500 spins at the DEFAULT stake (the lowest price at the highest rung,
    which is the machine's natural default). A pack that cannot be played for an evening is a pack
    that ships broken; a pack whose balance makes the maximum stake trivial is a pack that turned
    money into a shrug.

## 7. THE FIVE PILLS THIS PRODUCES (bar layout: KGCONTROLS §3)

    [ SOUNDS ]   [ PRICE ]   [ SPIN ]   [ RUNGS ]   [ SPEED? ]

  His ruling, exactly: one variable either side of SPIN, so a change of stake is one press out, ↑/↓,
  one press back, then the middle. The far-left pill is SOUNDS (his: "the MUTE you are using can
  become 'Sounds'"). The far-right pill is THE ONE OPEN SEAT, and KGCONTROLS §3 carries the argument
  and the recommendation; it is marked pending his word.

## 8. THE KOIN AND THE PEG — NOT DECIDED HERE, AND WHY

  His words: "ours should be in the 10s of 1000s as they are not real coins for now & maybe $5AUD
  buys $1Kidul something, not sure on the name yet".

  So: Kcoins are abstract units, fine-grained, and the ladders are in thousands — that is a
  PRESENTATION decision and it is already satisfied by the minimum coin being a few thousand Kcoins
  in the pack. But THE PEG IS NOT A PRESENTATION DECISION. "$5 AUD buys $1" is a currency promise,
  and a currency promise is a legal instrument: it needs a licence, a counterparty, a reserve and a
  jurisdiction. Recording it here as a question, not a law, and noting the plain consequence: with
  MONEY-LINE §4 in force — no cash-out, no transfer, no purchase path in v0 — the peg is decorative
  until a licence exists, and a decorative exchange rate printed on a gambling machine is a
  representation about value. It must not appear on the glass until it is true.

## 9. WHAT THIS DOES NOT DO

  It does not change the paytable, the wheel weights or the RTP. It does not add a third variable, a
  "max bet", a gamble feature, or a service charge. It adds no currency and mints nothing.

## 10. ACCEPTANCE

    a) 42 combinations, stake == price × rungs, exhaustive, in CI (§4a);
    b) rung linearity: award(k) == k/243 · award(243) exactly, every winning slip, no remainder (§4b);
    c) RTP identical at 1, 27 and 243 by enumeration (§4c);
    d) the money path contains no float, proven by grep in CI (§2);
    e) the FIGURE shows the factors and the product, and a stranger reads "243 × 1,000" and states
        the stake without hesitating (§5);
    f) an unaffordable stake is greyed, unpressable, and refuses with a reason in words (§6);
    g) the pack's starting balance buys 200–500 spins at the default stake, checked at load (§6).
