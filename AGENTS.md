# Repository Guidelines

## 1) 项目结构与模块组织
本仓库包含微信小程序前端与云函数。

- `miniprogram/`：小程序源码（页面、组件、`*.js`/`*.json`/`*.wxml`/`*.wxss`）。
- `cloudfunctions/`：云函数目录（每个函数独立 `package.json`）。
- `openspec/`：需求变更、规格与任务文档。
- 根目录配置：`project.config.json`、`project.private.config.json`、`sitemap.json`、`package.json`。

页面/组件保持“四件套同名”约定：`name.js`、`name.json`、`name.wxml`、`name.wxss`。

## 2) 开发与验证命令
- `npm install`：安装根目录依赖。
- `npm run lint`：执行全仓 ESLint（强制通过）。
- `npm run verify`：执行本地质量门禁（lint + 变更校验）。
- `npm run verify:ci`：CI 场景下执行质量门禁（基于 PR base 分支做差异检查）。
- `cd miniprogram && npm install`：安装小程序依赖。
- `cd cloudfunctions/<function> && npm install`：安装对应云函数依赖。
- 微信开发者工具：依赖变更后执行 `工具 -> 构建 npm`。

说明：当前子包 `npm test` 多为占位脚本，不能作为有效测试结论。

## 3) 代码风格与命名规范
- 语言：JavaScript（CommonJS）。
- 缩进：2 空格；分号风格与所在文件保持一致。
- 命名：目录使用小写或 kebab-case；文件名与目录功能一致。
- 约束：禁止提交明显无关改动、调试垃圾日志、敏感信息。

## 4) 治理规范（立即生效，人工与 AI 同规）
本仓库采用 **B 方案**：文档强约束 + 本地门禁 + 评审证据，立即生效。

- 所有提交来源（人工开发、AI 代理）执行同一标准。
- 任何可执行代码变更必须先通过 `npm run lint`。
- 合并前必须通过 `npm run verify`。
- 新增或修改业务逻辑时，必须补充对应测试或验证用例；当前不设覆盖率阈值，但禁止“逻辑变更无测试说明”合并。
- 受影响功能必须完成手工验证并记录路径与结果（小程序页面或云函数调用链）。
- 暂未补自动化测试时，需在 `docs/verification/*.md` 记录验证证据。
- 遗留问题允许存量存在，但新增/修改文件必须通过当前门禁。
- 提交信息必须使用 Conventional Commits（如 `feat: ...`、`fix: ...`、`docs: ...`）。

## 5) PR 要求（强制）
每个 PR 必须包含以下信息，否则不予合并：

- 变更摘要与影响路径（例如 `miniprogram/packageAPI/...`）。
- 验证证据：执行命令、结果摘要、手工验证步骤与结论。
- 按 `.github/PULL_REQUEST_TEMPLATE.md` 填写必填项。
- UI 变更截图或 GIF（如有界面变更）。
- 风险点与回滚方案。
- 关联 issue/spec（如适用）。

## 6) 方案 C（进行中）
已接入 CI 工作流：`.github/workflows/quality-gate.yml`，执行 `npm run verify:ci`。

当前待你在代码托管平台完成以下强制项（完成后即进入“阻断合并”状态）：
- 在默认分支启用 `Require a pull request before merging`
- 启用 `Require status checks to pass before merging`
- Required Status Check 添加 `Quality Gate / verify`

完成后请在以下文件记录证据：
- `docs/verification/2026-02-25-branch-protection-verification.md`
- `docs/verification/2026-02-25-verify-policy-verification.md`

## 7) 安全与配置注意事项
- 禁止提交密钥、令牌、私有环境参数。
- 发布前检查 `miniprogram/config.js` 的环境配置与云环境 ID。
- `project.private.config.json` 视为本地配置文件，不用于共享个人偏好。
