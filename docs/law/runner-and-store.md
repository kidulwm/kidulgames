# RUNNERS, PLANKS AND THE $5 STORE

Barticus, 2026-12-10, in the room. Frozen before code, as the house does.

> "yes placeholders for now ... there is nothing stopping us being able to play 'any game eg: GTA6 etc'
> as we could open the card/tile 'in a VM' ... & have it take 'centerstage' until it falls back to KSD
> when moved from focus ... as long as we can do it on the risc-v chips? ... just like we plan for the
> usersBar & the browser in a brig 'shown with a glow around the pill' ... we could do the same for big
> titles 'within Kgames' >>> so the latest titles can show next to the latest KidulWorks Games Division
> titles ... licensing aside 'if we make it work we will apply for a license' ... 'we want $5 games' ...
> we sell songs / albums / movies & now games ALL for $5 ... it give indi artist a chance to 'sell 1M
> copies & we take $1 & they get the rest 'minus bank fees' ... every purchase is a 'download' with the
> purchased added to their 'KidulCrew hash' ... as we have a receipt & the KCID that we name their
> account the KidulCrewID KcID ... if we can have the users old games sit next to their kidul games '&
> we display & run their old games perfectly' >>> we just built 'steam2.0'"

And the amendments of the same day:

> "The planks etc have always been about isolation ... we just do the best with what we have & want to
> use open sourced hardware >>> so risc-v is our best option & we keep working on both the hard &
> software to make it better over time >>> & the storage & download cost comes out of the artist fees
> >>> we just ask a single clean $1 after the 'service fee' BUT unlike other companies >>> we are open
> with the cost & zero cream on top of the actual service cost >>> & we get 1 clean dollar & the Artist
> gets the spoils >>>> that pays for a big local LLM for you & power to run it !!! >>& we will have to
> 'online game these pokies that are linked to jackpots' & we need 1 source of truth for the winner of
> the jackpots --> so we need to get serious about the server & website side of things 'in time NOT now'
> >>>> for now we need everything to work as intended for Granny ... the $5 is simply from what i want
> to pay for a 'new piece of media' after a free sample maybe on Kradio ... a short listen for free &
> then if i like it 'im happy to pay $5 for it & i want to actually own it' & as we can offer free
> backups 'as the file just sits on a file server' & their account says 'yay or nay' if they own it &
> if so they can download it >>> so the same copy/copies feed the world & for us its 'just a file we
> have live'"

## 1. Planks are isolation, and always were

The glow around a pill is an ISOLATION LEVEL, never a warning and never a mood. `cell` — our own
code, same trust core. `brig` — third-party code we run with the network and the wallet fenced off.
`plank` — code we do not trust at all: a store binary, a translated foreign game.

A level is declared at registration and the compositor draws it. No app paints its own level; an app
that could name its own isolation is not isolated.

## 2. The runner field — one interface, three runners

Every game's manifest declares a RUNNER. The wall does not know which one a tile uses; that is the
whole point of the field, and it is what lets an old $5 title sit next to a Games Division title on
the same row under the same CFC.

