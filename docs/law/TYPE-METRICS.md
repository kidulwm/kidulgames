# TYPE METRICS — one table, and the halo that scales from it

  Frozen 2026-12-10. This is why the games' text looks sized all over the place: there is no metrics
  table, so every site eyeballs its own size. The fix is not a prettier font, it is one table.

## 1. THE HALO (Barticus, 2026-12-10) — the subtitle trade, measured

  Broadcast subtitles do not put a black box behind a line: they stroke the GLYPH'S OWN OUTLINE in a
  dark ink and fill the letter on top, so the white never touches a bright pixel. That is why white
  reads on any picture.

  HOUSE LAW: halo_em = 0.07 (0.14 em total stroke) — where libass and the streaming style guides land
  (0.13-0.15 em). It is PROPORTIONAL to the type size, never an absolute pixel count, so it cannot be
  right at one size and wrong at another. 0.10 em was tried and read as a black border rather than a
  rim. The knob is that one constant, in render.zig, with a test that pins the proportion.

## 2. WHAT THE TABLE MUST HOLD

  Before any new UI is drawn: cap height, x-height, ascender, descender and the standard tracking for
  each of the house sizes, all derived from ONE reference so a "40" in the bar and a "40" in a panel
  are the same size on the glass. The Kidul Font supplies the metrics; the table pins the sizes the
  house uses. The subtitle variant is the weight and tracking that leaves room for a 0.14 em stroke.

## 3. LAW

  No new text site picks its own size. It picks a rung from the table. A size that is not on the table
  is a bug, not a preference.
