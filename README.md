# k-office-recalc

K1389 · 增量重算依赖 · **v0.1.1** · K `>=0.8.5` · [MIT](LICENSE) · [生态目录](https://github.com/kense-labs/kense/tree/main/ecosystem)

电子表格增量重算依赖图传播器，沿有向依赖链标记脏单元格并检测循环引用（`#REF! CYCLE`）。

## 架构与安装

根门面 [`office_recalc.k`](office_recalc.k) 暴露公开类型与 API，核心实现隔离在 [`internal/`](internal/) 目录。

在消费项目运行以下命令安装并锁定兼容版本，随后在源码中 `import office_recalc;`：

```sh
k add kense-labs/k-office-recalc --version "^0.1.1"
k lock
k audit
```

## 本地验证与版本演进

[实现](office_recalc.k) · [端到端测试](tests/e2e.k) · [形式化验证与反例](verification/README.md) · [变更日志](CHANGELOG.md)

```sh
k task ci
# 或分步执行：
k install --locked --offline
k test --locked --offline
k verify
k build --locked --offline
k publish --dry-run
```

验证域：节点依赖链、起点单元格与环路开关共 36 组增量重算传播验证。

[设计](DESIGN.md)、[接口草案](API.md)与[验收规划](ACCEPTANCE.md)保留立项约定；版本演进遵循 [SemVer 2.0.0](https://github.com/kense-labs/kense/blob/main/ecosystem/VERSIONING.md)。
