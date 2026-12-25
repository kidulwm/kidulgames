# THE RAILS AND THE DAY PASS — four currencies, one honest door

  LOCKED 2026-12-13 by Barticus, in the room. Bounded by MONEY-LINE.md (no money, v0), STAKE.md
  (integers), DAY.md (the civil day), RANK.md (what a bonus pays into) and KIDULCHAIN.md (who settles).

## 1. THE FOUR RAILS — and they are four, not one

Every previous confusion in this house was one word doing two jobs. There are four, and only one of them
is ever bought:

| rail | what it is | bought? | valued? | lifetime | who may hold it |
|---|---|---|---|---|---|
| **KTOKEN** | the local game's play unit. Staked per spin (STAKE.md). | YES — as TIME only, never as a stake | no | one civil day, then dead | the kid's own machine and account |
| **KCHIP** | the Kasino's play unit, when the Kasino exists | as TIME only, under licence | no, and no cash-out | session / plan | an adult account, licensed venue rules |
| **KCOIN** | the production value coin, on the kidulchain-derived ledger, when we go online | N/A — never in this machine | yes, eventually | forever | exchange-listed, regulated, audited |
| **SHOW CREDIT** | the HandWallet's display. A scoreboard with a story. | NEVER | **nothing, to anyone but the user** | forever (it is a display) | the account it belongs to |

Three rules hold the whole thing up:

  1. **Money buys TIME, and only time.** A day pass sells a civil day of play. It never sells a stake,
     never sells a balance, never sells a chip for value. (Same discipline the Kasino will need; it is
     the one thing that keeps both lanes lawful: selling PLAYTIME is an arcade, selling CHIPS is a wager.)
  2. **Nothing converts upward.** SHOW CREDIT cannot become a KTOKEN. A KTOKEN cannot become a KCHIP. A
     KCHIP cannot become a KCOIN. Every door is one-way, and each one-way door is a refusal in code, not a
     policy in a document.
  3. **The KCOIN does not exist yet, and no copy may imply it does.** The local game never mentions a
     token, a chain, a market or a price. The kidulchain is a session journal (KIDULCHAIN.md), not a
     ledger of value, and the word "blockchain" does not appear in anything a customer sees.

**NAMING, SETTLED 2026-12-13:** what MONEY-LINE.md and STAKE.md called a *Kcoin* / *Koin* is now a
**KTOKEN**. The name KCOIN is reserved for the production value coin so that it can never be used loosely
about a scoreboard. Where an older document still says Koin, read KTOKEN.

## 2. SHOW CREDIT — his words, made law

  "100% non stakable, just show credit that means nothing to anyone but the user."

Therefore:

  - SHOW CREDIT is **never staked**, never wagered, never lost, never bought, never transferred, never
    converted. It only ever goes up, and only from a settled event (a badge ceremony, a jackpot, a
    capped loyalty rebate).
  - It **buys nothing** — not a pack, not a skin, not a seat, not a shortcut. Packs unlock by RANK,
    and RANK is earned by badges. If show credit could buy art, it would have a price, and a scoreboard
    with a price is money wearing a hat.
  - It is displayed as whole credits with no currency mark, no decimals, no dollar sign — ever. (The
    build refuses to render `$` or a decimal point in any credit string: an existing test, kept.)
  - Its whole purpose is the one he named: **it means something to the person who earned it.** Bragging
    rights, a number that remembers what you did. Nothing more, and nothing less.

## 3. THE DAY PASS — $5 for a day, and the arithmetic that makes it true

**What we sell is a quiet day for a parent, not attention from a child.** The pass buys one civil day of
play on a machine we do not run, with a security model we are still hardening. Our marginal cost of a
day played is zero. The five dollars is research money, and we say so internally.

**The price is defensible because the maths says what a day costs to DELIVER.** Tokens are show-credit,
so the honest free-play parameter set is generous — and it must be a *named* variant, never the Kasino's.

