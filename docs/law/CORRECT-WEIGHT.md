# CORRECT WEIGHT — no money moves on an unproven result

  LOCKED 2026-12-09 by Barticus. Cited by W18. Bounded by MONEY-LINE.md (v0 has no value then
  MONEY-LINE §4 forbids building a cash-out path) and by THE-SET.md §6 (a pool cannot be paid
  twice). This file is the proof side of both.

## 0. HIS BRIEF, VERBATIM

  "no taking/withdrawls until 'correct weight' in horse racing >>> so it may show a pending
  'warning color until cryptographically proven' to be the correct result in our case >>> as this
  when real with real money will have to be 'able to be proven by us' before we payout any 'asks
  from a linked app' & varifiable with the users keys >>> & any of our other networking & security
  measures >>>> eg: a variation of our to be Kchat xmpp encryption protocols & the users keys if
  needed 'at the start of a session' & failovers if a network drops 'to not take a jackpot that is
  not connected to the system so that we cant give it out 2 or more times' so a 'warning if dropped
  ASAP it is not connected' for the 'real deal'"

## 1. THE PRINCIPLE, AND IT IS ONE LINE

  THE BOARD MAY SHOW A RESULT BEFORE IT IS OFFICIAL; THE MONEY IS NOT YOURS UNTIL IT IS. At the
  races the numbers can go up while the stewards are still deciding, and the jockey cannot weigh in
  out of order. So here: a win can be SHOWN while it is still PENDING, and nothing leaves the
  machine on the strength of a number nobody has proven.

  AND PENDING IS NOT DECORATION. It appears only when a proof is genuinely outstanding — a pool
  that has not been reserved, a machine that cannot attest itself, a link that has dropped. In v0 a
  local win is proven in the same process that computed it, so it is never pending for show. A
  machine that manufactures pending states to feel important has built a lie with a nice colour.

## 2. THE THREE STATES OF A WIN, AND ONE NUMBER

  One element on the glass carries the amount. It does not move, duplicate or re-enter; only its
  INK and its WORD change as the proof completes. Same object, three states — the CFC discipline
  applied to truth.

    state      word            ink              balance    count-up   jingle   links
    SHOWN      —               win ink          unchanged  on paid    on paid  lit
    PENDING    PENDING + why   pending ink      unchanged  NEVER      NEVER    lit
    CLEARED    —               win ink          moves      runs       plays    lit
    VOID       VOID            calm ink         stake back none       none     off

  THE JINGLE IS A PROMISE, SO IT PLAYS WHEN THE MONEY IS BANKED, NEVER WHEN THE NUMBER APPEARS. A
  count-up is also a promise: it counts into the balance, so it cannot start before the credit is
  the player's. A pending win shows a still figure in pending ink with its reason in words.

  A LINK STILL LIGHTS ON PENDING, because a lit link has always meant "this line paid" — it did pay,
  the payment is not yet cleared. CARDS-AND-LINKS §3 R1 is untouched: lit renders the verdict, and
  the verdict is real. What is not yet real is the balance.

