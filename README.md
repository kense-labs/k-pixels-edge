# k-pixels-edge

K1434 · 边缘提取 · **v0.1.0** · K `>=0.8.5` · [MIT](LICENSE) · [生态目录](https://github.com/kense-labs/kense/tree/main/ecosystem)

纯 K Sobel 3x3 梯度边缘检测算子，计算水平与垂直差分梯度幅值(|Gx|+|Gy|)并按阈值门限判定边缘响应。

## 架构与安装

根门面 [`pixels_edge.k`](pixels_edge.k) 暴露公开类型与 API，核心实现隔离在 [`internal/`](internal/) 目录。

在消费项目运行以下命令安装并锁定兼容版本，随后在源码中 `import pixels_edge;`：

```sh
k add kense-labs/k-pixels-edge --version "^0.1.0"
k lock
k audit
```

## 本地验证与版本演进

[实现](pixels_edge.k) · [端到端测试](tests/e2e.k) · [形式化验证与反例](verification/README.md) · [变更日志](CHANGELOG.md)

```sh
k task ci
# 或分步执行：
k install --locked --offline
k test --locked --offline
k verify
k build --locked --offline
k publish --dry-run
```

验证域：网格尺寸(3x3/非法)、阈值(-1..500)与阶跃/平坦图样共 24 组边缘检测验证。

[设计](DESIGN.md)、[接口草案](API.md)与[验收规划](ACCEPTANCE.md)保留立项约定；版本演进遵循 [SemVer 2.0.0](https://github.com/kense-labs/kense/blob/main/ecosystem/VERSIONING.md)。
