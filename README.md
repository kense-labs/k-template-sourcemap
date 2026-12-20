# k-template-sourcemap

K0379 · 模板错误映射 · **v0.1.0** · K `>=0.8.5` · [MIT](LICENSE) · [生态目录](https://github.com/kense-labs/kense/tree/main/ecosystem)

模板错误源码位置映射表，按输出字节偏移有序记录映射段并反查对应的模板 (line, col)，严格拒绝越界或未映射偏移。

## 架构与安装

根门面 [`template_sourcemap.k`](template_sourcemap.k) 暴露公开类型与 API，核心实现隔离在 [`internal/`](internal/) 目录。

在消费项目运行以下命令安装并锁定兼容版本，随后在源码中 `import template_sourcemap;`：

```sh
k add kense-labs/k-template-sourcemap --version "^0.1.0"
k lock
k audit
```

## 本地验证与版本演进

[实现](template_sourcemap.k) · [端到端测试](tests/e2e.k) · [形式化验证与反例](verification/README.md) · [变更日志](CHANGELOG.md)

```sh
k task ci
# 或分步执行：
k install --locked --offline
k test --locked --offline
k verify
k build --locked --offline
k publish --dry-run
```

验证域：覆盖不同输出偏移 (0..12)、映射段边界与未覆盖空洞/负偏移共 26 组样本。

[设计](DESIGN.md)、[接口草案](API.md)与[验收规划](ACCEPTANCE.md)保留立项约定；版本演进遵循 [SemVer 2.0.0](https://github.com/kense-labs/kense/blob/main/ecosystem/VERSIONING.md)。
