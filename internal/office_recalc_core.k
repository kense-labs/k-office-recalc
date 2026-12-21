namespace office_recalc_core;

inline fn bit_val(idx: i64) -> i64 {
    return 1 << idx;
}

inline fn bit_on(mask: i64, idx: i64) -> bool {
    return idx >= 0 && idx < 63 && ((mask >> idx) & 1) == 1;
}
