import std;
import office_recalc from "..";

fn main() {
    var deps: i64[8] = [1, 2, -1, -1, -1, -1, -1, -1];
    let r = office_recalc::mark_dependents(deps, 4, 0);
    assert(r.ok && r.dirty_count == 3 && r.dirty_mask == 7);

    var cyc: i64[8] = [1, 2, 0, -1, -1, -1, -1, -1];
    let e = office_recalc::mark_dependents(cyc, 4, 0);
    assert(!e.ok && e.rc == 2);
    assert(office_recalc::recalc_diagnostic(e.rc) == "circular_formula_reference");

    let leaf = office_recalc::mark_dependents(deps, 4, 3);
    assert(leaf.ok && leaf.dirty_count == 1 && leaf.dirty_mask == 8);
    print("E2E OK");
}
