namespace office_recalc;

import std;
import .internal.office_recalc_core;

struct RecalcResult {
    ok:          bool = false,
    rc:          i64  = 0,
    dirty_mask:  i64  = 0,
    dirty_count: i64  = 0,
}

inline fn recalc_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "invalid_cell_node"; }
    if rc == 2 { return "circular_formula_reference"; }
    return "unknown_error";
}

// next_dep[i] = dependent cell index or -1 if terminal
inline fn mark_dependents(next_dep: i64[8]&, node_count: i64, start_node: i64) -> RecalcResult {
    if node_count <= 0 || node_count > 8 || start_node < 0 || start_node >= node_count {
        return RecalcResult { ok: false, rc: 1, .. };
    }
    var mask:  i64 = 0;
    var count: i64 = 0;
    var cur = start_node;
    var steps: i64 = 0;
    while cur >= 0 {
        steps += 1;
        if steps > node_count { return RecalcResult { ok: false, rc: 2, .. }; }
        if !office_recalc_core::bit_on(mask, cur) {
            mask += office_recalc_core::bit_val(cur);
            count += 1;
        }
        let nxt = next_dep[cur & 7];
        if nxt >= node_count {
            return RecalcResult { ok: false, rc: 1, .. };
        }
        cur = nxt;
    }
    return RecalcResult { ok: true, rc: 0, dirty_mask: mask, dirty_count: count };
}
