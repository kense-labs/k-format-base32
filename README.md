# k-format-base32

K0345 · 五位编码 · **实验性实现** · [MIT](LICENSE) · [生态目录](https://github.com/kense-labs/kense/tree/main/ecosystem)

按 https://www.rfc-editor.org/rfc/rfc4648 编解码 Base32 与 Base32hex，支持有无填充、大小写折叠和可选混合换行。拒绝非法字符、长度、填充及非零尾位，错误位置为一基行与字节列。未提供 Crockford 或字符纠错。

## 使用与验证

在消费项目运行 `k add kense-labs/k-format-base32` 和 `k lock`，然后在源码中使用 `import format_base32;`。

[实现](format_base32.k) · [端到端示例](tests/e2e.k) · [验证记录与反例](verification/README.md)

~~~sh
k install --locked --offline
k test --locked --offline
k verify
k build --locked --offline
~~~

两种字母表、两种填充方式及长度 0–16 的二进制序列，对照 Python base64 固定向量，检查正常、非法字符、额外填充与换行。另测 RFC foobar、非零尾位、大小写、分隔符与空字节往返。

[设计](DESIGN.md)、[接口草案](API.md)和[验收规划](ACCEPTANCE.md)保留立项时的约定。已验证边界以当前证据为准。
