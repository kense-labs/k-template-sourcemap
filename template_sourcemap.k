namespace template_sourcemap;

import std;
import .internal.template_sourcemap_core;

struct MapSpan {
    out_start: i64 = 0,
    out_end:   i64 = 0,
    src_line:  i64 = 0,
    src_col:   i64 = 0,
}

struct SourceMap {
    spans: MapSpan[16] = [MapSpan { .. }; 16],
    count: i64         = 0,
}

struct SourceLoc {
    line:  i64  = 0,
    col:   i64  = 0,
    found: bool = false,
}

inline fn sourcemap_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "invalid_offset"; }
    return "unmapped_location";
}

inline fn add_span(sm: SourceMap&, out_start: i64, out_end: i64, src_line: i64, src_col: i64) -> bool {
    if sm.count >= 16 || !template_sourcemap_core::span_valid(out_start, out_end, src_line, src_col) {
        return false;
    }
    sm.spans[(sm.count) & 15] = MapSpan { out_start: out_start, out_end: out_end, src_line: src_line, src_col: src_col };
    sm.count += 1;
    return true;
}

inline fn source_location(sm: SourceMap&, out_offset: i64, out: SourceLoc&) -> i64 {
    out = SourceLoc { .. };
    if out_offset < 0 {
        return 1;
    }
    for i in sm.count {
        let s = sm.spans[(i) & 15];
        if out_offset >= s.out_start && out_offset < s.out_end {
            out = SourceLoc { line: s.src_line, col: s.src_col + (out_offset - s.out_start), found: true };
            return 0;
        }
    }
    return 2;
}
