# KIDULIZED — the house art doctrine (LOCKED 2026-12-09, Barticus)

    "even the blue ringed octopus should be a friendly octopus >>> & cone shells etc >>> everything stays
     true to itself if in somebody's belief system / religions etc BUT the house additions are all to be
     friendly cartoon editions of ALL sea creatures & even the orcas >>>> kids love orcas but they are
     pretty evil eating baby whale tongues >>> but we cartoon the deadliest creatures to give awareness to
     them in a kid friendly way, that they are dangerous BUT only if you get in their way 'they don't mean
     you harm' >>> 'japanese anime quality' >>>>> Kidulized."

## 1. ALL THE SEA, INCLUDING THE LETHAL PARTS

  Blue-ringed octopus. Cone shell. Orca. Box jelly. Stonefish. Great white. Lionfish. Sea snake.
  Textile cone. The dangerous ones are the ones children are most fascinated by, so we give them the
  dangerous ones — cartooned, never removed. A sea with the teeth taken out is not the sea.

## 2. TRUTH IN THE CUTE — THE CAPABILITY IS NEVER ERASED

  Cuteness expresses INTENT. It never expresses CAPABILITY. A child must come away holding two facts
  at once: this animal can hurt me, and it is not hunting me. "They don't mean you harm — but they
  are not toys."

  We never draw a lethal animal as harmless. That would be the cruellest thing we could do with a
  friendly face: it would teach a child to reach into the water.

## 3. THE WARNING IS THE DESIGN

  The real defence mechanism becomes the visual signature, drawn with joy, not menace:
    * Blue-ringed octopus — the rings FLARE electric blue when it warns. The flare is the lesson.
      A calm octopus has dull rings; a frightened one is covered in blue lightning. A child learns to
      read that at a glance.
    * Cone shell — the little harpoon/siphon is right there, visible, pointed away. Look, don't touch.
    * Orca — an apex predator with kind eyes and a strong, calm body. The teeth exist in the drawing;
      they are never bared AT the child.
  Design the honest feature and it teaches by itself.

## 4. NO GORE, NO KILLING ON SCREEN

  Never depict predation. No baby whale tongues, no torn prey, no blood, no chase with fear in it.
  Awe, not violence. The orca's power is shown by size, calm and design — not by what it eats.

## 5. THE DANGER LINE — every creature carries one true sentence

  In the codex, the info screen and provenance/, in the form: what it can do, what it will not do.
    "The blue-ringed octopus is one of the most venomous animals in the sea. It will not chase you.
     Watch from a distance and it is one of the most beautiful things you will ever see."
    "The cone shell moves slower than a snail and carries a harpoon. It cannot come after you.
     Never pick one up."
    "The orca is the sea's apex predator and has never killed a person in the wild."
  True, specific, and it hands the child respect instead of fear.

## 6. MYTH IS NOT CARTOONED

  Real animals get the friendly treatment. Deities and sacred figures keep their dignity and their
  tradition: Amaterasu may be drawn with anime craft but never as a mascot; Ratu Kidul stays regal
  (EIGHT-YEAR-OLD.md applies and is not softened by this file). Creatures may be Kidulized; the
  sacred is only ever honoured.

## 7. ANIME QUALITY, KIDUL-SHAPED

  The reference is Japanese anime craft: cel shading in two or three flat tonal bands with one lit
  edge and a soft rim light, a confident line that varies in weight, expressive eyes that carry
  character, and colour that glows rather than saturates. Quality is the anime reference.

  Fanservice is not. Zero sexualisation survives this doctrine untouched — expressive eyes on a
  creature, never a sexualised humanoid. Anime quality is charm and craft, nothing else.

## 8. THE STYLE TEST

  At 96 px a child names the animal. At 180 px a child wants to meet it. And no adult, ever, thinks
  we lied about what it is.

## 8a. THE TWO TIERS, AND WHAT ACTUALLY RENDERS THEM (ruled after pass 6)

  TIER 1 — ICON. Vector, our own code, 96 to 320 px. Flat cel bands, one lit edge, silhouette first.
  Proved by measurement: calm 0 blue px vs warning 1658 at 96 px; four palettes one geometry digest.
  This tier is DONE and it is the right tier for symbols, pips and crests.

  TIER 2 — ILLUSTRATION. Attempted in pass 6 on a turtle crossing a light shaft, and it FAILED, with
  the failure measured rather than argued: six of six construction tests passed (line ribbon 6.2:1 lit
  to shadow, 24 carapace tones, three depth planes at 16.9/16.3/40.5 SD with the far plane 2.4x flatter
  and 14x cooler, caustics clipped by their own shaft) — and the gatekeeper still read it as flat
  vector: lacquer rather than keratin, light beams as polygons, no soft light anywhere, shell highlight
  a hard geometric break instead of light wrapping a dome.

  THE CAUSE IS THE TOOL, NOT THE HAND: cairo fills cannot blur, and paint is mostly blur. No amount of
  further vector work will produce tier 2; more passes would be money spent to re-learn this.

  RULING: TIER 2 IS RASTER, produced by the generative pipeline (ComfyUI and whatever replaces it),
  imported as assets through the pack loader. Our vector code keeps the things that must be exact,
  provable and re-skinned forever — geometry, pips, layout, symbols. Raster carries the things that
  must look painted — hero card faces, house-deck scenes, cabinet surrounds.

  THE PIPELINE IS NOT A SHORTCUT, IT IS A GATE CHAIN. An asset ships only if all of these exist:
    1. PROVENANCE — model, prompt, seed, and the file's own hash, in provenance/ (PACKS.md 5).
    2. LICENCE — the model's terms permit the use we intend. Luck is not a licence. If the terms do
       not permit it, the asset is gorgeous and it does not ship.
    3. THE 8-YEAR-OLD GATE — a named human answers the checklist in EIGHT-YEAR-OLD.md on the render,
       not on the prompt.
    4. KIDULIZED TRUTH — for a real animal, the danger line and the feature that carries it are
       written down and visible in the drawing.
    5. HUMAN VERDICT — Barticus or the CEO accepts the picture. A generated image nobody looked at is
       not art, it is output.
  Art remains a work in progress for ever; the pipeline makes that cheap. It does not make it free of
  the gates.

## 9. SCOPE

  This governs the HOUSE deck and all pack art. The STANDARD deck is untouched by it: a standard
  deck is a standard deck (HOUSE-DECK.md §2).

## 10. NEW CREATURES ARE MATHS, NOT JUST ART

  The Reef's ten paying symbols are fixed by MATH-1's certificate. A new creature (blue-ringed
  octopus, cone shell, orca) enters as a symbol only inside a new MATHS VARIANT with its own strips,
  enumeration and certificate. Until then they are style proofs and codex art — beautiful, proved,
  and not yet paying.
