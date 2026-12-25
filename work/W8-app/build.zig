const std = @import("std");
const builtin = @import("builtin");

// W20-KGAMES: two products from one engine.
//
//   kgames  -> the FREE side. Same engine, same cabinet, same maths; tokens come from the allowance and
//              from wins, and from nowhere else. Builds and runs today. This is the default install.
//   kpoke   -> the cabinet harness (THE REEF, headless). BUILDS since 2026-12-13: the cairo slice
//              gained the eight declarations the renderer needed AND the `c`/`dm`/`pill_skin` modules
//              were wired here for the first time — two faults, and the second one had nothing to do
//              with cairo. Its tests are the remaining red: 10 of 144, naming the layout migration.
pub fn build(b: *std.Build) void {
    // THE KIG LAW — the Kidul toolchain, and nothing else.
    // Drift is not cured by a comment: an upstream zig on PATH is exactly how 0.17-dev cost a day
    // (W21-CAIRO). Kig is Zig pinned to a release and carrying std.k, so "no k" is a reliable
    // "this is not Kig". Refuse loudly instead of building something nobody can reproduce.
    if (!@hasDecl(std, "k")) @panic("build refused: not Kig (see docs/law/KIG.md)");
    std.debug.print("Kig {s}\n", .{builtin.zig_version_string});

    const target = b.standardTargetOptions(.{});
    const optimize = b.option(std.builtin.Optimize, "optimize", "Optimization mode") orelse .fast;

    // ---- PILL PACK WIRING (2026-12-13) ----------------------------------------------------------
    // render.kig says `@import("c")` and the vendored pill pack says `@import("dm").c`; both are the
    // same explicit cairo slice, wired once here. Until now the `cabinet` step had no imports at all,
    // so kpoke could not build for a reason that had nothing to do with cairo: the module was unnamed.
    const c_mod = b.createModule(.{
        .root_source_file = b.path("src/vendor/cairo.kig"),
        .target = target,
        .optimize = optimize,
        .link_libc = true,
    });
    c_mod.linkSystemLibrary("cairo", .{});
    const dm_mod = b.createModule(.{
        .root_source_file = b.path("../../lib/dm.kig"),
        .target = target,
        .optimize = optimize,
        .link_libc = true,
        .imports = &.{.{ .name = "c", .module = c_mod }},
    });
    const pill_mod = b.createModule(.{
        .root_source_file = b.path("../../lib/pill_skin.kig"),
        .target = target,
        .optimize = optimize,
        .imports = &.{.{ .name = "dm", .module = dm_mod }},
    });
    // ---- THE PRESENTER (2026-12-13) -------------------------------------------------------------
    // lib/present.kig is the glass: wl_shm + xdg-shell + xkb, translated from the real headers so no
    // hand-written declaration can drift. It carries NO cairo — the seam is the pixel buffer — which
    // is why the games' cairo slice and this module never have to agree on a type.
    const wl_translate = b.addTranslateC(.{
        .root_source_file = b.path("../../lib/wl/c.h"),
        .target = target,
        .optimize = optimize,
    });
    wl_translate.addSystemIncludePath(b.path("../../lib/wl/protocol"));
    wl_translate.linkSystemLibrary("wayland-client", .{});
    wl_translate.linkSystemLibrary("xkbcommon", .{});
    const wl_mod = b.createModule(.{
        .root_source_file = b.path("../../lib/wl/c.kig"),
        .target = target,
        .optimize = optimize,
        .link_libc = true,
        .imports = &.{.{ .name = "c_translated", .module = wl_translate.createModule() }},
    });
    const present_mod = b.createModule(.{
        .root_source_file = b.path("../../lib/present.kig"),
        .target = target,
        .optimize = optimize,
        .link_libc = true,
        .imports = &.{.{ .name = "wl", .module = wl_mod }},
    });

    // ---- THE REAL KWIDGET PAIR (Barticus, 2026-12-17) -------------------------------------------
    // "needs to be the same kwidgets on the Kidul landing & userHome on KSD". The tree under
    // lib/kwidgets/ IS that code (copied verbatim), so it needs the two things the shell gives it: the
    // compositor's consolidated libc translation unit, and the toml package its theme module parses.
    const kw_c_translate = b.addTranslateC(.{
        .root_source_file = b.path("../../lib/dm/ksm_c.h"),
        .target = target,
        .optimize = optimize,
    });
    const kw_c_mod = kw_c_translate.createModule();
    // ...and `dm`: the kwidget painters speak the compositor's fuller cairo translation (font slant and
    // weight enums, gradients, patterns) — the games' own slice is deliberately small, so the pair gets
    // the shell's.
    const kw_dm_translate = b.addTranslateC(.{
        .root_source_file = b.path("../../lib/dm/c.h"),
        .target = target,
        .optimize = optimize,
    });
    kw_dm_translate.linkSystemLibrary("cairo", .{});
    const kw_dm_c_mod = kw_dm_translate.createModule();
    const kw_dm_mod = b.createModule(.{
        .root_source_file = b.path("lib/kwidgets/vendor/dm_c.kig"),
        .target = target,
        .optimize = optimize,
        .link_libc = true,
        .imports = &.{.{ .name = "c", .module = kw_dm_c_mod }},
    });
    kw_dm_mod.linkSystemLibrary("cairo", .{});

    const toml_mod = b.createModule(.{
        .root_source_file = b.path("lib/kwidgets/vendor/toml/src/root.zig"),
        .target = target,
        .optimize = optimize,
    });
    const kwidgets_mod = b.createModule(.{
        .root_source_file = b.path("lib/kwidgets/host.kig"),
        .target = target,
        .optimize = optimize,
        .link_libc = true,
        .imports = &.{
            .{ .name = "dm", .module = kw_dm_mod },
            .{ .name = "c", .module = kw_c_mod },
            .{ .name = "toml", .module = toml_mod },
        },
    });
    kwidgets_mod.linkSystemLibrary("cairo", .{});

    const house_imports = [4]std.Build.Module.Import{
        .{ .name = "c", .module = c_mod },
        .{ .name = "dm", .module = dm_mod },
        .{ .name = "pill_skin", .module = pill_mod },
        .{ .name = "kwidgets", .module = kwidgets_mod },
    };

    // ---- KGAMES, the free side ------------------------------------------------------------------
    const kg = b.addExecutable(.{
        .name = "kgames",
        .root_module = b.createModule(.{
            .root_source_file = b.path("src/kgames_main.kig"),
            .target = target,
            .optimize = optimize,
            .imports = &house_imports,
        }),
    });
    kg.root_module.linkSystemLibrary("c", .{});
    kg.root_module.linkSystemLibrary("cairo", .{});
    b.installArtifact(kg);

    const kg_run = b.addRunArtifact(kg);
    b.step("run", "Run kgames (free side): verbs on stdin, STATE on the last line")
        .dependOn(&kg_run.step);

    // ---- the free side's law, alone and fast (no cairo, no window) --------------------------------
    const law = b.addTest(.{
        .root_module = b.createModule(.{
            .root_source_file = b.path("src/allowance.kig"),
            .target = target,
            .optimize = optimize,
        }),
    });
    const run_law = b.addRunArtifact(law);
    b.step("law", "The allowance law: ceiling, daily credit, one civil day, no backwards clock")
        .dependOn(&run_law.step);

    // ---- the cabinet harness: kept, blocked on the cairo drift ------------------------------------
    const exe = b.addExecutable(.{
        .name = "kpoke",
        .root_module = b.createModule(.{
            .root_source_file = b.path("src/main.kig"),
            .target = target,
            .optimize = optimize,
            .imports = &(house_imports ++ [2]std.Build.Module.Import{
                .{ .name = "wl", .module = wl_mod },
                .{ .name = "present", .module = present_mod },
            }),
        }),
    });
    exe.root_module.linkSystemLibrary("c", .{});
    exe.root_module.linkSystemLibrary("cairo", .{});
    exe.root_module.linkSystemLibrary("wayland-client", .{});
    exe.root_module.linkSystemLibrary("xkbcommon", .{});
    exe.root_module.addSystemIncludePath(b.path("../../lib/wl/protocol"));
    exe.root_module.addCSourceFile(.{ .file = b.path("../../lib/wl/protocol/xdg-shell-protocol.c"), .flags = &.{} });
    // 2026-12-13: it builds now (the cairo slice and the module wiring both landed), so it is
    // installed like every other artefact. An uninstalled proof binary is a proof nobody can run.
    b.installArtifact(exe);
    b.step("cabinet", "Build the headless cabinet harness (THE REEF)")
        .dependOn(&exe.step);

    // ---- THE SHELF'S EYE: the pills bar and the focused tile have no window in this build ----------
    // Barticus asked for the glass pack on the shelf's pills, and a shelf nobody can look at would ship
    // that light unseen. This is the proof binary: the real layout, the real painter, one PNG.
    const shelf = b.addExecutable(.{
        .name = "shelfshot",
        .root_module = b.createModule(.{
            .root_source_file = b.path("src/shelf_shot.kig"),
            .target = target,
            .optimize = optimize,
            .imports = &house_imports,
        }),
    });
    shelf.root_module.linkSystemLibrary("c", .{});
    shelf.root_module.linkSystemLibrary("cairo", .{});
    b.installArtifact(shelf);
    const shelf_run = b.addRunArtifact(shelf);
    b.step("shelfshot", "Rasterise the shelf at 1x to /tmp/shelf.png (the glass pack's proof)")
        .dependOn(&shelf_run.step);

    // ---- THE MARK'S EYE: the key gem at five sizes -------------------------------------------------
    // A logo is judged at every size it is stamped at. This probe draws /tmp/mark-study.png so the keyhole
    // can be looked at at 420 px and at 44 px before anybody calls a shape the house mark.
    const mark = b.addExecutable(.{
        .name = "markstudy",
        .root_module = b.createModule(.{
            .root_source_file = b.path("src/mark_study.kig"),
            .target = target,
            .optimize = optimize,
            .imports = &house_imports,
        }),
    });
    mark.root_module.linkSystemLibrary("c", .{});
    mark.root_module.linkSystemLibrary("cairo", .{});
    b.installArtifact(mark);
    const mark_run = b.addRunArtifact(mark);
    b.step("markstudy", "Rasterise the key gem at five sizes to /tmp/mark-study.png")
        .dependOn(&mark_run.step);

    const tests = b.addTest(.{
        .root_module = b.createModule(.{
            .root_source_file = b.path("src/all_tests.kig"),
            .target = target,
            .optimize = optimize,
            .imports = &house_imports,
        }),
    });
    tests.root_module.linkSystemLibrary("c", .{});
    tests.root_module.linkSystemLibrary("cairo", .{});
    const run_tests = b.addRunArtifact(tests);
    b.step("test", "Run every test: layout, motion, maths, wallet, allowance, input, loop, render")
        .dependOn(&run_tests.step);
}
