# 有限域契约验证

- 实现提交 `0c5edc63cb973ae36e5d735c4d1f1030afbb7e45`，工具 `k v0.8.5 (runtime 05df1a2ae2ee)`
- [端到端程序](../tests/e2e.k) 通过。验证范围为电子表格增量重算依赖图传播器，沿有向依赖链标记脏单元格并检测循环引用（`#REF! CYCLE`）。
- [独立判据及枚举](model.k) 生成 20 个观察值，期望为真的有 5 个，为假的有 15 个。
- 输入边界为节点依赖链、起点单元格与环路开关共 36 组增量重算传播验证。
- 契约文件 SHA-256 为 `9d426bceaf96ed9a8d143594d4025b99f37402a1ff9d2106bcce9eedc919d215`。

## 结果

```text
states: 39 generated, 20 distinct, 0 left on queue, depth 2
actions (times enabled): Done=19 Evaluate=19
VERDICT: PASS
states: 41 generated, 21 distinct, 0 left on queue, depth 2
actions (times enabled): Done=20 Evaluate=20
VERDICT: PASS
```

TLC 穷举前 N−1 和全部 N 个观察值。每个编号由 K 测试程序的循环确定。每行包含编号、独立预期、实际判定与后置条件。模型校验判定相符且后置条件成立。检查对象是实际 K 代码在有限域内的结果表，不覆盖未枚举输入、真实并发交错、编译器正确性或外部服务行为。

## 反例

在临时副本把 `        if steps > node_count { return RecalcResult { ok: false, rc: 2, .. }; }` 改为 `        if steps > node_count { return RecalcResult { ok: true, rc: 0, dirty_mask: mask, dirty_count: count }; }` 后，第 11 号观察值出现反例。预期 0，实际 1，后置条件 0。模型中反转 Observed 判断也触发 ContractHolds 违规。原始源码未被更改。

## 复核

运行 `k run tests/e2e.k` 和 `k run verification/model.k`。正式复核使用 kense 主仓库的 [验证脚本](https://github.com/kense-labs/kense/blob/main/ecosystem/verify.py) 和 dmoka/skills 的 model-check-design 工具。
