# 有限域契约验证

- 实现提交 `ee8b7349008213005cc5f3109ed9dc6cf2825f5c`，工具 `k v0.8.5 (runtime 05df1a2ae2ee)`
- [端到端程序](../tests/e2e.k) 通过。验证范围为原生目标构建描述规划器，校验源码数量、优化级别（0..3）及 debug 与 strip 冲突约束，输出编译步骤数。
- [独立判据及枚举](model.k) 生成 60 个观察值，期望为真的有 24 个，为假的有 36 个。
- 输入边界为源码数、优化级别 -1..4、debug 与 strip 开关共 48 组构建规划验证。
- 契约文件 SHA-256 为 `ac2b0fc08fb821d1a9ac907d2f292003a8da2d62022e95704129b3bb4e9bbba7`。

## 结果

```text
states: 119 generated, 60 distinct, 0 left on queue, depth 2
actions (times enabled): Done=59 Evaluate=59
VERDICT: PASS
states: 121 generated, 61 distinct, 0 left on queue, depth 2
actions (times enabled): Done=60 Evaluate=60
VERDICT: PASS
```

TLC 穷举前 N−1 和全部 N 个观察值。每个编号由 K 测试程序的循环确定。每行包含编号、独立预期、实际判定与后置条件。模型校验判定相符且后置条件成立。检查对象是实际 K 代码在有限域内的结果表，不覆盖未枚举输入、真实并发交错、编译器正确性或外部服务行为。

## 反例

在临时副本把 `    if debug_info && strip_symbols {` 改为 `    if false && debug_info && strip_symbols {` 后，第 23 号观察值出现反例。预期 0，实际 1，后置条件 0。模型中反转 Observed 判断也触发 ContractHolds 违规。原始源码未被更改。

## 复核

运行 `k run tests/e2e.k` 和 `k run verification/model.k`。正式复核使用 kense 主仓库的 [验证脚本](https://github.com/kense-labs/kense/blob/main/ecosystem/verify.py) 和 dmoka/skills 的 model-check-design 工具。
