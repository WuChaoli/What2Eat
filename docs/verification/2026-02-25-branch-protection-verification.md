# Verification: Branch Protection (Quality Gate C)

## Scope
- Repository: `What2Eat`
- Target branch: `<main|master>`
- Goal: 将 `Quality Gate / verify` 设为必需状态检查，阻断未通过校验的合并。

## Platform Configuration Checklist
在 GitHub 仓库设置中完成以下项：

1. `Settings -> Branches -> Branch protection rules`
2. 目标分支启用 `Require a pull request before merging`
3. 启用 `Require status checks to pass before merging`
4. Required checks 选择：`Quality Gate / verify`
5. （可选）启用 `Require branches to be up to date before merging`

## Evidence
- Configured by:
- Configured at (local time):
- Screenshot links:
  - Branch protection rule overview:
  - Required checks list:

## Validation Steps
1. 提交一个故意失败的 PR（例如缺少验证说明）
2. 确认 `Quality Gate / verify` 失败且 PR 无法合并
3. 修复后再次推送，确认状态通过后允许合并

## Validation Result
- Expected:
- Actual:
- Conclusion: `PASS` / `FAIL`

## Notes
- 若 workflow 名称或 job 名称调整，Required check 显示名会变化，需要同步更新分支保护规则。
