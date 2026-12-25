# emerald-mint — the refusal suite

Proof harness for `docs/law/EMERALD-MINT.md`. Deterministic seeds, no allocator, no network, integers only.
It is the published vector set: rebuild it and you must get byte-identical output.

    ~/dev/aig/kig-out/bin/kig build-exe main.zig -femit-bin=emerald-mint -O ReleaseFast
    ./emerald-mint        # exit 0 = every refusal held

Expected:

    settled  voucher 500 credited to wallet A
    settled  serial 1001 now spent
    REFUSED  T1  replayed serial
    REFUSED  T2  voucher presented by a foreign wallet
    REFUSED  T3  tampered credits, issuer sig intact
    REFUSED  T4  forged with an impostor key
    REFUSED  T5  yesterday's pass
    settled  stake 20 settled, balance 480
    REFUSED  T6  settlement signed by the wallet only
    REFUSED  T7  rollback
    REFUSED  T8  fork: second copy settles at the same index
    REFUSED  T9  award minted by a foreign machine
    REFUSED  T10 settlement addressed to another wallet
    settled  stake 20 award 60 settled, balance 520
    REFUSED  T11 engine binary hash not in the issuer's cert
    settled  T12 the certified binary verifies
    settled  T13 conservation holds (520 == 500+60-40)
    REFUSED  T14 the ledger noticed the fork
    RESULT: 18 checks, 0 failures, fork_flagged=yes, balance=520, head=…

`T14` prints REFUSED on purpose: the fork was refused AND the ledger recorded that it happened, which
is the point of a chain that dies at exit — order and evidence, not consensus.

A green build is one in which nothing new is allowed. If a change makes a refusal disappear, that is a
bug even when the suite is green.
