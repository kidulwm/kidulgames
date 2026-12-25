# THE KIDULCHAIN — the session journal, the HandWallet, and the gauntlet that pays

  LOCKED 2026-12-13 by Barticus, in the room. Bounded by MONEY-LINE.md (no money), RANK.md (badges and
  bonuses), STAKE.md (integers only) and DAY.md (the daily plan).

## 0. HIS BRIEF

  "not on a blockchain BUT on a kidulchain, a simplified version, where the blocks are recorded per
  session & discarded as the end of it — a temp blockchain log of game history that gets reset when
  entered, totally run on the host machine, & delete the personal blockchain history at the exit — BUT
  the user's coins can stay in their HandWallet ... both will be a good test to see if the kids manage
  to game our system before we go online ... get many eyes on it to test the security while it is just
  a local game and wallet."

> **Identity law lives in DRIVE.md.** Who may play, whose state it is, and what the machine may
> remember are answered there; this document answers what the session's working paper looks like.

## 1. WHAT IT IS — named honestly

A **hash-linked journal of one session**, written by one process on one machine. No peers, no
consensus, no network, no token, no NFT, no governance. The name is used because the *shape* is the
shape (blocks, hashes, a head) and because it is ours; it is never used to imply a blockchain's
guarantees, and no copy ever will.

    A BLOCKCHAIN WITHOUT STRANGERS IS A RECEIPT. Ours is a receipt chain, and its value is that a
    forged coin cannot be made to look like a settled one.

## 2. LIFETIME — born at entry, dead at exit

    ENTRY     genesis block: session id, machine id, rank, wallet handle, opening balance,
              the commit of the session's randomness source, monotonic clock origin.
    EACH ROUND one block: index, prev_hash, round digest, stake, award, badge events, monotonic
              timestamp, and the wallet's MAC over the block.
    HEAD      the current head hash is shown on the audit line — the same line that already carries
              the machine's identity. The player can see the chain moving.
    EXIT      the journal is DESTROYED: closed, unlinked, and the file's bytes overwritten where the
              filesystem allows it; where it does not, it lived in memory or tmpfs and never touches
              the disk at all. A receipt survives (S4). Nothing else does.

The reset is not a cleanup afterthought — it is the design. There is no history to leak, subvert or
mine, because there is no history.

## 3. WHO SETTLES — the wallet, never the game

This is the whole security model in one line:

    THE GAME ASKS. THE WALLET SETTLES. THE GAME NEVER MINTS.

  - The wallet daemon holds the **reserve** and the **bonus pool**, and the key that MACs blocks.
  - At round start the wallet issues a per-round nonce/commit. The game must return an outcome that
    answers it. The wallet re-derives the award from the certified integer paytable — it does not
    trust a number the game hands it.
  - The wallet writes the block, applies the award, and reports the new head. A game process that is
    killed, patched, or replaced can therefore waste a round; it cannot create a coin.
  - Badges are evaluated by the wallet against its own settlement records. A game cannot award itself
    a badge, exactly as it cannot award itself a jackpot.

## 4. THE RECEIPT — what survives, and why that is enough

    { session, machine, rank, blocks, opening, closing, chain_head, wallet_sig }

Signed by the wallet. It says: *this wallet closed this session with this total, after this many
settled blocks, ending in this hash.* It contains no game history, no times, no stake detail — a
personal log is precisely what we promised not to keep. The receipt's job is to make the wallet total
auditable without retaining the player's session.

Personal history in the journal dies at exit. The coin, and the proof that the coin was settled, do not.

## 5. TWO BALANCES, AND WHY THEY CANNOT BE ONE

    PLAY        the daily balance (DAY.md). Granted, staked per STAKE.md, resets on the plan. It is
                the CHIP rail: playtime, not property. Dead-ish by design.
    HANDWALLET  the durable balance. Earned only — badge ceremonies, jackpots, capped loyalty rebate.
                Never staked, never bought, never cashed out, never transferred off this house's keys.
                It holds SHOW CREDIT (CURRENCY.md S2): 100% non-stakable, buys nothing at all, and
                means something to exactly one person — the one who earned it.

They must never merge. A Play balance that becomes durable value is stored value; a HandWallet balance
that can be staked is a wager. Both are one careless function away at all times, so the wallet refuses
the operation at the API — not in the UI, not in a flag.

*This is the one structural change to MONEY-LINE v0 and it is not a loosening: the coin becomes durable
ONLY as a non-cashable, non-stakeable cosmetic credit, and the daily balance stays exactly as it was.*

## 6. THE THREAT MODEL — a kid will try all of this, and that is the point

| # | attack | the wallet's answer |
|---|---|---|
| 1 | edit the wallet file | signed values; a copied/edit wallet fails verification and is refused, not repaired |
| 2 | hand-write a kidulchain | the MAC needs the wallet's key; a chain the game wrote is not a chain |
| 3 | replay an old session | session id + nonce + monotonic origin; a replayed block has a stale commit |
| 4 | change the clock | elapsed time uses a monotonic origin, never wall clock; a wall-clock jump is logged and ignored |
| 5 | kill the wallet mid-round | the round is lost, not minted; recovery reopens at the last receipt |
| 6 | run two instances | one lock per wallet handle; the second is refused, not merged |
| 7 | copy another kid's wallet | per-wallet key; a foreign wallet is a foreign wallet and cannot be spent here |
| 8 | screenshot/forge a receipt | receipt is signed and reconstructible from the wallet's own record; a fake fails |
| 9 | patch the engine's paytable | the wallet re-derives from its certified copy; the engine's number is ignored |
| 10 | a patched engine claims a badge | badges are wallet-evaluated against settlements only |
| 11 | free-spin or autoplay loop | neither exists in the engine; a patched loop still needs wallet settlements |
| 12 | pull the plug to dodge a loss | a loss is a settlement too; recovery reopens at the receipt |

## 7. THE SHERIFF'S BADGE — hacking is progression

A proven attack is worth more than a thousand clean spins, so the ladder pays for it: a **SECURITY**
badge family, awarded by the wallet on a confirmed finding (a reproducible note plus the artefact),
paid through the normal bonus ceremony. The kids who break it are the reason we can go online later,
and they should be the ones on the wall at rank 12.

## 8. THE GATES BEFORE THIS EVER SEES A NETWORK

    1. chain verifies end to end, and one flipped byte is detected                      (test)
    2. deletion proven: after exit, no journal file exists anywhere on the drive         (test)
    3. crash mid-session: recovery reopens at the last receipt, no double credit          (test)
    4. clock move, file copy, second instance, patched engine: each refuses, with a test (test)
    5. the bonus ceremony cannot be triggered by a losing play-ledger spin                (test)
    6. a full kids' session: coins earned, journal gone, wallet survives, receipt matches (field)
    7. at least one finding from a kid, reproduced and closed                            (field)

Until 1-7 pass, the word "blockchain" does not appear in any public copy, and nothing about this
machine is reachable from outside the room.

## 9. WHAT IT IS NOT

    not a blockchain      one writer, no consensus, no peers, no mining, no token
    not a wallet chain    the wallet is the ledger; the chain is the session's working paper
    not permanent         it dies at exit, by design, and that is the feature
    not a market          no price, no trade, no cash-out, no transfer off this house's keys
