# k-education-notebook

K1963 · 交互笔记文档 · **v0.1.0** · K `>=0.8.5` · [MIT](LICENSE) · [生态目录](https://github.com/kense-labs/kense/tree/main/ecosystem)

交互式教学笔记文档校验器，验证单元类型 (1=Markdown/2=Code)、代码单元执行序号单调递增及编译错误拦截。

## 架构与安装

根门面 [`education_notebook.k`](education_notebook.k) 暴露公开类型与 API，核心实现隔离在 [`internal/`](internal/) 目录。

在消费项目运行以下命令安装并锁定兼容版本，随后在源码中 `import education_notebook;`：

```sh
k add kense-labs/k-education-notebook --version "^0.1.0"
k lock
k audit
```

## 本地验证与版本演进

[实现](education_notebook.k) · [端到端测试](tests/e2e.k) · [形式化验证与反例](verification/README.md) · [变更日志](CHANGELOG.md)

```sh
k task ci
# 或分步执行：
k install --locked --offline
k test --locked --offline
k verify
k build --locked --offline
k publish --dry-run
```

验证域：单元类型、执行序号与代码编译状态共 16 组笔记读取验证。

[设计](DESIGN.md)、[接口草案](API.md)与[验收规划](ACCEPTANCE.md)保留立项约定；版本演进遵循 [SemVer 2.0.0](https://github.com/kense-labs/kense/blob/main/ecosystem/VERSIONING.md)。
