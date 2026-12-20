namespace office_recalc_core;

fn bit_val(idx: i64) -> i64 {
    var b: i64 = 1;
    for _ in 0..idx { b = b * 2; }
    return b;
}

fn bit_on(mask: i64, idx: i64) -> bool {
    return ((mask / bit_val(idx)) % 2) == 1;
}