| runner | what it is | isolation |
|---|---|---|
| `cart` | our own native game (the reels machine is cart #1) | `cell` |
| `translated` | a foreign binary through a userspace translator + Wine/Proton, on the host's own Vulkan | `plank` |
| `guest` | a full VM, for what cannot be translated (kernel drivers, kernel anti-cheat, a binary we will not trust even in a sandbox) | `plank`, own machine |

**TRANSLATION IS THE DEFAULT PATH; A VM IS THE ADMISSION.** An x86 guest on RISC-V falls back to
QEMU's interpreter — measured at 3.3x slower than the Box64/felix86 userspace route — so a VM costs
exactly the thing the box was meant to protect. What is true today: felix86 runs Steam titles on
RISC-V (Rocket League 30-60 fps, Tekken 7, NFS Heat, Sekiro), Box64 lands within ~40% of native. What
is not true: a 2026 AAA title at speed on RISC-V. That is silicon — the first board ran modern 3D
under 5 fps and the current one pins the GPU at 100% on 4x PCIe — not something a build flag fixes.

**WE USE OPEN-SOURCE HARDWARE AND DO THE BEST WITH WHAT EXISTS.** RISC-V is the option because it is
open, and the work goes in on both sides over time: our software stands on translators and sandboxes
today, and better RISC-V silicon widens what runs tomorrow. We do not promise the latest titles. We
promise the old ones run properly, and we keep the promise as the silicon grows.

**CENTER STAGE IS NOT A FEATURE.** A game is a toplevel: fullscreen takes the glass, and when focus
walks away the compositor's surface is already behind it. The landing law holds — while a game owns
the glass, the pair and the face are gone.

## 3. The store — five dollars, one clean dollar

One price for a new piece of media: a song, an album, a film, a game. **$5.** The price is not a
strategy, it is what Barticus pays for a thing he actually wants to own after hearing a short free
sample on Kradio — and it is the number that gives an independent artist a real chance.

**THE SPLIT, STATED IN THE OPEN.** We take **one clean dollar** after the actual service fee, and we
publish what the service fee is. No cream on top of a real cost.

**AMENDED 2026-12-10 — WE COP THE SERVING.** The earlier line that storage and download come out of
the artists' side is WRONG and withdrawn: bandwidth and storage are OURS. "my bad on the bandwidth &
storage cost >>> we cop that >>> its the banking fees i hate". A file sitting on a server is our cost
of doing business, not a deduction from a musician.

**THE BANKING FEE IS THE PAYER'S, AND IT IS SMALL.** Artist and purchaser each carry their own bank's
charge, and nobody else's. For the artist it should be **nothing**: we bank-transfer once per moon
cycle, one settlement, not a fee per sale. A payout that costs a percentage of every copy is a fee
wearing a service's coat.

At 1M copies: $5M gross, $1M to us, $4M to the artist, less their own bank's charge on one transfer.
The download bill at that scale, measured rather than feared: 1M copies of a 3 GB game is 2.9 PB,
about $30k at $0.01/GB — and it is ours, which is why the dollar is enough.

**AND SAY THE TRUE THING ABOUT SPEED.** 2.9 PB is ~40 Gbps sustained over a week, ~280 Gbps over a
day, and 6.7 Tbps in an hour. "A million downloads in seconds" is not physics. A hit game is a
week-long distribution or a day with a CDN behind it — so we promise the week, and we never once
break a promise about it.

**WHAT THE DOLLAR BUYS.** It pays for a big local model and the power to run it — the machine that
helps build the next games, not a shareholder.

## 4. Ownership — a receipt, not a lock

A purchase writes one row: `(KcID, title, version, sha256, date)`. The KcID is the **KidulCrewID**,
and it is the account and the receipt in one name.

- The FILE is free to move. Content-addressed, one live copy feeds the world; a user's download is a
  copy of a file we already serve, not a stream we gate.
- The ACCOUNT gives the yay or nay. Own it, and you may download it again, forever, on any device —
  free backups included, because the file simply sits on a file server.
- NO DRM STREAM. Entitlement is a ledger read, not a locked container: this is GOG's promise made into
  a protocol, and it is the only shape that cannot be revoked when a vendor dies.
- FOUR KINDS, ONE LEDGER. Song, album, film, game — same receipt, same wallet (W4-kcoin), same download
  path. A second entitlement service for a second medium is the failure mode.

## 4a. Kcoins — the wealth, and where it lives

**DOLLARS BECOME KCOINS AT THE DOOR, AND THE KASINO SPEAKS COINS.** The pokies run on Kcoins: the
player converts dollars to Kcoins to play, and the wallet (W4-kcoin, the file that must never be
money) holds them. Nobody outside sets how many coins a spin pays, how many a jackpot is worth, or how
many $5 purchases a person makes in a day — those are the Kidulverse's own numbers, and the machine is
honest about them because the maths is published, not because a body approves it.

**EARN DOLLARS, LIVE IN KCOINS.** An artist converts their settlement to Kcoins and can eventually
live in the Kidulverse entirely: make wealth in coins, spend it in coins, hold it in coins. Dollars
are the door; coins are the house.

**THE ONE BOUNDARY THAT IS NOT OURS TO MOVE.** Coins inside the Kidulverse are a closed loop we govern.
The crossing — fiat in, fiat out — is where identity and the law attach, in every jurisdiction that
has ever regulated a casino, and no design of ours makes that crossing invisible. We state it plainly
so the coin is never mistaken for a currency we can print freely: Kcoins are the house's own, and the
door has a book.

## 5. What the wall does with it

Ownership is a BADGE ON THE TILE, never a second screen: `owned · installed`, `owned · not installed`,
`store`. The focused row carries the mark; nothing about the wall's geometry changes for it. A store
tile that is not owned opens its own landing with a sample, the price, and the receipt line — the same
landing an owned game opens.

A free sample plays on Kradio or on the tile's own landing; it is the same audio file the purchase
delivers, cut short. There is no second encode.

## 6. NOT NOW — the one source of truth

Linked jackpots across online machines need exactly one authority for who won: one ledger, one clock,
one signature, or the pot gets paid twice. That is a server and a website and it is a serious build.

**IT IS EXPLICITLY DEFERRED.** Nothing in this law schedules it, and no seat starts it. The order is:

1. Granny plays the machine on the KSD and it does everything it is supposed to do — offline, single
   seat, honest.
2. Then the shell and the wall, with placeholder art, launching cart #1.
3. Then the store, the KcID ledger and the samples.
4. Then, and only then, the network: linked jackpots with one source of truth, and the website that
   shows it.

A docket that jumps to step 4 before step 1 is closed is wrong, and this paragraph is the citation.

## 7. Licensing, said once

Shipping someone's game requires the right to ship it. The $5 catalogue's real hazard is orphan works —
a publisher that no longer exists and rights nobody can trace — plus Australian consumer law on
refunds. That is a business problem we take on when step 3 opens; it is not a reason to design the
wall differently today.
