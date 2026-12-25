# KEYBOOK.md — one seed, a published label grammar, and a key per scope

Frozen 2026-12-13. Barticus: *"we have a unique set of tools & separation that is screaming for something
to put all the dots together."* This is the glue, and it is deliberately dull: **there is no new primitive
in it.** Every part of Kidul Systems is a SCOPE, every scope's key is DERIVED from her seed by a label, and
anything that crosses a boundary is a sealed envelope. That is all. It is also the whole machine.

## 1. THE PROBLEM WITH DOTS

We had five working primitives and no glue:

    kidulKey     one seed, never leaves the metal
    verified boot the drive authenticates the machine
    the organ    seats and brigs; only it reaches the base system
    the drive    the person; no resident, no owner
    the verse    KRouter routing slots; no names on the wire

Each is sound. Nothing said how they relate, so every new feature would have invented its own answer and
the answers would drift. The keybook ends that by making them all the same shape.

## 2. ONE SEED, MANY SCOPES

    every key in the system = HKDF-SHA256(seed, "", "kidul/v<version>/<scope>")

    seed      on the kidulKey, always. It is the person. Losing it loses the identity, not the data.
    scope     a named part of her life: a partition, a tunnel, a rail, a group, a cell, a session.
    version   per-scope, starts at 1, bumped to revoke. A bump moves one scope and nothing else.

Consequences, each one a test rather than a promise (proven: `work/W23-rank/src/keybookproof.kig`,
**18 checks, 0 failures**):

    - no two scopes share a key (checked pairwise over all fourteen)
    - the same seed always derives the same book; a different seed moves every key
    - the show rail and the bank rail are different keys, and chaining from one does not reach the other
    - the browser brig and the mail brig are different keys; the browser's key does not open the mail store
    - a session key is a grandchild of the wallet key: it reaches its own session and nothing above it
    - a version bump moved exactly ONE scope out of fourteen, and her vault was untouched

## 3. THE LABEL GRAMMAR IS THE PRODUCT

The labels are not implementation detail; they are the thing we can publish, audit and teach:

    disk/head             plaintext: drive id, grammar version, one key-check value per scope
    disk/home             her files, saves, packs
    disk/vault            wallet state, receipts, badges, rank
    disk/cells            the cells she carries
    disk/brig/browser     the browser's store, mounted only inside the browser brig
    disk/brig/mail        the mail store, mounted only inside the mail brig
    disk/snap             snapshots of home and vault
    net/route/browser     the browser's own tunnel
    net/route/mail        the mail brig's own tunnel
    net/rendezvous        her slot on the KRouter
    money/show            the show-credit rail
    money/bank            the durable rail
    comms/group/<id>      a wolfpack table
    comms/dm              one-to-one

A child can read that table and know exactly what holds what. That is worth more than any amount of
cleverness, because it means "what can see my bank?" has a one-line answer: **only `money/bank`, and
nothing else has its key.**

## 4. THE DRIVE IS GENERATED FROM THE KEYBOOK

There is no partition scheme to maintain, because the scheme falls out of the scope list. A user drive:

    head    plaintext   drive id, grammar version, KCVs — opens nothing
    home    encrypted   her files · snapshotted
    vault   encrypted   wallet, receipts, badges, rank · snapshotted
    cells   encrypted   read-only after install
    brig    encrypted   two subvolumes, two keys: browser, mail · quota'd
    snap    encrypted   snapshots of home and vault · hers to roll back

    NO ROOT PARTITION. NO BOOT PARTITION. The base system lives on the television, signed and read-only.
    NO SWAP PARTITION, ever — swap on a drive writes her memory to disk, which is the one thing a drive
    must never hold. RAM uses zram and dies at power-off.

    THE BASE SYSTEM keeps the house's secrets and never a person's: the signed root image, and
    systemVault — machine seal, certified paytable hashes, pool reserve, roster state, device key.

## 5. THE HEAD IS PLAINTEXT ON PURPOSE

