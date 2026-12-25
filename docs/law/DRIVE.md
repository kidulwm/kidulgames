# DRIVE.md — THE USER IS THE DRIVE

Frozen 2026-12-13, from Barticus's design call: *"there is NEVER any resident or owner of ANY Kidul TV,
because we ship with a small m.2 that Granny plugs in at initiation."* This is the identity law that
KIDULCHAIN, CURRENCY and RANK all sit under. Where they disagree, this wins.

## 1. WHAT THIS IS

The TV is a **terminal**. The person is a **drive**. There is no resident, no owner, no account, no
"add user" screen — because there is nothing on the machine to add a user to.

    THE HOUSE HOLDS      organs (ksound, kushd, kushd's network, the run loop), the share house
                         (kplayd, kweather, kbrain, kcell), the root image, and a DEVICE key.
    THE DRIVE HOLDS      wallet, hand wallet, badges, XP, rank, stars, unlocks, receipts, play history,
                         the game packs she has earned, and the key that decrypts all of it.

The device key identifies the TV to KRouter and verifies root images. It never identifies a person, and
it is never the same key as hers. A TV can be sold, resold, given to a hotel, wiped and resold again; it
has never met her. Her drive has.

Consequence, and it is the whole adoption argument: **a Kidul TV has no first user.** Nothing to
configure, nothing to migrate, nothing to hand over at the end of a tenancy. Plug, play, take it with you.

## 2. WHAT "NO TRACE" CAN AND CANNOT MEAN

A machine that rendered her game necessarily held her data in RAM. So the guarantee is not "the TV never
saw her". It is four promises, each one testable:

    P1  NOTHING PERSISTS. All writes go to tmpfs. The session journal is overwritten and unlinked at exit
        (KIDULCHAIN S3; proven — W23 G3 gate 2, judged from outside the process: the directory is empty).
    P2  NOTHING LEAVES except her receipt, and it leaves on HER drive.
    P3  NO SWAP, no core dumps, no shell history file, no font cache, no browser profile on the TV.
    P4  THE DRIVE IS UNREADABLE WITHOUT HER KEY (S6), so a stolen TV is a brick, not a witness.

THE FLOOR, said plainly so no one is surprised in a courtroom: the hotel's own access point logs a MAC
address and a DHCP lease. We cannot beat the hotel's network; we do not run it. What we do is make the
hotel's record say nothing about her: a per-session random MAC handed out by kushd (S5), no hostname, no
user agent that names a person, no kidul rendezvous identity visible to the hotel, and no traffic that
identifies what was played.

The sentence for a parent, and it should be the sentence in the box:

    the hotel knows a television was switched on. it does not know who played, or what.

## 3. THE DRIVE AUTHENTICATES THE MACHINE

Inverted from every consumer machine ever shipped: **before one spin, her drive verifies the TV.** The
root image signature, the certified paytable hash, and the chain mode are checked by the drive, and a
machine that cannot prove itself is refused in front of her, before play, with the reason on the glass.

The paytable commitment already exists: genesis carries the table's hash, so a patched hotel TV cannot
produce a chain her drive will verify (proven: PaytableMismatch). This is what makes "her game on a
stranger's television" safe. The stranger cannot mint, and the stranger cannot lie about what happened,
because the only record that matters lives on her drive and is signed by her key.

## 4. ONE-WAY ROOT — formalised, because "cannot see a thing" is not true

The kernel mediates every syscall; it sees everything by definition. So the law cannot be about
visibility. It is about **persistence and channels**:

    R1  ROOT DECIDES, IT DOES NOT REMEMBER. No user data on any root-owned persistent store, ever. Root's
        memory of a session dies at power-off with the rest of RAM.
    R2  USER MAY ASK ROOT. Root never answers with anything it learned from another user, and there is no
        channel by which one user's data can arrive in another's session.
    R3  ROOT HAS NO NETWORK INTERFACE. Fully cold by construction, not by policy. Its inputs are the
        hardware, the user's typed requests, and a signed root image.
    R4  ROOT CHANGES ONLY BY A SIGNED PHYSICAL IMAGE (kidulKey), never remotely. That is the price of R3
        and it is the feature: there is no remote path into root, so there is none to be found.
    R5  WHAT ROOT MUST REPORT (faults, panics) goes to HER DRIVE, and only while a drive is present to
        receive it. A TV with no drive reports to nobody.

R2 and R5 are the two that make "only B&B can change what root sees" true in practice rather than in
slogan: root's view of the world is defined by the image we sign, and its memory of the world is her drive.

## 5. KUSHD HANDS OUT THE NETWORK

kushd is an organ: it owns the physical link and it is the only way out. When a drive goes live:

    - ONE NETWORK NAMESPACE PER LIVE DRIVE. Nothing outside it can route. No interface is shared.
    - kushd creates the veth pair, gives the namespace its own resolver, NATs to the physical link.
    - THE KROUTER RENDEZVOUS IS KEYED ON HER KEY FROM HER DRIVE, not on the TV's device key. KRouter
      sees her slot; the hotel sees one MAC address and knows nothing else.
    - drive removed, or the civil day ends: namespace destroyed, routes flushed, MAC rotated, nothing
      cached. The next drive on that TV starts from a cold namespace with a different MAC.
    - the PUBLIC profile receives exactly what kushd gives it — browser and IPTV — inside that namespace,
      and nothing else. It cannot see the slot, the drive, or the user namespace.

The same shape holds for the cells: pens, brigs and planks each hand out their own namespace and their
own rendezvous. One pattern, everywhere: the organ owns the link, the user owns the identity.

## 6. AT REST — THE KEY IS ON HER, NOT ON THE DRIVE

An encrypted drive with the key sitting next to it is a possession, not a secret. Therefore:

    - the user drive is encrypted at rest; the key derives from her kidulKey seed PLUS a factor she
      carries: a PIN she types or a small token that lives with the drive, never inside it;
    - the TV never holds that key outside RAM, never writes it, never transmits it (R3 makes that
      structurally impossible for root; kushd is given a session handle, not the key);
    - a drive without its factor is a brick with a sticker on the outside. The sticker is a design
      choice; the metadata is not — the drive carries no name a stranger can read;
    - rotation is a drive-side operation, performed on whatever machine she is using that day.

## 7. ONE DRIVE LIVE AT A TIME

Physical isolation is only physical while one drive is mounted:

    - slots may be powered, but only the ACTIVE slot is mounted; the others are invisible to the
      kernel's namespace for that session;
    - mounts are noexec, nosuid, nodev; unmount happens in the exit path, before the receipt is signed;
    - a second drive presented mid-session is refused — the same discipline as the chain's session lock,
      applied at the slot;
    - no slot is ever automounted. A drive is chosen by a person, always.

## 8. THE HARDWARE THIS IMPLIES

    SYSTEM      small eMMC holding a signed root image, or a root loaded to RAM each boot. The TV ships
                owning nothing user-side. No OS install, no setup wizard, no first-run account.
    USER SLOTS  front-mounted, replaceable m.2. Barticus's reasoning holds: the connector will see many
                insertions, so the mount is a serviceable part, not a soldered one — a small separate PCB
                on a short cable, replaceable in a minute.
    COUNT       TWO is the honest number on a television board (cost, lanes, power), plus ONE USB-C
                front port for the travel caddy. Eight slots is a different, more expensive product.
    CANDY       a light on the slot AND on the caddy: red = live, breathing = present, dark at power-down.
                This is a safety device, not decoration. The light that says "take me" is the difference
                between a lost wallet and a lost week.
    TRAVEL      most hotels are not ours, so the MACHINE travels too: a caddy holding her drive plus a
                compute stick, into any HDMI port. Then "no trace on the hotel TV" is literal rather than
                promised — the hotel's software never ran her session. The TV's front slot is for home;
                the caddy is for away. Same drive, same key, same receipt.

## 9. WHAT THIS CHANGES IN THE CODE

    C1  THE W23 MODULES ARE USER-SCOPE. wallet, chain and badge ship on the drive and never link into
        root. Root knows one thing about them: a hash. This is a packaging rule, checked in the sweep.
    C2  THE CHAIN CARRIES ITS MODE. Training coin and real coin share code and must never share a
        receipt. Proven: a TRAINING chain presented as REAL is refused WrongMode, and a TRAINING receipt
        offered to a REAL verifier likewise (chainproof M1, M2, M3 — 22 checks, 0 failures).
    C3  DURABLE STATE IS BOUND TO HER KEY; THE SESSION CHAIN STAYS BOUND TO THE MACHINE. That is exactly
        why portability works: the chain is the day's working paper on whatever TV she found, the receipt
        is the only bridge to her balance, and the receipt is signed by her key.
    C4  "NO RESIDENT" BECOMES A BUILD RULE. If the root image contains a wallet, a chain or a badge table,
        the build fails. A machine that could remember a person is not shippable.

## 12. THE THEATRE — LINUX IS THE BUILDING, THE ORGAN IS THE USHER

Barticus's correction, and it is the right one: *users* must not see each other; Linux and the organ must
see everything, because they hand out the stage. So the machine is a theatre, and the seating is the model:

    LINUX        the building and its pipes: interfaces, memory, timers. Not staff. Nobody chats to it.
    THE ORGAN    the usher. It holds the seat register, seats an app, and removes it.
    A SEAT       a capability bundle and nothing more: a surface, an input focus, an audio stream, a mount
                 view, a network namespace. No filesystem root, no device node, no socket to the organ.
    AN APP       asks the usher for a seat and is given a pipe. There is nothing behind the seat to
                 escalate from, because the seat is all it has.
    THE PUBLIC   the house seat: the one seat that exists without a drive, and it is empty of anything
    PROFILE      personal by construction.

The theatre is **in session** only while a drive is live. No drive, no seats, no apps — except the house
seat. That is what makes "no resident" structural rather than stated.

TWO HARD RULES, because the seat model is seductive and easy to soften:

    E1  THE SEAT IS ENFORCED BY THE KERNEL, NOT BY MANNERS. A seat is a namespace + cgroup + no-new-privs.
        Revoking a seat means destroying the namespace — the only revocation that cannot be ignored.
    E2  THE ORGAN IS NOW THE WHOLE ATTACK SURFACE. A bug in the usher is a bug in everything. So the
        usher's door must be tiny, typed, and must never parse an untrusted format. Every feature added
        to the usher is added to the blast radius of the whole television.

## 13. UPDATES, THE ROSTER, AND WHO OWNS WHAT

One line holds the whole argument, and it is the answer to "who owns updates":

    THE ROSTER OWNS TIMING. THE SIGNATURE OWNS CONTENT.

    WHAT    B&B. The image signature (kidulKey). No image runs unsigned, ever. Root verifies at boot,
            not at download — the trust boundary is a signature, not a network path.
    WHEN    the KRouter owner. Cohorts, one machine at a time or a roster, windows, and a HOLD.
    WHETHER the site owner (hotel, school, household). May pin a fleet at a version and refuse the rest.
    NOTHING the television owner — there is no television owner.

That separation is what lets the KRouter be the boss machine without being a keyholder. It can say *now*;
it cannot say *what*. A hostile or broken KRouter can withhold, never substitute.

    THE PATH     root has no network (R3), so the download happens in the PUBLIC profile's namespace. The
                 image lands in a staging slot. At the next boot the bootloader verifies the signature and
                 swaps; on any failure it falls back to the last known-good and quarantines the serial.
                 A dirty network can deliver a file. It cannot deliver root.
    A/B + PIN    images are serial-numbered; the roster assigns a window; failure pins that serial, reports
                 it anonymously, and holds the rollout. One broken machine never takes the fleet with it.

AND IF THERE IS NO KROUTER: nothing breaks. Play is local and needs no network at all. The television runs
the version it shipped with until someone carries an image to it. **Updates are a privilege, never a
dependency** — that is the test of the design: unplug the KRouter and the house still works.

## 14. THE KEYPRESS IS LOCAL — fold the request in, not the path

The request to update may come from anywhere. The press may not. A press requested over the network is a
network path into root, which R3 forbids, and no amount of ceremony makes it safe.

    the KRouter says NOW -> the light on the bay breathes -> she presses the button on the hardware ->
    the image verifies -> the television comes back on the new version

The button lives on the hardware: the bay, the caddy, the edge of the case. She never needs to know where
the flash came from, only that it was asked for and she allowed it. Consent is physical; authority is
cryptographic; the two never travel the same wire.

## 15. GUESTS — FIVE PHONES ON ONE TELEVISION

One drive is live at a time (S7). A party is **not** five drives. It is one HOST DRIVE and up to N GUEST
SEATS:

    - a guest seat is issued by the HOST's key, carries a spend cap drawn from the host's PLAY balance, and
      tags its wins as host-wins marked with the guest;
    - a guest may not settle, may not touch the hand wallet, may not open a chain of its own, and cannot
      see another guest;
    - guest seats die at session end. A party leaves nothing behind — no accounts, no guests, no stats;
    - the phone is the controller and the identity; the host drive is the banker. Five phones never weaken
      "one drive at a time", because a guest is a SEAT, not a drive;
    - promotion is explicit: pair the phone's own key, or dock its drive, and it becomes the host. One
      banker per session, always.

## 16. THE FRONT OF THE TELEVISION — FIVE BAYS, ONE CONNECTOR CLASS

Barticus's ruling: five m.2 mounts at the front, plus five fast USB-C, family friendly, everything on
screen ends up in five. The look is right; the connector is the thing to change:

    FIVE BAYS, each with a candy light and a name slot. Each bay accepts a CADDY: her m.2 inside a shell.
    TWO of the bays are native m.2 for the household's permanent drives; the other three are the same bay
    cut for the caddy only.
    WHY      m.2 connectors are rated in the low hundreds of insertions; USB-C in the tens of thousands.
             Granny's daily ritual must not wear out a connector that was designed to be fitted once by a
             technician. The caddy is also the travel carrier — the same object goes in the hotel stick.
    The mount stays replaceable, on a short cable, as Barticus specified: a serviceable part, not a
    soldered one.

## 17. WHAT THIS COSTS US — the honest list

    - THE ORGAN IS EVERYTHING. Keep it small. Every convenience added to the usher is a hole in the house.
    - NO PACKAGE MANAGER, no logins, no home directories on the television. Field debugging therefore
      depends on the drive receiving the report (R5) and on an anonymous crash capsule to the KRouter that
      carries the image hash and a trace, never a person.
    - THE KROUTER OWNER IS A PRIVACY TRUSTEE AND A SINGLE POINT OF DENIAL. It can withhold an update or a
      rendezvous; it can never mint and never read a wallet. Put that in the contract, because a customer
      will ask and a regulator will ask louder.
    - THE CLOCK. Cold root has no NTP. "Today" is attested: the drive carries the last day it saw, a signed
      day from the KRouter may advance it, and a rollback is refused (ClockRollback already exists). The day
      pass depends on this, so it belongs in CURRENCY as well as here.
    - A STOLEN TELEVISION IS A BRICK. Excellent for hotels and schools, annoying for resale. Say it on the
      box rather than let a customer discover it.
    - THE BROWSER AND THE MAIL CLIENT ARE BRIGS, not seats with a network (Barticus, 2026-12-13: they are
      already a brig for exactly this reason). Each brig holds ONE partition key, sees only its own store,
      and gets a FRESH connection from the organ, which asks the KRouter for it. A leak in the browser's
      tunnel doxes the browser and never the wallet, because the two never share a key or a route. Their
      stores are the only writable places they can reach, and their world dies with the session.

## 18. RULED AND OPEN

RULED 2026-12-13 by Barticus:

    R-A  FIVE m.2 bays at the front, five fast USB-C, family friendly, "everything on screen ends up in
         five". Kept as ruled, with one engineering change recorded in S16: five BAYS that take a caddy
         shell (m.2 inside), two of them native m.2 for the household's permanent drives, because the m.2
         connector is not rated for a daily ritual and the caddy is also the travel carrier.
    R-B  The television has no resident and no owner; the drive is the person (this document).
    R-C  Root is cold: no network interface, and it changes only by a signed image.

OPEN — for Barticus to rule:

    Q3  may the PUBLIC profile show that a drive is docked at all, or nothing whatsoever?
    Q4  captive portals: the organ's namespace must pass a hotel portal before the user namespace gets
        routes. Handled by the public profile's browser, or by a minimal form on the glass?
    Q5  who may run a KRouter? Only B&B, or licensed site owners (hotel, school) with a signed roster key?
    Q6  guest seats: how many, capped at what, and does a guest's win pay the HOST's hand wallet with a
        guest tag (bob's model) or sit in the play balance until the party ends?
    Q7  day attestation: signed by the KRouter, or only the drive's own last-seen day? The day pass
        cheques depend on this answer.

## 19. THE ONE LINE

    the house is a television that remembers nobody; the drive is a person who can go anywhere.
