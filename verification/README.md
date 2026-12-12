# 有限域契约验证

- 实现提交 `83dd809678528799c7c3b97a1ffd3a49dd95965f`，工具 `k v0.4.1-65-gaa152f5 (runtime ad0b647c1a57)`
- [端到端程序](../tests/e2e.k) 通过。验证范围为按 https://www.rfc-editor.org/rfc/rfc4648 编解码 Base32 与 Base32hex，支持有无填充、大小写折叠和可选混合换行。拒绝非法字符、长度、填充及非零尾位，错误位置为一基行与字节列。未提供 Crockford 或字符纠错。
- [独立判据及枚举](model.k) 生成 272 个观察值，期望为真的有 136 个，为假的有 136 个。
- 输入边界为两种字母表、两种填充方式及长度 0–16 的二进制序列，对照 Python base64 固定向量，检查正常、非法字符、额外填充与换行。另测 RFC foobar、非零尾位、大小写、分隔符与空字节往返。
- 契约文件 SHA-256 为 `b7e22e52ed2be0f9780e8aa061bb05fed3a0778312f59254d96e7053e05b899a`。

## 结果

```text
states: 543 generated, 272 distinct, 0 left on queue, depth 2
actions (times enabled): Done=271 Evaluate=271
VERDICT: PASS
states: 545 generated, 273 distinct, 0 left on queue, depth 2
actions (times enabled): Done=272 Evaluate=272
VERDICT: PASS
```

TLC 穷举前 N−1 和全部 N 个观察值。每个编号由 K 测试程序的循环确定。每行包含编号、独立预期、实际判定与后置条件。模型校验判定相符且后置条件成立。检查对象是实际 K 代码在有限域内的结果表，不覆盖未枚举输入、真实并发交错、编译器正确性或外部服务行为。

## 反例

在临时副本把 `radix::decode(src, alphabet(hex)` 改为 `radix::decode(src, alphabet(!hex)` 后，第 4 号观察值出现反例。预期 1，实际 1，后置条件 0。模型中反转 Observed 判断也触发 ContractHolds 违规。原始源码未被更改。

## 复核

运行 `k run tests/e2e.k` 和 `k run verification/model.k`。正式复核使用 kense 主仓库的 [验证脚本](https://github.com/kense-labs/kense/blob/main/ecosystem/verify.py) 和 dmoka/skills 的 model-check-design 工具。
