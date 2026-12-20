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
    assert(office_recalc::recalc_diagnostic(0) == "ok");
    assert(office_recalc::recalc_diagnostic(1) == "invalid_cell_node");
    assert(office_recalc::recalc_diagnostic(2) == "circular_formula_reference");
    assert(office_recalc::recalc_diagnostic(99) == "unknown_error");
    let cov_r_1 = office_recalc::mark_dependents(deps, 0, 0);
    assert(!cov_r_1.ok && cov_r_1.rc == 1);
    var cov_bad: i64[8] = [9, -1, -1, -1, -1, -1, -1, -1];
    let cov_oob = office_recalc::mark_dependents(cov_bad, 4, 0);
    assert(!cov_oob.ok && cov_oob.rc == 1);
    print("E2E OK");
}