## 3. THE SLIP — the record that can be weighed

  Every spin emits ONE slip, canonically encoded, and it is the only thing that can ever be
  attested or paid. Fields, all of them, no optional extras:

    protocol version        machine id            session id (the handshake's, §8)
    spin index              monotonic per machine, never reused, never reordered
    maths variant id+hash   pack id+hash          engine build hash
    rung                    stake                 the five reel stops (5 x 3 positions)
    the seed                commitment before the spin, the seed itself after
    the award               lines/ways, the pays, the total
    the pools               before and after, and the claim id if one was raised

  If any of it is missing, the slip is not a slip and cannot be paid. A record that cannot be
  replayed is a receipt, and a receipt is what a machine shows you when it has nothing to prove.

## 4. THE PROOF — two halves, and neither is optional

  PROVABLE BY US: REPLAY AT n = 1. The house already proves RTP by enumerating 3.2M slips
  (W7's guard). Proving one spin is that same machine with one slip: replay it through the
  evaluator, recompute the pays from the stops and the variant, and require agreement TO THE
  CREDIT. Not "close", not "within rounding" — equal, or it is not the correct weight.

  VERIFIABLE BY THEM: COMMIT, THEN REVEAL. At session start the machine publishes H(seed); the seed
  is revealed when the session ends. Anyone holding the slips and the reveal can replay the whole
  session without trusting a single word the machine says. That is what "cryptographically proven"
  means here, and it is the only thing it means: recomputable, by someone who does not trust us.

  SIGNATURE SCHEME: the house's, which is kidulkey's — the slip is signed by the machine's key,
  issued under the signing root. THIS FILE DOES NOT INVENT A SCHEME. Two signature schemes in one
  house is a bug wearing a standard's name, and it is how a machine ends up unable to prove the
  only thing it exists to prove.

  KEY ABSENT, PROOF ABSENT: if the machine's key material is unavailable, the machine says so and
  runs as DEMO — no pools, no clearance, no pretence of attestation. An unprovable machine that
  quietly keeps paying is the exact failure this law exists to prevent.

## 5. THE PENDING INK — a warning, and it survives greyscale

  One new pack key, `pending_color`, read from the same nine-key chain and never a private colour:

    pending ink   muted amber-grey, house default #A8803C, the tenth key
    win ink       unchanged — the ink a proved, banked win has always used
    calm ink      VOID and any inert state

  THREE SIGNALS, IN THIS ORDER OF RELIABILITY: the WORD ("PENDING", and the reason in plain
  words), the still figure, and the colour. If the state cannot be read in greyscale, in braille or
  by a player who does not see colour, the colour was never the signal — it was the decoration.

  ON CLEARANCE THE SAME ELEMENT CROSSFADES pending ink → win ink over 220 ms and THEN counts up.
  The amount never jumps position, never re-enters as a second object, and never appears twice.
  The beat between the two inks is the "correct weight" moment, and it is visible on purpose: the
  player is being told, in the only language a machine has, that the number just became official.

  AND PENDING SAYS WHY, ALWAYS: "PENDING — POOL NOT CONFIRMED", "PENDING — NOT CONNECTED",
  "PENDING — CHECKING PROOF". A pending with no reason is indistinguishable from a machine that
  has lost the plot, and the player cannot tell whether to wait or to complain.

## 6. THE POOL — reserve first, grant second, and never twice

  A jackpot is not a bigger win; it is a liability shared with every other machine in the pool, so
  it takes two phases and every one of them is about the double-pay he named:

    1. CLAIM     the machine raises claim id = H(machine id || session id || spin index) and asks
                 the authority to RESERVE that amount for that claim.
    2. ACK       the authority records the reservation and signs an acknowledgement.
    3. GRANT     only on a valid ACK does the machine clear the win and move the credit.
    4. EXPIRE    a reservation never confirmed expires, the reservation is released, and the SPIN
                 IS VOID — the stake goes back. It never becomes a hopeful jackpot held forever.

  FOUR RULES THAT MAKE "TWICE" IMPOSSIBLE:

    IDEMPOTENT CLAIM ID   the same claim id can only ever resolve to the same award. A retry after
                          a dropped link gets the original reservation back, not a second one. This
                          is the actual double-pay vector, and it is closed by construction, not by
                          care.
    MONOTONIC SPIN INDEX  the authority refuses a claim whose index it has already seen from that
                          machine, so a cloned machine key replaying old wins is refused at the
                          door.
    RESERVE BEFORE GRANT  the machine cannot pay what the authority has not reserved. Paying first
                          and reconciling later is how a pool pays twice and then argues about it.
    EXACTLY ONE OWNER     one claim belongs to one machine and one session. Two machines in a
                          partition cannot both hold the same award.

  THIS IS THE SAME MACHINERY IN v0. The pools are a scoreboard while KCoin is valueless (THE-SET
  §6), but the reservation, the ACK, the idempotence and the monotonic index are all built and
  proved NOW, because a licence authorises a payout — it does not retro-fit a double-pay hazard.

## 7. WHEN THE NETWORK DROPS — and it will

    DETECT AND SAY, WITHIN ONE HEARTBEAT (2 s): the banner carries "NOT CONNECTED" in pending ink,
    and a dropped link is never discovered by the player first.

    POOLS CLOSE IMMEDIATELY: no pool-bearing stake is taken while the authority is unreachable.
    The rung is not offered — the machine does not sell a ticket to a draw it cannot enter. This is
    the only honest answer to "don't take a jackpot that is not connected": don't take the stake
    either.

    LOCAL PLAY MAY CONTINUE, and any win in that window is PENDING, stacked with its claim id.
    Nothing clears by a later, unrelated connection: a pending win is matched by claim id or it
    stays pending. A reconnect is not an acquittal.

    FAILOVER IS knetd's BUSINESS, NOT THIS FILE'S. This law only requires that a drop is announced
    within the heartbeat and that no pool award can be claimed across an absence. The transport
    lives with the organs that own it (OWNERSHIP LAW).

  ### 7.1 THE KWEB IS THE FAILOVER, ONE DAY — recorded, NOT NOW

  His words, 2026-12-09: "the pending should be linked to the kweb as failover, if another user has
  a krouter nearby they can still be considered real if we can cryptographically 100% prove it is
  who it says it is, with a batman reticulum stuff added to krouter, so if the fibre stops it can hop
  to the neighbours krouter for uptime — the real kweb in place — so not for now."

  So: a BATMAN/Reticulum-flavoured mesh on the krouter, a nearby peer's router carrying our traffic
  when the fibre is gone. NOT BUILT IN v0 AND NOT IN THIS DOCKET. When that day comes, four
  conditions, and every one of them is about not letting convenience become truth:

    1. PROXIMITY IS NOT AUTHORITY. A neighbour's krouter may CARRY traffic; it can never GRANT an
       award. The reservation in §6 still comes from the authority. Relayed bytes are not an
       acquittal, and a stranger's router is a wire, not a witness.
    2. SESSION CONTINUITY, NOT A NEW SESSION. The hop must preserve the SAME bound session (§8) —
       machine key plus user key. A hop that rebinds is a new session, and the pending wins stay
       pending, correctly, because they belong to the old one.
    3. THE COUNTER STILL COUNTS. Monotonic spin index and idempotent claim ids survive a hop. A mesh
       that loses ordering is a mesh that pays twice.
    4. PROOF TRAVELS, TRUST DOESN'T. A slip and a reveal can cross a stranger's router; the stranger
       can forge nothing, because the signature is the machine's and the replay is public. That is
       the whole reason this is safe to want.

  AND THE HONEST LIMIT: a mesh buys UPTIME, NEVER CERTAINTY. "Not connected" may one day read
  "connected via a stranger", which is exactly why the ink stays pending until the AUTHORITY
  acknowledges — and why the machine must say WHICH PATH cleared it, so a hop is visible rather than
  invisible. An invisible failover is a silent trust decision.

## 8. SESSION BINDING — the handshake at the start, not the signature at the end

  A slip is evidence about a MACHINE and a SESSION; it is not evidence about a person until the
  session is bound to that person's key. So at session start:

    * the session opens with an authenticated key exchange over the transport that will be KChat's
      — the same E2E family, not a new one, and its cryptography is the crypto tentacle's law, not
      this file's invention;
    * the exchange binds an ephemeral session key to the USER's key and the MACHINE's key, so every
      slip in that session is attributable to both ends;
    * per the two-keys law (kidulkey's docs/law/two-keys.md): the POCKET key authenticates the session and may SPEND the
      allowance; the DRAW key holds the root, and no session credential can move rooted value.

  THAT SPLIT IS WHY A SESSION KEY IS SAFE TO HOLD: the worst a stolen session gets is the allowance
  the pocket key already carried, and the draw key is not in the room.

  NO NEW CRYPTO IS WRITTEN HERE. If this file needs a primitive the crypto tentacle does not have,
  the primitive is wrong, not the tentacle.

## 9. ASKS FROM A LINKED APP — the shape, and the fence

  The shape, recorded so the licensed version is a licence away rather than a rewrite (MONEY-LINE
  §2's own standard):

    1. the linked app submits a SIGNED ASK: amount, destination, nonce, session id, and the claim
       ids it believes it is claiming — signed by the user's key;
    2. we verify the ask against the user's key, and we verify every claim id is PROVEN and
       CLEARED and UNSPENT;
    3. one nonce, one ask, one payment — an ask is consumed or refused, never partly executed;
    4. an ask can only reach value we can prove, which is the whole point of §2 to §6. There is no
       path by which an unproven result becomes a transfer.

  AND THE FENCE, WHICH IS NOT MINE TO MOVE: MONEY-LINE §4. Building the ask, the transfer, the
  cash-out or the value movement is OUT OF DOCKET until Barticus rules that KCoin carries value, at
  which point this file is replaced by a licensed-operator design with a regulator's name at the
  top. Until then a "payout" in this system is the local wallet's credit settling, and nothing
  leaves the machine.

## 10. WHAT THIS DOES NOT DO

  It does not change a paytable, a strip, a weight or a trigger — the maths is CONNECTIONS-AND-BET
  and MATH-1's, untouched. It does not licence anything. It does not add a control to the glass;
  the pending state lives on the win banner that already exists (KGCONTROLS §4), and it adds no
  pill, no bar and no node to the ring (THE-RING).

## 11. PROOF — how we will know it is built

    a) replay at n = 1: for any slip, the evaluator recomputes the total and it EQUALS the slip's,
       to the credit, asserted in the suite over a generated corpus, not one lucky example;
    b) a slip missing ANY field of §3 is refused, and a refused slip cannot be paid;
    c) commit-then-reveal: H(seed) at session start, seed at end, and a replay from the published
       seed alone reproduces the session's slips exactly;
    d) a pending win never moves the balance, never counts up, never jingles — asserted by watching
       the wallet and the event bus, not by eye;
    e) pending survives greyscale and braille: the word is present whenever the state is, in every
       render;
    f) the same claim id, submitted twice, resolves to ONE award — the second returns the original
       reservation, and the pool's balance moved once;
    g) a claim whose spin index the authority has already seen is REFUSED;
    h) with the authority unreachable, a pool-bearing rung cannot be staked, and the banner says
       NOT CONNECTED within 2 s;
    i) a machine with no key material runs DEMO and its wins never clear;
    j) no build contains a cash-out, transfer or purchase path (grep-level, in CI, per MONEY-LINE §4).
