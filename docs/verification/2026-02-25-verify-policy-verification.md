# Verification: Verify Policy (Legacy-Safe, New-Change Strict)

## Policy
- 历史遗留问题不一次性阻断。
- 新增或修改的业务逻辑必须满足当前门禁：
  - `npm run lint`
  - `npm run verify`
  - 缺少自动化测试时补 `docs/verification/*.md` 证据。

## Applied To
- `miniprogram/**`
- `cloudfunctions/**`

## Validation Sample
### Command Output
- `npm run verify`
- `npm run verify:ci`

### Result
- Expected: 命令通过；当逻辑变更无测试/验证说明时失败。
- Actual:
- Conclusion: `PASS` / `FAIL`

## Follow-up
- 在引入更严格 ESLint 规则前，先评估历史存量修复成本。
- 规则收紧时优先使用“按变更文件 lint”的方式，避免全量历史问题阻断交付。
