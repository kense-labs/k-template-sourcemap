namespace template_sourcemap_core;

import std;

inline fn span_valid(st: i64, en: i64, line: i64, col: i64) -> bool {
    return st >= 0 && en > st && line >= 1 && col >= 1;
}
