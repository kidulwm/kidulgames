# ART — the payout's own mythology (opened 2026-12-14)

Barticus's brief, verbatim: "there is an artist impression of Roro Kidul ... CAN you have artist Bob
come up with a fierce Dragon wrapped around protecting ms Kidul & where the hands come out to the side
'that is where the money/coins in the winners cerimony come from ... so not a copy BUT a strong Dragon
wrapped around protecting ms Kidul could look amazing 'same like the logos transparency on the BUT & NO
WIN which looks great BTW ... but the same tranparency 'mythical look' with emerald green the majority
color ... & the 'Kcoins' ... should look like 'emeralds/emerald glass coins' ... a clear separation from
any known currency ... 'we try to immitate are real coin, when ours look magical & unreal' but TBH, thay
will just look better 'if we get them correct' & the movements & shading as they move need to look
magical".

## The idea, in one line

KIDUL PAYS OUT IN EMERALDS. The house's queen stands inside the coil of a fierce dragon, arms out, and
the payout falls from her open palms — so every emerald that rains on a win comes from HER HANDS, and the
card she stands on is the one the bet and the win are read from.

## Files (concept art, not yet shipped art)

  DECKS.md                  THE CARD ART: the rank glyph, the six stones, the sampled colours, the fit. Read
                            before drawing a symbol; every ruling and every fault that cost a pass is in it.
  SCENERY.md                THE BACKGROUND: the pokie's dark field + black wash, and the machine's own jungle
                            in the gaps the layout leaves clear (measured, not eyeballed). Law: GAMES-TEMPLATE
                            §4.1b.
  roro-kidul-dragon-a.png   the hero: dragon coiled inside and around her, crown above, wings behind her
                            arms, coins streaming from both palms. Monochrome emerald etching, 2048^2.
  roro-kidul-dragon-b.png   the quieter variant: taller figure, dragon's wings arcing either side, wider
                            margins — the one built to sit behind type.
  preview-card-a.png        the bet card with A composited at 25% — the "faint mythical feel" test.
  preview-card-b.png        the same for B.

## What has to happen for it to SHIP (docket, not done)

  1. HIS VERDICT on A vs B vs another pass. Nothing is wired until he calls it.
  2. The card watermark is drawn by Cairo, not by a bitmap: the emblem is procedural
     (`kcontrols.paintMark`), and a shipped watermark should be too — either a procedural line-art
     redraw of the chosen composition, or a single-channel asset loaded by the glass. Decide by what the
     coin needs to do next (see 3).
  3. THE HANDS ARE THE SPAWN POINTS. The coin shower currently spawns in a band across the CFC
     (`render.kig`, the ceremony block). Once the art is placed, `s1`/`s2` should map to the two palm
     positions, so the emerald falls from HER hands and not from the air.
  4. The emblem at 25% and Ms Kidul at 25% on the same card may fight. Options: emblem on BET, Ms Kidul
     on the ceremony card; or emblem everywhere and Ms Kidul only on the winner's card; or one mark
     total. HIS CALL.

## The coin (already shipped)

`kcontrols.paintKCoin` — translucent emerald body, bright rim, inner ring, and a specular + glint that
TURN with the coin's own flip phase. Gold is banned from the payout. Frame proof: `shots/frame-win.png`
(the emerald shower) — the ceremony's own currency on the record.
