# THE EMERALD MINT — why credit cannot be made twice, and why we can show you the code

  LOCKED 2026-12-13 by Barticus, in the room. Extends the EMERALD STANDARD (KidulWM/docs/law/
  provenance.md §7: keys are DERIVED, never issued) from keys to CREDIT. Bounded by CURRENCY.md (four
  rails), KIDULCHAIN.md (who settles), RANK.md (what a badge pays) and the kidulKey family
  (KidulWM/docs/law/kidulkey.md: ROOT cold, SYSTEM resident, PERSONAL in the hand).

## 0. HIS BRIEF

  "the user will need a hybrid crypto wallet & that is what gets credited — we have the user key to verify
  things, so the tokens won't need to be on any blockchain, but we need to verify on our end that the
  tokens can't be generated any other way ... how can we make it so no black market for tokens can happen
  — not because we want to stop anything but because we want security so good it can't be duplicated ...
  back to my old OMEMO for everything and the kidulKey to ensure it is the person ... how can we make it
  non-duplicatable but also open sourced, if we can? ... so how do we ensure the game and the hand/wallet
  are the only ones in the conversation, and only we can add tokens if they purchase extra time."

## 1. THE ANSWER IN ONE LINE

  **Nothing can be made un-copyable. A *name* can be made un-impersonable, and an *amount* can be made
  un-increasable without a signature you do not hold. So we make the wallet an identity, not a file —
  and then a copied file is the same wallet, not a richer one.**

The diamond standard says: trust our hardening, and please don't look. The emerald standard says: here is
the code, here are the vectors, run them yourself — because a design that only works while hidden is a
design that fails the day someone hiding-proofs it. Our layers must each answer the question
provenance.md already asks: **what does this stop if the attacker sees everything?**

## 2. FIVE KEYS, FIVE JOBS, NEVER ONE KEY DOING TWO

    ROOT       kidulKey, cold. CERTIFIES the issuer and the batch. Never signs a voucher, never sees a
               session, never derives anything a box could rebuild. Loses nothing if a shop box falls.
    ISSUER     SYSTEM tier, one per minting authority and per epoch (e.g. `issuer/2026-q4`). Signs
               VOUCHERS and MACHINE CERTS. Bounded before it is trusted: ROOT grants it a serial RANGE
               and a date window, so a stolen issuer key can mint only inside a range that is already
               published and already short.
    MACHINE    SYSTEM tier, one per games box. Certified by the ISSUER together with the hash of its
               engine binary. Co-signs every settlement. Cannot mint a voucher.
    WALLET     per account, DERIVED (never issued) from the box's identity seed per provenance §7:
               `sub_seed = HKDF-SHA256(identity_seed, "", "kidul/v1/account/" || account_id)`. Private
               half never leaves the device keystore, never travels, never appears in a pass, a receipt
               or a log. One identity, one wallet.
    SESSION    ephemeral, per entry, ratcheted. Never stored, never derived from the wallet key, dies
               with the session chain.

The rule that makes the hierarchy worth having: **the thing that can create value is never the thing that
is online.** The wallet can hold and spend; the machine can settle; only the issuer can mint, and the issuer
is a bounded, strikable key; only the root can appoint an issuer, and the root never touches a screen.

## 3. THE MINT HAS TWO DOORS, AND NO WINDOWS

    DOOR 1  VOUCHER      issuer_sig over { serial, wallet_pk, date, tier, credits }
                         -> credit enters only into the wallet it NAMES, only on its date, only once.
    DOOR 2  SETTLEMENT   2-of-2 signature (machine + wallet) over { index, prev_head, round_digest,
                         stake, award, wallet_pk, machine_pk }
                         -> the only thing that moves credit during play. No award without the machine,
                            no stake without the wallet, no settlement without both.

There is no third door. A badge is a settlement. A jackpot is a settlement. A loyalty rebate is a
settlement. A pass is a voucher. If a proposed feature cannot be expressed as one of the two, it is not a
feature, it is a hole.

