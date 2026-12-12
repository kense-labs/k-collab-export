# 空间数据导出接口草案

建议导入名为 `collab_export`。以下为讨论用伪签名，未承诺 K ABI。

```text
export_data(input, options) -> Result
export_diagnostic(error) -> Diagnostic
```

| 契约 | 含义 |
| --- | --- |
| 输入 | 成员和版本化操作，首个夹具使用「为空间数据导出构造最小有效成员和版本化操作，调用 export_data。对照组覆盖两名成员并发编辑后重连」 |
| 成功 | 返回协作视图或变更记录，可按[验收用例](ACCEPTANCE.md)复核 |
| 失败 | 保留错误分类和出错上下文。过期操作不得覆盖已确认的新版本 |
| 生命周期 | 调用方持有输入。跨调用保存的数据须显式复制或转移所有权 |
