# KGAMES — the free side (LAW, 2026-12-12)

Barticus: "so the Kgames version first, then the kasino after that".

THE SPLIT IS THE SAFETY FEATURE (W15-KASINO). Two products from one engine, and their code paths do
not share a branch: the free side cannot inherit the money side's bugs, and the money side cannot
inherit the free side's freedoms.

## The free side's four laws

1. NO MONEY, EVER. Tokens come from the allowance and from wins. There is no purchase, no top-up by
   money, no transfer, no cash-out, no gift, and no second wallet. These are ABSENT, not disabled: there
   is no function to call.
2. NO WIRE. The free side never opens a connection. Proven by trace, not by promise: a 200-spin session
   makes zero network syscalls (work/W20-kgames/proof/wire.log). A TV with no cable plays the whole
   thing.
3. THE ALLOWANCE: 144,000 ceiling, +20,571 per civil day, first boot one ceiling, never past the
   ceiling, never backwards in time. `allowance.zig`, 11 tests.
4. THE SAME MATHS. Same strips, same paytable, same evaluator, same RTP as the cabinet (90.0308%
   enumerated). A free machine that pays differently is a different product and a lie.

## Why the allowance is shaped this way

Scarcity is the entertainment (maths.md 4). A balance that is always fully refunded is not scarce, so
nothing is worth coming back for; a monthly drip with no ceiling is a bank, so nothing is worth
playing for. A week of play at a ceiling, replenished a day at a time, is the shape that keeps a
player coming back tomorrow without ever letting her believe the tokens are money.

## What is owed next

    the card layer     tokens as one-of-a-kind NTP / crypto-art cards in their own SuperCell, tradable
                       with friends for no money (W15-KASINO, KGAMES)
    the ArtJar         a fired KidulPot mints a picture the child owns, chosen from a gallery
    the cabinet        kpoke does not build on 0.17-dev (cairo shim vs renderer) — separate docket
