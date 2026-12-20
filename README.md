# k-build-native

K0889 · 原生构建描述 · **v0.1.0** · K `>=0.8.5` · [MIT](LICENSE) · [生态目录](https://github.com/kense-labs/kense/tree/main/ecosystem)

原生目标构建描述规划器，校验源码数量、优化级别（0..3）及 debug 与 strip 冲突约束，输出编译步骤数。

## 架构与安装

根门面 [`build_native.k`](build_native.k) 暴露公开类型与 API，核心实现隔离在 [`internal/`](internal/) 目录。

在消费项目运行以下命令安装并锁定兼容版本，随后在源码中 `import build_native;`：

```sh
k add kense-labs/k-build-native --version "^0.1.0"
k lock
k audit
```

## 本地验证与版本演进

[实现](build_native.k) · [端到端测试](tests/e2e.k) · [形式化验证与反例](verification/README.md) · [变更日志](CHANGELOG.md)

```sh
k task ci
# 或分步执行：
k install --locked --offline
k test --locked --offline
k verify
k build --locked --offline
k publish --dry-run
```

验证域：源码数、优化级别 -1..4、debug 与 strip 开关共 48 组构建规划验证。

[设计](DESIGN.md)、[接口草案](API.md)与[验收规划](ACCEPTANCE.md)保留立项约定；版本演进遵循 [SemVer 2.0.0](https://github.com/kense-labs/kense/blob/main/ecosystem/VERSIONING.md)。
