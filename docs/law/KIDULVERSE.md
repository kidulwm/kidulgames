# KIDULVERSE.md — the whole of the sum, on one page

Frozen 2026-12-13. Barticus: *"the KidulVerse is nothing more than a reference to the entire KidulKey ->
Kweb, inc blockchains to come -> it's feeling like a universe of its own = the KidulVerse >>> 100% not a
protocol, just everything we have working together … KISS is always best & now is the time to KISS the
'whole of the sum -> into 1'."*

**It is a name, not a layer.** There is no KidulVerse protocol, no KidulVerse handshake, no KidulVerse
object model. There is a keybook, a stage, and the things that pass between them. This page is the index
and the test: if a document, a feature or a firmware change cannot be read as part of what follows, it is
not part of the verse.

## 0. THE HUNDRED WORDS, for a stranger

A person is a seed on a small key. From that seed we derive a key for every part of her life — her files,
her wallet, her mail, her browser, her groups, her games — so no part can open another. Her drive holds
those parts, encrypted; the television holds nothing about her at all. When she plugs in, the drive checks
the television before the television sees a single spin. Then a usher — the one program with any authority —
seats her games and her brigs and takes the seats away again, and everything the session wrote is gone when
the lights go out. Her receipts live on her drive, signed by her key. The house sells televisions that
remember nobody, and people carry their own memory in their pocket.