Derived (bet 20 tokens, 9.7 s cycle, `spins = bankroll / (bet x (1 - RTP))`):

    RTP     tokens/hour    hours on 500 tokens    6 h needs (tokens)    at 100 tokens/$1
    95.0%   371            1.3                    2,227                 $22.27
    97.0%   223            2.2                    1,336                 $13.36
    98.0%   148            3.4                    891                   $8.91
    99.0%    74            6.7                    445                   $4.45      <-- the day pass
    99.5%    37            13.5                   223                   $2.23

  **THE RULING: the free-play variant is FB-1, RTP 99.0%.** At bet 20 that is 74 tokens an hour, so a
  six-hour day consumes ~445 tokens — five dollars at the 100-tokens-per-dollar peg, with a thin margin
  that is exactly the research fund. At bet 5 a day costs under a dollar of play; at bet 50 it costs $11,
  so **the pass is priced at the mid-ladder bet and the top of the ladder is what the pass's margin
  subsidises.** Re-derive per machine and print the figure; never copy it between games.

  What this REPLACES: last night's shelving figure (bet 50, PROFILE B, ~173 chips per promised minute =>
  $5 = 15 promised minutes, ~37 typical minutes). Same formula, different premise. The premise changed
  because the token stopped being a thing you could run out of: at 99% RTP and a pass that refills, the
  constraint is the DAY, not the bankroll.

  **FB-1 is not a Kasino parameter set and may never be one.** A real-money machine lives at 85-92% under
  a certificate. FB-1 exists because the tokens are worth nothing; the moment a token is worth anything,
  FB-1 is not merely wrong, it is an offence. Two variants, two names, two certificates, never merged.

## 4. HOW A PASS TRAVELS — the QR code, and why there is no server

    BUY      a parent buys a day. We hand back a PASS CODE: {serial, wallet, date, tier, issuer_sig}.
    SCAN     the machine's wallet reads the QR, verifies the signature against our public key, checks
             the serial is unused and the date is today, and credits the day.
    BIND     on first use the serial is bound to that wallet key. A photographed code handed to a
             second child fails: different wallet, no credit.
    REMOTE   "we can remotely add coins" is the same object — we send a pass code. No account, no
             login, no server, no subscription, no auto-renew.
    EXPIRE   the civil day ends and the pass ends with it (DAY.md). Nothing rolls over. There is no
             balance to grind, hoard or lose.

Offline verification is the whole point: a signature we can check without a network means **zero running
cost** and zero customer data. It also makes the pass the most attractive thing in the room to forge,
which is why it is in the threat model: forged signature, replayed serial, shared code, backdated date,
patched wallet clock. Each one is a test (KIDULCHAIN.md S6-adjacent), and each one a bug bounty if a kid
finds it.

## 5. WHAT WE REFUSE — again, because money words creep

    no auto-renew, no subscription trap, no expiring-credit pressure on a child
    no "top up to keep playing" during a session — a pass is bought before, not sold mid-spin
    no purchase path in the game binary at all: the wallet holds passes, the game knows nothing of money
    no "$" on the glass; the pass price lives on the pass, never on the machine
    no marketing to children — the customer is the parent, in writing, in every channel
    no streak, badge or rank that can be bought, paused or accelerated with money

## 6. THE TWO BUSINESSES, ONE MACHINE

    CHILD MINDING    $5/day. Kids play, kids earn, kids attack the wallet. We sell a quiet day and buy
                     security research with it. This is the lane that ships first, because it needs no
                     licence of any kind: no stake of value, no prize of value, no purchase of chips.
    OLD PEOPLE MINDING   the same machine, the same rails, later — the Kasino lane. It is the same
                     product aimed at the other end of life, and it needs everything the first lane
                     does not: an adult account, a licensed operator, a certified maths variant, harm
                     minimisation, and money that a regulator can see. The rails are already built for
                     it (S1); only the doors change, and every door is one-way in both lanes.

**The sentence that keeps both honest:** the free lane is generous because the tokens are worthless, and
the paid lane is lawful because the tokens stay worthless while the money buys time. Change either half
and the other becomes a lie.
