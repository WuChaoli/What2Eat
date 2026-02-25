# Verification Notes

当代码变更涉及业务逻辑，且暂未补自动化测试时，需在本目录新增一份验证记录文件，作为 `npm run verify` 与 PR 审核证据。

建议文件名：

- `YYYY-MM-DD-<scope>-verification.md`
- 示例：`2026-02-25-cloudfunctions-openapi-verification.md`

建议内容模板：

```md
# Verification: <scope>

## Change Summary
- 变更文件：
- 变更目的：

## Validation Steps
1.
2.
3.

## Expected Result
- 

## Actual Result
- 

## Risk / Rollback
- 风险：
- 回滚：
```
