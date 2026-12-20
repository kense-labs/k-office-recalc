import std;
import office_recalc from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    for cyc in 0..2 {
        for st in 0..5 {
            for nc_i in 0..2 {
                let nc = if nc_i == 0 { 0 } else { 4 };
                var deps: i64[8] = [1, 2, if cyc == 1 { 0 } else { -1 }, -1, -1, -1, -1, -1];
                let in_r = nc > 0 && st < nc;
                let hits_cyc = cyc == 1 && st <= 2;
                let exp = in_r && !hits_cyc;
                let r = office_recalc::mark_dependents(deps, nc, st);
                let ec = if st == 3 { 1 } else { 3 - st };
                let post = if exp {
                    r.rc == 0 && r.dirty_count == ec && r.dirty_mask > 0
                } else {
                    r.rc > 0 && r.dirty_count == 0
                };
                law(idx, exp, r.ok, post);
                idx += 1;
            }
        }
    }
}
