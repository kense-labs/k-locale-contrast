# 有限域契约验证

- 实现提交 `9220381e8428d3fde031db28ad63dfc8629fe134`，工具 `k v0.8.5 (runtime 05df1a2ae2ee)`
- [端到端程序](../tests/e2e.k) 通过。验证范围为WCAG 2.1 无障碍色彩对比度校验器，按相对亮度（千分制 0..1000）计算百分制对比度并判定 AA(4.5:1) 与 AAA(7.0:1) 达标等级。
- [独立判据及枚举](model.k) 生成 24 个观察值，期望为真的有 16 个，为假的有 8 个。
- 输入边界为前景色亮度与背景色亮度组合共 48 组 WCAG 对比度验证。
- 契约文件 SHA-256 为 `e15f9b9bf61f4e3817de992bdadc0ac3c901a1fbe4d135c0739c4b1db1b172e8`。

## 结果

```text
states: 47 generated, 24 distinct, 0 left on queue, depth 2
actions (times enabled): Done=23 Evaluate=23
VERDICT: PASS
states: 49 generated, 25 distinct, 0 left on queue, depth 2
actions (times enabled): Done=24 Evaluate=24
VERDICT: PASS
```

TLC 穷举前 N−1 和全部 N 个观察值。每个编号由 K 测试程序的循环确定。每行包含编号、独立预期、实际判定与后置条件。模型校验判定相符且后置条件成立。检查对象是实际 K 代码在有限域内的结果表，不覆盖未枚举输入、真实并发交错、编译器正确性或外部服务行为。

## 反例

在临时副本把 `    let ratio_x100 = ((hi + 50) * 100) / (lo + 50);` 改为 `    let ratio_x100 = 100;` 后，第 5 号观察值出现反例。预期 1，实际 1，后置条件 0。模型中反转 Observed 判断也触发 ContractHolds 违规。原始源码未被更改。

## 复核

运行 `k run tests/e2e.k` 和 `k run verification/model.k`。正式复核使用 kense 主仓库的 [验证脚本](https://github.com/kense-labs/kense/blob/main/ecosystem/verify.py) 和 dmoka/skills 的 model-check-design 工具。
