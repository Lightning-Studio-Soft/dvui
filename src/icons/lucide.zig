/// The icons dvui's own widgets draw (a dialog's close button, the dropdown
/// and expander arrows, the text-entry menu, the grid's sort arrows, the
/// debug window's buttons).
///
/// Lucide icons — https://lucide.dev — ISC License, with the icons Lucide
/// derived from Feather under the MIT License: see `lucide/LICENSE`.
/// Copyright (c) 2026 Lucide Icons and Contributors; Copyright (c) 2013-present Cole Bemis.
/// Changed: converted from Lucide 1.88.0's SVGs to TinyVG with `zig build svg2tvg`.
///
/// The demos (`src/Examples*`) still draw `entypo`; nothing else in the
/// library may, so an app that never shows the demos carries no Entypo
/// pictograms (CC BY-SA 4.0). The test below holds that line.
pub const arrow_right_left = @embedFile("lucide/arrow-right-left.tvg");
pub const chevron_down = @embedFile("lucide/chevron-down.tvg");
pub const chevron_right = @embedFile("lucide/chevron-right.tvg");
pub const chevron_up = @embedFile("lucide/chevron-up.tvg");
pub const clipboard = @embedFile("lucide/clipboard.tvg");
pub const copy = @embedFile("lucide/copy.tvg");
pub const menu = @embedFile("lucide/menu.tvg");
pub const scissors = @embedFile("lucide/scissors.tvg");
pub const search = @embedFile("lucide/search.tvg");
pub const undo_2 = @embedFile("lucide/undo-2.tvg");
pub const x = @embedFile("lucide/x.tvg");

const std = @import("std");

test "the library's own widgets draw no Entypo pictogram" {
    // Every library file that draws or can draw an icon; the demos
    // (`Examples.zig`, `Examples/`) are left out on purpose. An upstream
    // merge that brings back `dvui.entypo.cross` (or any other) fails here.
    const sources = [_][]const u8{
        "dvui.zig",
        "Debug.zig",
        "Dialogs.zig",
        "Window.zig",
        "App.zig",
        "native_dialogs.zig",
        "struct_ui.zig",
        "render.zig",
        "render_tvg.zig",
        "widgets/AnimateWidget.zig",
        "widgets/BoxWidget.zig",
        "widgets/ButtonWidget.zig",
        "widgets/CacheSizeWidget.zig",
        "widgets/CacheWidget.zig",
        "widgets/ColorPickerWidget.zig",
        "widgets/ContextWidget.zig",
        "widgets/DockingWidget.zig",
        "widgets/DropdownWidget.zig",
        "widgets/FlexBoxWidget.zig",
        "widgets/FloatingMenuWidget.zig",
        "widgets/FloatingTooltipWidget.zig",
        "widgets/FloatingWidget.zig",
        "widgets/FloatingWindowWidget.zig",
        "widgets/FocusGroupWidget.zig",
        "widgets/GridWidget.zig",
        "widgets/IconWidget.zig",
        "widgets/LabelWidget.zig",
        "widgets/MenuItemWidget.zig",
        "widgets/MenuWidget.zig",
        "widgets/OsWindowWidget.zig",
        "widgets/OverlayWidget.zig",
        "widgets/PanedWidget.zig",
        "widgets/PlotWidget.zig",
        "widgets/ReorderWidget.zig",
        "widgets/ScaleWidget.zig",
        "widgets/ScrollAreaWidget.zig",
        "widgets/ScrollBarWidget.zig",
        "widgets/ScrollContainerWidget.zig",
        "widgets/SuggestionWidget.zig",
        "widgets/TabsWidget.zig",
        "widgets/TextEntryWidget.zig",
        "widgets/TextLayoutWidget.zig",
        "widgets/TreeWidget.zig",
        "widgets/VirtualParentWidget.zig",
        "widgets/DockingWidget/Layout.zig",
    };
    var found: usize = 0;
    inline for (sources) |name| {
        const text = @embedFile("../" ++ name);
        var at: usize = 0;
        while (std.mem.indexOfPos(u8, text, at, "entypo.")) |i| : (at = i + 1) {
            if (std.mem.startsWith(u8, text[i..], "entypo.zig")) continue;
            const line_start = if (std.mem.lastIndexOfScalar(u8, text[0..i], '\n')) |n| n + 1 else 0;
            const line_end = std.mem.indexOfScalarPos(u8, text, i, '\n') orelse text.len;
            std.debug.print("src/{s}: {s}\n", .{ name, std.mem.trim(u8, text[line_start..line_end], " ") });
            found += 1;
        }
    }
    try std.testing.expectEqual(0, found);
}
