# k-format-base32

K0345 · 五位编码 · **v0.2.0** · K `>=0.8.5` · [MIT](LICENSE) · [生态目录](https://github.com/kense-labs/kense/tree/main/ecosystem)

按 https://www.rfc-editor.org/rfc/rfc4648 编解码 Base32 与 Base32hex，支持有无填充、大小写折叠和可选混合换行。拒绝非法字符、长度、填充及非零尾位，错误位置为一基行与字节列。未提供 Crockford 或字符纠错。

## 架构与安装

根门面 [`format_base32.k`](format_base32.k) 暴露公开类型与 API，核心实现隔离在 [`internal/`](internal/) 目录。

在消费项目运行以下命令安装并锁定兼容版本，随后在源码中 `import format_base32;`：

```sh
k add kense-labs/k-format-base32 --version "^0.2.0"
k lock
k audit
```

## 本地验证与版本演进

[实现](format_base32.k) · [端到端测试](tests/e2e.k) · [形式化验证与反例](verification/README.md) · [变更日志](CHANGELOG.md)

```sh
k task ci
# 或分步执行：
k install --locked --offline
k test --locked --offline
k verify
k build --locked --offline
k publish --dry-run
```

验证域：两种字母表、两种填充方式及长度 0–16 的二进制序列，对照 Python base64 固定向量，检查正常、非法字符、额外填充与换行。另测 RFC foobar、非零尾位、大小写、分隔符与空字节往返。

[设计](DESIGN.md)、[接口草案](API.md)与[验收规划](ACCEPTANCE.md)保留立项约定；版本演进遵循 [SemVer 2.0.0](https://github.com/kense-labs/kense/blob/main/ecosystem/VERSIONING.md)。
