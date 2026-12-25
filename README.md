# kgames — a free cabinet, and the shelf behind it

## Why we built this

A pokie is a maths engine wearing a cabinet. Almost every argument about them is really an argument
about the maths, and almost every one of those is settled by convention because the arithmetic is
hidden. So we published ours: the strips, the paytable, the way count, the feature ladder and the
proof that walks them, in the same tree as the thing that draws them.

The game is free. Tokens come from the daily allowance and from wins, and from nowhere else — there
is no purchase path in this code, absent rather than disabled. That single absence is what makes it
a game sitting on a lounge room floor instead of a product with a licence attached.

It obeys the house laws in `docs/law/`: no near-miss weighting, no autoplay, no anchored losses
dressed as wins, a published RTP, and credits that never wear a dollar sign.

## What is in here

    work/W8-app/src/     the cabinet: cards, reels, paylines, rails, art, sound, input
    work/W8-app/lib/     the widget kit it is built from (vendored)
    lib/                 the engine: the display shim, the pill skin, Wayland glue, presentation
    proofs/              the RTP proof for the maths the cabinet runs
    docs/law/            the laws the game obeys, one topic per file
    docs/art/            the plates and emblems

Two executables come out of one engine:

    kgames    the free side — allowance tokens, no purchase path. The default install.
    kpoke     the cabinet harness (THE REEF), headless, for maths work and proofs.

## How to use

Built with **Kig**, our pinned Zig: <https://codeberg.org/kidulkig/kig>. Upstream Zig 0.17.1 builds it
too; the source is ordinary Zig.

    cd work/W8-app
    kig build -Doptimize=ReleaseSafe        # or: zig build -Doptimize=ReleaseSafe
    ./kig-out/bin/kgames                    # or ./zig-out/bin/kgames

It is a Wayland client: it needs a compositor, cairo, wayland-client, libxkbcommon and a keyboard.
`-Doptimize=Debug` builds bigger and slower; ReleaseSafe is what ships.

## Status

This is the first game, and the shelf around it is younger than the game. The maths in `proofs/` is
proved; the cabinet is playable. Read `docs/law/GAMING-RULES-AU.md` before pointing it at money of
any kind — with tokens that are worth nothing, most of that regime does not apply, and that is
deliberate.

## Where it fits

Part of KidulWorks: KSD is the machine, Kig is the language, and this is what a person presses.
The public book is at <https://codeberg.org/kidul/knowledge>.

## Licence

GPL-3.0-or-later. See `LICENSE`. Fork it, hack it, teach a kid with it — that is what it is for.
