# k-locale-contrast

K1317 · 色彩对比检查 · **v0.1.0** · K `>=0.8.5` · [MIT](LICENSE) · [生态目录](https://github.com/kense-labs/kense/tree/main/ecosystem)

WCAG 2.1 无障碍色彩对比度校验器，按相对亮度（千分制 0..1000）计算百分制对比度并判定 AA(4.5:1) 与 AAA(7.0:1) 达标等级。

## 架构与安装

根门面 [`locale_contrast.k`](locale_contrast.k) 暴露公开类型与 API，核心实现隔离在 [`internal/`](internal/) 目录。

在消费项目运行以下命令安装并锁定兼容版本，随后在源码中 `import locale_contrast;`：

```sh
k add kense-labs/k-locale-contrast --version "^0.1.0"
k lock
k audit
```

## 本地验证与版本演进

[实现](locale_contrast.k) · [端到端测试](tests/e2e.k) · [形式化验证与反例](verification/README.md) · [变更日志](CHANGELOG.md)

```sh
k task ci
# 或分步执行：
k install --locked --offline
k test --locked --offline
k verify
k build --locked --offline
k publish --dry-run
```

验证域：前景色亮度与背景色亮度组合共 48 组 WCAG 对比度验证。

[设计](DESIGN.md)、[接口草案](API.md)与[验收规划](ACCEPTANCE.md)保留立项约定；版本演进遵循 [SemVer 2.0.0](https://github.com/kense-labs/kense/blob/main/ecosystem/VERSIONING.md)。
