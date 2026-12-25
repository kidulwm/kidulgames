# KIG — the Kidul toolchain is the only toolchain (LAW, 2026-12-12)

**Barticus:** "that is why we use Kig & not Zig >>> one day we may have to change every zig->kig in the
code so only Kig is used & no more Zig versioning issues".

## 1. One toolchain

    ~/dev/aig/kig-out/bin/kig      the compiler. Kig. Zig pinned to a release, plus the k/
                                           namespace (std.k.fs, std.k.img, ...) for what we ship.

The repository is still called `aig` — a directory name on a disk, moving it buys nothing but broken
paths. The tool, the language and every artefact are Kig.

No Kidul repository may build with anything else. `/usr/local/bin/zig` exists on this workstation and is
exactly how W21-CAIRO happened: a moving 0.17-dev tree removed `std.posix.getenv` and `@cImport`, the
cabinet stopped compiling, and nothing said so for three days. **The drift was never Zig's fault — it was
an unpinned compiler and two zig binaries on PATH.**

## 2. A comment cannot stop that. A panic can.

Every `build.zig` in every Kidul repository opens with:

```zig
if (!@hasDecl(std, "k")) @panic("build refused: not Kig");
```

Kig carries `std.k`; upstream Zig does not, so "no k" is a reliable "this is not Kig". Verified both
directions on 2026-12-12:

    Kig 0.17.1-dev.6+5ff2a6ce8   ...   build succeeds
    /usr/local/bin/zig build     ...   REFUSED: this is not Kig.  panic: build refused: not Kig

A build that cannot be reproduced must not be produced. This line is the whole cure for "Zig versioning
issues", and it costs nothing when the toolchain is right.

## 3. The extension: our files are `.kig`, vendored files stay `.zig`

Once `zig->kig` lands in the code, the rule is not "rename everything". It is:

    our sources            *.kig
    vendored upstream      *.zig, BYTE-IDENTICAL to what we copied

The vendoring laws are sha256 laws: `lib/pill_skin.zig` and `lib/dm.zig` in kidulgames are pinned to the
bytes of KidulWM's copies, and the repo's `lib/README.md` records the hashes. Renaming those files would
be a content change disguised as a rename, and it would silently break every "same bytes as the
compositor" claim. Kidul-games next to a KidulWM file must be comparable at the byte level.

    HONEST STATE, 2026-12-13: the pin is already broken, and not by this law. The copies hash
    c4987a8f… while KidulWM/src/ui/pill_skin.zig hashed 2321bef1… — a claim the tree did not support.
    Reconciled 2026-12-13 (Tier 2 of W22): the four copies were re-vendored from the origin and the pin
    re-cut from the origin's bytes as `theme-linkage-20261213-house-pack-glow`,
    sha256 `2321bef1e1c2728da9ab97c84c19732bbb637d7ba589b398ae1daeb2d42a7903`. All five holders carry
    it as `pill_skin.kig` and all five build. The drift was one word ("portrait" → "peek", §3's own
    vocabulary law) — which is the point: a comment edit is enough to falsify a pin.

Imports carry no extension (`@import("std")`, `@import("loop")`), so the migration touches filenames,
`build.zig`'s `root_source_file` / `b.path(...)`, module paths in prose, and any `@import("foo.zig")`
that spelled the file out.

Prerequisite, and it had to be done first: **Kig had to accept `.kig` at all.** Upstream's classifier
returned "unrecognized file extension of parameter" for it, and even past that the frontend refused to
map a `.kig` root file to a Zig source. Kig now accepts the extension in all five places that gate on it:

    src/Compilation.zig       identifyFileExt:      .kig -> .zig
    src/Zcu.zig               modeFromPath:         .kig -> .zig   (this is the one that made an
                                                                   .kig ROOT file fail with
                                                                   "no module named 'root'")
    src/Zcu/PerThread.zig     import-as-file:       .kig counts as a file import
    src/Zcu/PerThread.zig     import-of-module:     same
    src/fmt.zig, Compilation.zig (docs copy)        directory scans include .kig

`.aig` remains accepted as a legacy extension, so a tree swept by the earlier name still builds; `.zig`
remains accepted because the standard library and the compiler's own sources are Zig's, and stay Zig
until we stop taking from upstream. Nothing is renamed to satisfy a letter that does not pay for itself.

The language, the grammar and the codegen are Zig's; only the name on the file changes.

