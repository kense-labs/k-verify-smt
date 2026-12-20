# k-verify-smt

K0869 · 符号约束表达 · **v0.1.1** · K `>=0.8.5` · [MIT](LICENSE) · [生态目录](https://github.com/kense-labs/kense/tree/main/ecosystem)

SMT-LIB2 线性约束公式生成器，校验标识符与关系算子（=/<=/</>=/>）并输出括号配平的 (assert (op lhs rhs)) 断言。

## 架构与安装

根门面 [`verify_smt.k`](verify_smt.k) 暴露公开类型与 API，核心实现隔离在 [`internal/`](internal/) 目录。

在消费项目运行以下命令安装并锁定兼容版本，随后在源码中 `import verify_smt;`：

```sh
k add kense-labs/k-verify-smt --version "^0.1.1"
k lock
k audit
```

## 本地验证与版本演进

[实现](verify_smt.k) · [端到端测试](tests/e2e.k) · [形式化验证与反例](verification/README.md) · [变更日志](CHANGELOG.md)

```sh
k task ci
# 或分步执行：
k install --locked --offline
k test --locked --offline
k verify
k build --locked --offline
k publish --dry-run
```

验证域：算子集合、合法/非法变量名与常量边界共 32 组 SMT-LIB2 公式生成。

[设计](DESIGN.md)、[接口草案](API.md)与[验收规划](ACCEPTANCE.md)保留立项约定；版本演进遵循 [SemVer 2.0.0](https://github.com/kense-labs/kense/blob/main/ecosystem/VERSIONING.md)。
