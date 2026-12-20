import std;
import template_sourcemap from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var sm = template_sourcemap::SourceMap { .. };
    assert(template_sourcemap::add_span(sm, 0, 4, 1, 1));
    assert(template_sourcemap::add_span(sm, 6, 10, 2, 10));

    var idx: i64 = 0;
    for raw_off in 0..16 {
        let off = raw_off - 2; // -2 .. 13
        let in_first = off >= 0 && off < 4;
        let in_second = off >= 6 && off < 10;
        let expected = in_first || in_second;
        var loc = template_sourcemap::SourceLoc { .. };
        let rc = template_sourcemap::source_location(sm, off, loc);
        let actual = rc == 0;
        let post = if in_first {
            loc.found && loc.line == 1 && loc.col == 1 + off
        } else if in_second {
            loc.found && loc.line == 2 && loc.col == 10 + (off - 6)
        } else {
            !loc.found && rc != 0
        };
        law(idx, expected, actual, post);
        idx += 1;
    }
}
