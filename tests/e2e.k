import std;
import template_sourcemap from "..";

fn main() {
    var sm = template_sourcemap::SourceMap { .. };
    assert(template_sourcemap::add_span(sm, 0, 5, 1, 1));
    assert(template_sourcemap::add_span(sm, 7, 10, 3, 4));

    var loc = template_sourcemap::SourceLoc { .. };
    assert(template_sourcemap::source_location(sm, 8, loc) == 0 && loc.found && loc.line == 3 && loc.col == 5);

    // Gap at offset 5..6 unmapped
    let rc_g = template_sourcemap::source_location(sm, 5, loc);
    assert(rc_g == 2 && !loc.found && template_sourcemap::sourcemap_diagnostic(rc_g) == "unmapped_location");

    // Invalid span & negative offset
    assert(!template_sourcemap::add_span(sm, 5, 2, 1, 1));
    assert(template_sourcemap::source_location(sm, -1, loc) == 1);
    print("E2E OK");
}
