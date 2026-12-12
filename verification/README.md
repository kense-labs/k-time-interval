# 有限域契约验证

- 实现提交 `5d32c52ecbb922ed1a1be7bae951512202538ea2`，工具 `k v0.4.1-65-gaa152f5 (runtime ad0b647c1a57)`
- [端到端程序](../tests/e2e.k) 通过。验证范围为Unix 毫秒半开区间求交、平移与差集。支持公历 1–9999 年及下一年起点作为排他上界。反向、越界与空交集分别报告，错误保留目标。未处理时区日历或亚毫秒精度。
- [独立判据及枚举](model.k) 生成 256 个观察值，期望为真的有 26 个，为假的有 230 个。
- 输入边界为两个区间的四个端点分别枚举 -2 至 1 毫秒，按逐毫秒共同成员反推交集，核对相邻、空、反向和输出保留。端到端另测闰日、跨年平移、极端偏移和差集。
- 契约文件 SHA-256 为 `56e5871dd33e4710ba669fd9bc8c3f7355d3f2372b2fd66a246afbb06d8c3f20`。

## 结果

```text
states: 511 generated, 256 distinct, 0 left on queue, depth 2
actions (times enabled): Done=255 Evaluate=255
VERDICT: PASS
states: 513 generated, 257 distinct, 0 left on queue, depth 2
actions (times enabled): Done=256 Evaluate=256
VERDICT: PASS
```

TLC 穷举前 N−1 和全部 N 个观察值。每个编号由 K 测试程序的循环确定。每行包含编号、独立预期、实际判定与后置条件。模型校验判定相符且后置条件成立。检查对象是实际 K 代码在有限域内的结果表，不覆盖未枚举输入、真实并发交错、编译器正确性或外部服务行为。

## 反例

在临时副本把 `lo >= hi` 改为 `lo > hi` 后，第 0 号观察值出现反例。预期 0，实际 1，后置条件 0。模型中反转 Observed 判断也触发 ContractHolds 违规。原始源码未被更改。

## 复核

运行 `k run tests/e2e.k` 和 `k run verification/model.k`。正式复核使用 kense 主仓库的 [验证脚本](https://github.com/kense-labs/kense/blob/main/ecosystem/verify.py) 和 dmoka/skills 的 model-check-design 工具。
