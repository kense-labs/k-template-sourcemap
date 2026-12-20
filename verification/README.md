# 有限域契约验证

- 实现提交 `5bd22a83ad854a813931eba5f47c66a1cd90a829`，工具 `k v0.8.5 (runtime 05df1a2ae2ee)`
- [端到端程序](../tests/e2e.k) 通过。验证范围为模板错误源码位置映射表，按输出字节偏移有序记录映射段并反查对应的模板 (line, col)，严格拒绝越界或未映射偏移。
- [独立判据及枚举](model.k) 生成 16 个观察值，期望为真的有 8 个，为假的有 8 个。
- 输入边界为覆盖不同输出偏移 (0..12)、映射段边界与未覆盖空洞/负偏移共 26 组样本。
- 契约文件 SHA-256 为 `625807cfc6ffee67b543f769d700502d3a736e01e64adf67309e8b1db8f06d1e`。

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

在临时副本把 `if out_offset >= s.out_start && out_offset < s.out_end {` 改为 `if out_offset >= s.out_start && out_offset <= s.out_end + 10 {` 后，第 6 号观察值出现反例。预期 0，实际 1，后置条件 0。模型中反转 Observed 判断也触发 ContractHolds 违规。原始源码未被更改。

## 复核

运行 `k run tests/e2e.k` 和 `k run verification/model.k`。正式复核使用 kense 主仓库的 [验证脚本](https://github.com/kense-labs/kense/blob/main/ecosystem/verify.py) 和 dmoka/skills 的 model-check-design 工具。
