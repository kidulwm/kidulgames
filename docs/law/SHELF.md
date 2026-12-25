# Law — the shelf manifest, and why the wall reads a list

Barticus, 2026-12-11: the wall needed to stop painting "a list instead of a constant", and the banner
folder finally had a name to be shipped in.

## 1. A SHELF IS A DIRECTORY WITH A MANIFEST

    <shelf>/
      shelf.json
      <item folder>/
      <item folder>/

`shelf.json`:

    { "shelf": "Shows",
      "items": [ { "folder": "bluey", "name": "Bluey" },
                 { "folder": "paw patrol" },
                 { "folder": "kbird", "name": "Kbird Origins" } ] }

- `shelf` is the shelf's own name. Optional; an empty string is legal and nothing draws it.
- `items` is THE ORDER. The wall walks the manifest; it never sorts, and it never lists the directory to
  decide what exists. A folder on disk that the manifest does not name is NOT on the shelf.
- `folder` is one path component inside the shelf. It is also the item's KEY for art and text retrieval
  (FLOW.md §6e): `<folder>/<folder>-logo.png` and friends, and `<folder>/<folder>-title.txt`.
- `name` is what the house title draws when the item ships no text pack. Absent, the folder speaks.

## 2. WHAT IS REFUSED, AND WHY

  * `..`, an absolute path, backslashes, empty components, a trailing separator — refused, not sanitised.
    A shelf is a place on a disk and `../..` is not a title.
  * a duplicate `folder` — refused. One folder, one tile.
  * more items than the caller can hold — an ERROR, never a silent truncation. A wall that quietly drops
    the fourth film is a lie in exactly the way a wrong banner is.
  * a malformed manifest — an error naming itself. A shelf with no `shelf.json` at all is an EMPTY shelf:
    legal, and the caller draws whatever an empty shelf draws.

## 3. ABSENCE IS LEGAL, WRONGNESS IS NOT — UNCHANGED

Retrieval stays exactly what §6e says: exact key first, prefix second (a separator after the stem), and
null when neither matches. A missing banner degrades to the text pack, then to the house title. An item
NEVER wears a neighbour's art because the neighbour's file happens to sort first — the manifest names the
item, and retrieval is per item.

## 4. WHERE IT SHIPS

`art/` IS CANONICAL EVERYWHERE — `art/poster.png`, `art/logo.png`, `art/clearart.png`, `art/banner.png`,
`art/title.png`,
any art extension (png, jpg, jpeg, webp, jxl), named by ROLE because the folder is already the item. The
Kodi-shaped beside-item names (`<stem>-logo.png`, `-clearart.png`, `-banner.png`, `-title.png`) are LEGACY
and read-only, at second precedence, exactly as KML v1 already does. A bare `<stem>.png` is not art.

The folder name is the item's KEY, the manifest is the shelf's order, and a film is added by dropping a
folder in and naming it in one line — no rebuild. docs/law/placement.md (KidulWM) is the law that binds
this to the media library, the shop's placer and the wall's autoload.

## 4a. THE WALK IS LIVE, AND IT HAS HARD STOPS

The wall opens at item 0 of the manifest and LEFT/RIGHT walk it, one item per press, with the item's own
art, words and shelf travelling with the focus (`flow.walk`, one pure function, tested: one step at a time,
a hard stop at both ends, no wrap — a wrap puts the last item beside the first and tells the eye the shelf
is a loop). The key and the proof call the SAME step, so what was measured is what a person drives:
`W13_LIBRARY_SHELF=<dir> W13_WALK=right:4` walks to the end, dumps one PNG per stop and prints the hard
stop as a line; `right:0` shoots the item the wall opened on.

## 4b. NO DRAWN PLACEHOLDER, AND NO TITLE TWICE

An item with no art of its own is a FRAME WAITING FOR ITS ART: the plate, the quiet inner cage, and the
banner above already carrying its name. What it is NOT is a green matte labelled "fanArt placeholder" —
that was a drawn placeholder, and the rule already refused it: an empty tile reads as an empty library. Nor
is the title printed again inside the body at a smaller size: the same word twice is the defect the pills
bar taught us ("Shows" beside a "Shows" pill), and a frame caught it.

## 4c. THE WALL ASKS FOR ART BY ROLE

The banner takes `logo`, the tile body takes `poster`, and a role the item does not ship is NOTHING — never
"some art that sorted first" (`titles.findArtRole`). A cover fills the tile (COVER, not fit: bars inside a
caged tile read as a broken image) while the banner above keeps the wordmark, so the same picture can never
appear twice on one card. Legacy names are read only when they name BOTH stem and role — `pawpatrol-poster.jpg`
is a poster, `pawpatrol.jpg` is not.

## 4d. THE CONTRACT — REFUSED BY NAME, NEVER QUIETLY DROPPED

A shelf is checked before a byte is drawn, and every failure names its rule and its file:

| rule | what it refuses |
|---|---|
| R02 no_folder | the manifest names a folder that is not there |
| R03 two_of_a_role | two files claim one role — the wall asks once and must get one answer |
| R04 not_a_role | a file in art/ names no role, so nothing can ask for it |
| R05 bare_name | a bare `<stem>.png` beside the item is not art and is ignored (ADVISORY: the item stands) |

A refusal removes the ITEM from the wall for that run and prints the reason; it never removes the item
silently and never draws a half-item. An advisory names a file that will be ignored and draws the item as
it is. Absence stays legal: an item with no art at all passes, and reads as a frame waiting for its art.

## 5. PROOF (run 2026-12-11, headless weston at 1920x1080)

A three-item shelf — `bluey` (ships a logo), `pawpatrol` (ships nothing), `kbird` (ships a text pack) —
painted item by item, one run each:

    index 0  "Shows · item 1 of 4 · folder 'bluey'"      art/logo.png: the orange BLUEY wordmark
    index 1  "Shows · item 2 of 4 · folder 'pawpatrol'"  no art, no words: "Paw Patrol" from the manifest
    index 2  "Shows · item 3 of 4 · folder 'kbird'"      the text pack, "Kbird · Origins", middle dot intact
    index 3  "Shows · item 4 of 4 · folder 'legacy'"     legacy-logo.png: precedence 2 still reads

The manifest names, the folder retrieves, the painter draws. Nothing on that path is a constant.

Manifest tests (work/W8-app/src/shelf.zig): order is the manifest's, a name defaults to its folder, nine
escape shapes refused, malformed and duplicate are errors, an unmanifested shelf is empty, NoRoom instead
of truncation, and a real directory read through the same libc path the art uses.