## 4. Order of work, per repository

1. Confirm the repo builds under Kig with the guard on. (`kig build`, then its proof, then `git log`.)
2. Rename our own sources, excluding anything vendored or byte-identity-locked.
3. Point every reference at the new name, then rebuild, re-run the proof, commit. A rename that changes
   behaviour is not a rename.

The tool that does it: `kidulgames/tools/kig-rename.py` — dry-run first, `--from zig --from aig` when a
tree has been through an earlier name, `--sweep-vendored` only inside a paired cross-repo commit.

Four traps, learned on this repo and worth not learning twice:

- **`build.zig` keeps its name.** The build runner looks for that exact filename; the command is
  `kig build`, the script is still `build.zig` until the runner itself learns a new name.
- **Symlinks are renames too, and their targets are not.** `git mv` renames the link, not the text it
  points at: `W9-max/ref/*.kig -> ../../W7-evaluator/src/*.zig` dangled until repointed by hand — and the
  second sweep, aig->kig, dangled them again for exactly the same reason. A tool that renames files has
  to visit links too.
- **Vendored files move only with the pair, and the pin moves with them.** `lib/dm.*` and
  `lib/pill_skin.*` are the compositor's bytes; a plain sweep leaves them alone by name and by sha, so
  the identity claim holds. They move in ONE paired commit across every holder with `--sweep-vendored`
  (which must beat the pinned-sha keep, or the flag does nothing), and `lib/README.md`'s pin is re-cut
  from the origin's bytes in that same commit. Move them alone, or move them without re-cutting the
  pin, and you have written exactly the lie the pin block exists to catch.
- **`-Denable-llvm` is built by ONE seed and refuses every other.** The seed must have LLVM extensions
  compiled in. An ARO-only compiler — any artefact we build without them — dies at `compile exe zig`
  with `unable to build libunwind: ZigCompilerNotBuiltWithLLVMExtensions`, twenty minutes into a link
  attempt. The seed that works is the official binary:

      ZIG_GLOBAL_CACHE_DIR=$HOME/.cache/zig-seed ~/dev/tools/zig-0.17.0/zig build \
        -Denable-llvm -Dconfig_h=build-llvm/config.h -Doptimize=ReleaseSafe -Dno-langref=true -j$(nproc)

  and it produces what we ship: `kig-out/bin/kig` links `libLLVM.so.22.1`, `libclang-cpp`,
  `liblld{ELF,COFF,Wasm,MachO,MinGW,Common}` — verified with `ldd`, not assumed. An earlier draft of
  this trap said the flag could never turn on and that we ship without LLVM; that was wrong, and it was
  wrong because the seed was wrong. Check the seed's provenance before writing a limit into law:
  `SEED env | grep -E 'version|lib_dir'` — an official seed reports its own `lib/`, an orphaned copy
  reports `/lib/zig` and a different version string.

## 5. Why the K, and why now

The first name was aig: "Zig with z swapped for a". That records a mechanism, not an identity, and it
was the only thing in the house that did not carry the K. Barticus, mid-sweep: "should we be 'K'ing the
name like everything else ??? >>> silly to ask this far into a full rewrite BUT better only 3/4 of a
rewrite & do it once".

The verdict was yes, and cheap: everything under K is a Kidul name — KidulWM, KSD, kbrain, kmedia,
ksound. A base language that everything else sits on should read as ours at a glance. The cost was one
compiler rebuild and one re-sweep, measured in an afternoon; the cost of living with the wrong name is
the rest of the project.

Kig reads as **Kidul's Zig** — the base we maintain and pin. "Kidul Intelligently Generated" is a fair
line for the shopfront and a bad definition for the law: this is a language people write, and whatever
it generates is the least interesting thing about it.

## 6. What Kig is for

Kig is the base of Kidul Systems. It began as Zig — same grammar, same standard library, plus `k/` — and
it speaks Zig because that is where it came from, not because it owes anyone a Zig.

The rule, in Barticus's words: `"our only focus for Kig is for all Kidul Systems & its foolish to try
and please everyone when its sole purpose is to be our base"`. We watch what Zig does and take the part
that makes our system better; we take nothing because upstream took it. If somebody else's Zig code runs
on Kig, good. Nobody is owed that, and no decision here is made to protect it.

What that costs, accepted: our apps break when the base moves, and we fix them, because they are ours.
What that forbids: never bending the base to fit a program we do not ship.