## 4. THE FOUR PROPERTIES, AND WHAT ENFORCES EACH

    UNFORGEABLE     you cannot create a voucher: Ed25519 under a key that never leaves the key or the
                    issuer's keystore, and a bounded range so a compromise is local and dated.
    NON-TRANSFERABLE a voucher names a wallet key. A pass photographed and handed to a second child fails
                    the binding before it fails anything else. There is no resale because there is no
                    transfer.
    INSEPARABLE     a wallet is an identity, not a file. Copying the wallet directory copies the person,
                    and a person is one person: the second live instance is refused by the single-instance
                    lock, and a second concurrent state is a FRONT RUN that the chain flags as a fork.
    NON-ROLLBACK    settlements are linked by head hash and strictly increasing index. Going back is a
                    rollback; going sideways is a fork. Both are refusals, and the fork is recorded — a
                    clone cannot be made "one block behind" and replayed.

**The honest limit, stated where everyone can read it:** on a box the player controls, bytes can be
copied and a display can be edited. Duplication of *credit* is therefore **detectable, not impossible** —
and because SHOW CREDIT buys nothing and cannot be staked, a clone has nothing to gain from it. When value
exists (KCOIN, online, later), the mint moves off the device to redemption against the issuer's serial
ledger. That is the boundary, and it is the boundary the two-lane plan already draws: the free lane ships
with detection, the paid lane ships with redemption.

## 5. OPEN SOURCE IS THE POINT, NOT THE CONCESSION

Kerckhoffs: a cipher must be secure when the enemy has the design. Our secret is a key, never a format.

  - Publish: the wire formats (`EMV1|…`, `EMS1|…`, `EMC1|…`), the key schedule, the vector set, the
    refusal suite, and a reproducible build.
  - Keep: the private halves, and nothing else.
  - The proof harness **is** the vector set: `kidulgames/proofs/emerald-mint/main.kig`, deterministic
    seeds, 18 checks, 0 failures — every refusal printed. A stranger rebuilds it with `kig build-exe` and
    gets byte-identical output. That is a claim a customer can check, and no closed system can offer it.

## 6. "ONLY THE GAME AND THE HAND, IN THE CONVERSATION"

The channel is a Unix socket in the runtime directory. Enforced, not promised:

  - `SO_PEERCRED` — the kernel tells the wallet the peer's UID and PID. No TCP, no listening port, no
    network syscall in either binary (refused at build by an import check, and at run by seccomp).
  - the peer must present the MACHINE key **and** the engine binary hash; the wallet accepts only a
    machine whose cert it holds (CERT `EMC1|machine_pk|bin_hash`). A patched engine can load the key and
    still fail: the cert names the binary, not the process.
  - one instance per wallet: an exclusive lock in the runtime dir. The second process is refused, not
    merged — because two live copies are a fork waiting to happen.
  - no secrets in argv, env or a file the game can read; the game never sees a voucher, only a credit
    number it is told to display.

## 7. OMEMO, DONE OUR WAY

The ratification the house already uses (crypto skill): the root signs the WHO, the box runs the WHAT.

  - the session channel is an X3DH-shaped handshake (ephemeral X25519 + prekey from the wallet) followed
    by a ratchet: every round's settlement is encrypted and MAC'd under a key that dies after use, so a
    captured socket write cannot be replayed into a second award.
  - the ratchet material is DENIABLE and transient; the root never sees it and never signs it (signing
    the WHAT would make the root a witness to play — a subpoena target, and a lie about deniability).
  - one standard, one code path, three faces later (mail, chat, calls) — the same substrate.

## 8. THE GATE — the suite IS the law

`proofs/emerald-mint` (18 checks) and the pass tests from W23 G2b must both be green on every build.

    REFUSED, always:         replayed serial · foreign wallet · tampered credits · impostor signature ·
                             stale date · one-sided settlement · rollback · fork · foreign machine award ·
                             settlement for another wallet · engine hash absent from the cert
    MUST SETTLE:             the honest voucher · the honest stake · the honest award · conservation
                             (vouchers + awards - stakes == balance, exactly, in integers)

A green build is one in which **nothing new is allowed.** If a change makes a refusal disappear, that is
the finding, and it is a bug even when the tests are green.

## 9. WHAT MUST NEVER HAPPEN

    no KCOIN, no "blockchain", no token price, no market in anything the customer can see
    no key material on any chain, ever (provenance §7: a chain holds commitments, never keys)
    no voucher that is not bound to a wallet, no settlement that is not 2-of-2
    no award path that skips the machine, no balance path that skips the chain
    no "fix" that makes a refusal disappear
