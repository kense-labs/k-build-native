namespace build_native;

import std;
import .internal.build_native_core;

struct NativePlan {
    ok:         bool = false,
    rc:         i64  = 0,
    step_count: i64  = 0,
    opt_level:  i64  = 0,
}

inline fn native_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "invalid_sources_or_opt_level"; }
    if rc == 2 { return "conflicting_debug_and_strip"; }
    return "unknown_error";
}

inline fn plan_native(sources: i64, opt_level: i64, debug_info: bool, strip_symbols: bool, link_static: bool) -> NativePlan {
    if sources <= 0 || opt_level < 0 || opt_level > 3 {
        return NativePlan { ok: false, rc: 1, .. };
    }
    if debug_info && strip_symbols {
        return NativePlan { ok: false, rc: 2, .. };
    }
    return NativePlan {
        ok:         true,
        rc:         0,
        step_count: build_native_core::calc_steps(sources, link_static),
        opt_level:  opt_level,
    };
}
