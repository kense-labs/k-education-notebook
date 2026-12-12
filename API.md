# 交互笔记文档接口草案

建议导入名为 `education_notebook`。以下为讨论用伪签名，未承诺 K ABI。

```text
read_notebook(input, options) -> Result
notebook_diagnostic(error) -> Diagnostic
```

| 契约 | 含义 |
| --- | --- |
| 输入 | 示例材料和项目快照，首个夹具使用「为交互笔记文档构造最小有效示例材料和项目快照，调用 read_notebook。对照组覆盖可运行示例和含预期错误的片段」 |
| 成功 | 返回教学内容或评测结果，可按[验收用例](ACCEPTANCE.md)复核 |
| 失败 | 保留错误分类和出错上下文。无法编译的示例不能计为通过 |
| 生命周期 | 调用方持有输入。跨调用保存的数据须显式复制或转移所有权 |
