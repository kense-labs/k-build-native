namespace build_native_core;

import std;

inline fn calc_steps(sources: i64, link_static: bool) -> i64 {
    return sources + (if link_static { 2 } else { 1 });
}
