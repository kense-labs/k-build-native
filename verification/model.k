import std;
import build_native from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    for src in 0..3 {
        for opt in 0..5 {
            for dbg in 0..2 {
                for strp in 0..2 {
                    let exp = src > 0 && opt <= 3 && !(dbg == 1 && strp == 1);
                    let r = build_native::plan_native(src, opt, dbg == 1, strp == 1, false);
                    let post = if exp { r.rc == 0 && r.step_count == src + 1 && r.opt_level == opt } else { r.rc > 0 };
                    law(idx, exp, r.ok, post);
                    idx += 1;
                }
            }
        }
    }
}
