import std;
import build_native from "..";

fn main() {
    let p = build_native::plan_native(3, 2, false, true, true);
    assert(p.ok && p.step_count == 5 && p.opt_level == 2);

    let bad = build_native::plan_native(3, 2, true, true, false);
    assert(!bad.ok && bad.rc == 2);
    assert(build_native::native_diagnostic(bad.rc) == "conflicting_debug_and_strip");
    assert(build_native::native_diagnostic(99) == "unknown_error");
    let e1 = build_native::plan_native(0, 2, false, false, false);
    assert(!e1.ok && e1.rc == 1);
    print("E2E OK");
}