Any machine must be able to read a drive's head before it knows anything: the drive id, the grammar
version, and one **key-check value** per scope (HMAC under that scope's key over a fixed string). A KCV
proves a key fits without carrying one.

    the happy path   her key derives the book, checks every KCV, and the drive is hers. Everywhere.
    the hostile path a stranger's machine reads the head and learns nothing: no name, no balance, no
                     scope contents — only opaque check values it cannot invert.

So a drive without her key is a brick with a sticker on it, and a television that finds a drive learns
only that a drive is present.

## 6. THE BRIGS — AND THE DOORSTEP

The browser and the mail client are brigs, not seats with a network (Barticus, 2026-12-13: they are
already a brig for exactly this reason). Each brig:

    - holds ONE partition key and sees ONE store. It cannot enumerate the other brigs, her home or the
      vault, because it holds no key for them and mounts nothing else;
    - gets a FRESH connection: the organ asks the KRouter for a route per brig per session and hands it
      over. Two brigs never share a tunnel, so a leak in the browser doxes the browser, never the wallet;
    - loses everything at session end. Its store persists; its session does not.

**THE DOORSTEP RULE.** Nothing enters her home except through one verb, and that verb needs two things: the
source must be NAMED AND SIGNED, and she must press. A download that wants to become a file in `home` is
not a save — it is a move into her house, and the glass says so, in her words, with the source's name on it:

    "this came from <source>, signed by <who>. it wants to live in your home. allow?"

That is Barticus's "explicit messaging telling Granny that any move into her home MUST come from a trusted
source" — made mechanical, so it cannot be skipped by a web page, a game pack or a helpful update.

## 7. WHAT CROSSES A BOUNDARY IS A SEALED ENVELOPE

One shape for every crossing — disk to seat, brig to organ, drive to KRouter, drive to drive:

    ENVELOPE = { label, version, counter, ciphertext, signature }

    label+version   which scope may open it, decided by the sender and checkable by anyone
    counter         one-time, so a replay is a refusal and not a surprise
    ciphertext      sealed to the receiving scope's derived key
    signature       by the sending scope's key: who sent it, provably

The wallet, the roster, the group chat and the cell installer all use that one envelope. No component
invents its own hand-off, which is precisely how five primitives become one system.

## 8. THE VERSE — HER PART, AND NOBODY ELSE'S

    her key opens her book   every partition, every route, every group is a label under one seed
    KRouter routes SLOTS     it never sees a name, a balance or a group; it sees opaque handles and a roster
    a wolfpack table is a SCOPE   the host drive mints comms/group/<id>, the QR carries it to five phones,
                              and OMEMO-shaped messaging rides the envelope. KRouter carries ciphertext
                              and cannot read the table, which is why the table can be trusted
    leaving the table   the host bumps the version. One scope moves; her vault, her bank, her home do not.
                        No key server, no re-keying, no ceremony — and no "we still have your old key"
    a cell is a SCOPE   pens, brigs and planks each carry their own key, so a cell cannot read another
    playing bingo and chatting are different scopes   a game cannot read the chat and a chat cannot see
                              the chain: two keys, not two promises

## 9. THE WALLET IN THE MIDDLE OF IT

Barticus: *"Granny's key unlocks her part in the kidulVerse and the rest none the wiser."* Concretely:

    KTOKEN  training, time only, dies in a civil day        scope: money/show, version, day counter
    KCHIP   the Kasino rail, time only                     scope: money/show (a different book)
    KCOIN   production, never in this machine              scope: money/bank
    HAND    her hand wallet: show credit, buys nothing     scope: money/bank, display only
    SESSION the day's working paper, destroyed at exit     scope: session (grandchild of the wallet key)

The rails were already split by TYPE (W23 G2: `Play` and `Show` cannot be passed to each other) and by
MODE (W23 G3: a training chain or receipt presented as real is refused `WrongMode`). The keybook adds the
third leg: they are different **keys**, so the split survives even a bug that forgets the types. Three
independent mechanisms for one rule is not paranoia; it is what "defence by architecture" means when the
thing being defended is a grandmother's savings.

## 10. WHAT IS NOVEL, AND WHAT IS NOT — honestly

    NOT NOVEL, and we should say so in every document:
      HKDF key separation by label is textbook (NIST SP 800-56C, and every serious system does it).
      A key check value is standard practice in smart cards and HSMs.
      Ed25519 receipts, hash chains, namespace jails: all ordinary, all well studied.

    THE ACTUAL INVENTIONS, in the order a stranger would find them surprising:
      1. ONE PRIMITIVE SPANS THE WHOLE MACHINE. Disk, network, money, mail, cells, chat and identity are
         the same kind of object. No consumer product does this; most do not even separate the last three.
      2. THE DRIVE AUTHENTICATES THE MACHINE, never the reverse. Every other device trusts itself and
         asks the human to prove who they are. We invert it, which is what makes a hotel television safe.
      3. CREDIT IS A POSITION, NOT AN OBJECT (Emerald Mint). Nothing to duplicate, so nothing to sell on
         a black market, and no blockchain needed to say so.
      4. REVOCATION BY LABEL BUMP. A group loses a member without a server, a re-key or a ceremony.
      5. THE PARTITION TABLE IS THE KEYBOOK. The disk layout is derived, so it cannot drift from the
         security model it is supposed to express.
      6. THE GRAMMAR IS PUBLISHED. Auditability as a feature, for kids and for regulators alike.

## 11. THE ONE THING I WOULD REFUSE TO DO

The temptation now is to invent a grand protocol on top — "the KidulVerse layer", a new handshake, a new
object model. **Don't.** The strength of what we have is that it is one dull primitive applied
everywhere. Every new abstraction added on top is a second thing to get wrong, and the first time the two
disagree a grandmother loses her savings while we argue about which layer was at fault.

    the keybook is the only abstraction. if a feature cannot be expressed as a scope, an envelope and a
    seat, it is not a feature — it is a hole.

## 12. THE ONE LINE

    a person is a keybook; a television is a stage; the verse is what happens when the two meet and
    neither has to trust the other.