## 1. THE PICTURE

                             HER KEY  (kidulKey · the seed · never leaves the metal)
                                                │  HKDF by label
        ┌───────────────────────────┬───────────┴───────────┬───────────────────────────┐
        │                           │                       │                           │
     disk/*                     money/*                  net/*                     comms/*
     head  home  vault          show                    route/browser             group/<id>
     cells brig  snap           bank                    route/mail                dm
        │                           │                    rendezvous                     │
        └─────────────────────  THE DRIVE = THE PERSON  ──────────────────────────────┘
                                                │  seats (capability bundles)
                          ┌─────────────────────┴─────────────────────┐
                          │                                           │
                    THE STAGE                                   THE VERSE
                    television · usher · brigs                  KRouter · KWEB · chains to come
                    signs nothing, remembers nothing             routes slots, carries ciphertext

## 2. THE ONE PRIMITIVE — three nouns

    SCOPE      a part of her life with its own derived key. If it isn't a scope it has no key.
    ENVELOPE   anything that crosses a boundary: {label, version, counter, ciphertext, signature}.
    SEAT       the only place an app may run: surface, input focus, audio, mount view, namespace —
               nothing else. Seats are kernel-enforced and revoked by destroying them.

Five verbs exist, and only five: connect, derive, seat, seal, revoke. Every feature in the verse is one of
those verbs applied to a scope. New nouns are how systems rot.

## 3. THE ACTORS, one line each

    THE PERSON     a seed and a memory. Holds the key; presses the button; owns everything.
    THE DRIVE      her memory: home, vault, cells, brigs, snapshots. Encrypted under her key.
    THE STAGE      the television: a signed root image, an usher, a screen, bays, no memory of people.
    THE USHER      the one program with authority: it seats apps, gives a brig its route, takes the seat
                   back. Tiny, typed, and never parsing anything it did not write.
    THE BRIGS      browser and mail: one key, one store, one fresh route each. A leak in one doxes one.
    THE VERSE      the KRouter and the KWEB: slots, rosters, rendezvous, ciphertext it cannot read.
    THE CELLS      pens, brigs, planks, and the games themselves: each a scope, each seated, each sealed.

## 4. ONE SESSION, END TO END

     1  a bay light breathes. she puts her drive in — or her caddy into a stranger's HDMI.
     2  the head is read. the stage learns a drive is present, and nothing else.
     3  her key derives the keybook. every check value matches, or the stage says so and stops.
     4  THE DRIVE AUTHENTICATES THE MACHINE: root signature, certified paytable hash, mode.
     5  the house seat opens; a session key is derived as a grandchild of the wallet key; the day is attested.
     6  she picks a game. the usher seats it: surface, input, audio, mount view — and stops there.
     7  each round: the game commits, the WALLET derives the award, a block goes to RAM, the head advances.
     8  a badge fires once. stars repeat to three. a ceremony draws the pool ladder into her hand wallet.
     9  the wolfpack: a group scope, a QR at the table, ciphertext through the KRouter it cannot read.
    10  she exits. the receipt is signed by her key. the journal is overwritten and unlinked.
    11  seats destroyed, namespaces destroyed, MAC rotated, brigs' worlds gone.
    12  the bays go dark. the stage remembers nobody. she takes the light with her.

## 5. THE FIVE INVARIANTS

    I1  NOTHING PERSISTS ON THE STAGE. tmpfs, destruction, no swap, judged from outside the process.
    I2  THE DRIVE AUTHENTICATES THE MACHINE — never the reverse, and never a person's word for it.
    I3  NO USER DATA ON A ROOT-OWNED PERSISTENT STORE. Root decides; it does not remember.
    I4  THE RAILS NEVER SHARE A TYPE, A MODE OR A KEY. Three mechanisms for one rule, on purpose.
    I5  NOTHING ENTERS HOME except a named, signed source and her press — the doorstep.

If an invariant breaks, we have lost the plot, no matter how well the feature demos.

## 6. THE MONEY, AS ONE TABLE

    RAIL      WHAT IT IS                        WHERE                     LEFT BY
    ktoken    training credit, time only        money/show, mode=training it expires with the day
    kchip     kasino credit, time only          money/show, mode=real     it expires with the day
    kcoin     production credit                 money/bank                it never expires
    hand      her display of show credit        money/bank, view only     buys nothing

    the same rule is enforced three times: TYPE (Play and Show cannot be passed to each other),
    MODE (a training chain or receipt offered as real is refused WrongMode), and KEY (show and bank
    are different derivations). A bug that forgets one still meets the other two.

## 7. THE INDEX — every law in the verse, one line each

  THE CONSTITUTION — who exists, and what a key opens
    DRIVE.md            the user is the drive; no resident, no owner; the theatre; the roster; guests
    KEYBOOK.md          one seed, a published label grammar, a key per scope; the layout generated from it
    KIDULCHAIN.md       the session journal: genesis, blocks, head, receipt; the gauntlet of refusals
    CURRENCY.md         the four rails and the day pass: one honest door into value
    RANK.md             levels, badges, stars and a bonus that looks exactly like a win
    MONEY-LINE.md       where Kpokes stops being a game — the line v0 does not cross
    EMERALD-MINT.md     why credit cannot be made twice, and why no blockchain is needed to say so
    CORRECT-WEIGHT.md   no money moves on an unproven result
    STAKE.md            price per rung, rungs played, exact product maths
    DAY.md              the day's plan: timed play, the allowance, the locked rate
    MOON.md             the house's clock

  THE MACHINE — stage, input, glass
    CONTROLS.md         five verbs, no more
    CONTROLS-BAR.md     the retreat, the CFC, and no flashing
    KGCONTROLS.md       the Kidulizing of the pokies bar
    REMOTE.md           the compass: every remote key, every scenario
    THE-RING.md         the whole glass on the arrow keys, peeks included
    PLAY-OVERLAY.md     the peeks: the family room is the network
    KGWIDGETS.md        the games' own walls, and the peek census
    TYPE-METRICS.md     one metrics table, and a halo that scales from it

  THE GAMES — rules, feel, and what is allowed
    THE-SET.md          how many cards, what each sounds like, how it lands
    HOUSE-DECK.md       standard deck perfect, house deck for stories
    CARDS-AND-LINKS.md  the fifteen-card grid and what "precise" means
    CONNECTIONS-AND-BET.md  the connections ladder, and the law that cannot be broken
    TURNS.md            the turn: the primitive under everything
    GAMING-RULES-AU.md  the Australian rules, sourced, with three corrections
    KIDULIZED.md        the house art doctrine: nothing frightening, ever
    EIGHT-YEAR-OLD.md   zero sexualisation, ever — the rule that has no exceptions
    SOUNDS.md           the bed and the reveal: who owns the silence

  THE FLOW — from the shelf to the spin
    FLOW.md             library → info page → playing, and who owns the keys
    games-landing.md    the wall behind Play
    info-screen.md      games use the house's page, not a new one
    SHELF.md            the shelf manifest, and why the wall reads a list

  THE TOOLCHAIN AND THE PACKS
    KIG.md              Kig is the only toolchain
    PACKS.md            a new machine is a new pack, not new code
    KGAMES.md           the free side, before the kasino
    runner-and-store.md runners, planks and the $5 store

## 8. PRECEDENCE — which document wins when two disagree

    1  DRIVE.md + KEYBOOK.md          the constitution: who exists, what a key opens
    2  KIDULCHAIN.md + CURRENCY.md    money and witness: what may be paid, and what proves it
    3  RANK.md + the game laws        what a session feels like, and what is allowed in it
    4  everything else                the glass, the flow, the art, the packs

A lower tier that contradicts a higher tier is the bug. Say it in the review, not in a patch note.

## 9. THE KISS CHECK — five questions before any new feature

    1  IS IT A SCOPE?        if it has no key, it has no place in the verse.
    2  IS IT A SEAT?         if it does not run in a seat, it cannot run at all.
    3  WHAT DOES IT CROSS?   then it is an envelope: name the sender, the receiver, the label, the counter.
    4  WHAT DOES IT PERSIST, AND WHERE?   the answer must be "her drive" or "nothing".
    5  WHO PRESSES?          if the answer is nobody, it is not consent.

Any "no" is a hole, not a feature. This checklist exists so that the answer to "where does this go?" is
never "a new subsystem".

## 10. THE ONE LINE

    a person is a keybook; a television is a stage; the verse is what happens when the two meet and
    neither has to trust the other.

## 11. AND THE PROOF, in one command

    sh work/W23-rank/test_all.sh

    builds and runs every suite, and prints THE SUM: one number. A verse is only one thing if one
    command can say whether it works.
