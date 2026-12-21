# 有限域契约验证

- 实现提交 `39b2a4a6a7fb8fbc8c885a060dcf313ec31b72c0`，工具 `k v0.8.5 (runtime 05df1a2ae2ee)`
- [端到端程序](../tests/e2e.k) 通过。验证范围为二维标准线性规划求解器（max c1*x1 + c2*x2, s.t. a_i1*x1 + a_i2*x2 <= b_i, x>=0），准确识别不可行问题与无界问题。
- [独立判据及枚举](model.k) 生成 16 个观察值，期望为真的有 10 个，为假的有 6 个。
- 输入边界为目标系数、约束右端项（含矛盾负右端）组合共 24 组状态，绝不对不可行问题报告最优解。
- 契约文件 SHA-256 为 `a9f58103e717c7ba99546c5c9c2ce7dbe74531ba9df09fb8f8eb4e6b0aedd886`。

## 结果

```text
states: 31 generated, 16 distinct, 0 left on queue, depth 2
actions (times enabled): Done=15 Evaluate=15
VERDICT: PASS
states: 33 generated, 17 distinct, 0 left on queue, depth 2
actions (times enabled): Done=16 Evaluate=16
VERDICT: PASS
```

TLC 穷举前 N−1 和全部 N 个观察值。每个编号由 K 测试程序的循环确定。每行包含编号、独立预期、实际判定与后置条件。模型校验判定相符且后置条件成立。检查对象是实际 K 代码在有限域内的结果表，不覆盖未枚举输入、真实并发交错、编译器正确性或外部服务行为。

## 反例

在临时副本把 `    if !any_feasible {` 改为 `    if false {` 后，第 1 号观察值出现反例。预期 0，实际 1，后置条件 0。模型中反转 Observed 判断也触发 ContractHolds 违规。原始源码未被更改。

## 复核

运行 `k run tests/e2e.k` 和 `k run verification/model.k`。正式复核使用 kense 主仓库的 [验证脚本](https://github.com/kense-labs/kense/blob/main/ecosystem/verify.py) 和 dmoka/skills 的 model-check-design 工具。
