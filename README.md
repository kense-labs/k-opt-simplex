# k-opt-simplex

K1663 · 线性规划 · **v0.1.1** · K `>=0.8.5` · [MIT](LICENSE) · [生态目录](https://github.com/kense-labs/kense/tree/main/ecosystem)

二维标准线性规划求解器（max c1*x1 + c2*x2, s.t. a_i1*x1 + a_i2*x2 <= b_i, x>=0），准确识别不可行问题与无界问题。

## 架构与安装

根门面 [`opt_simplex.k`](opt_simplex.k) 暴露公开类型与 API，核心实现隔离在 [`internal/`](internal/) 目录。

在消费项目运行以下命令安装并锁定兼容版本，随后在源码中 `import opt_simplex;`：

```sh
k add kense-labs/k-opt-simplex --version "^0.1.1"
k lock
k audit
```

## 本地验证与版本演进

[实现](opt_simplex.k) · [端到端测试](tests/e2e.k) · [形式化验证与反例](verification/README.md) · [变更日志](CHANGELOG.md)

```sh
k task ci
# 或分步执行：
k install --locked --offline
k test --locked --offline
k verify
k build --locked --offline
k publish --dry-run
```

验证域：目标系数、约束右端项（含矛盾负右端）组合共 24 组状态，绝不对不可行问题报告最优解。

[设计](DESIGN.md)、[接口草案](API.md)与[验收规划](ACCEPTANCE.md)保留立项约定；版本演进遵循 [SemVer 2.0.0](https://github.com/kense-labs/kense/blob/main/ecosystem/VERSIONING.md)。
