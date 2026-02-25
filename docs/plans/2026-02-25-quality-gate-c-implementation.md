# Quality Gate C Implementation Plan

> **For Claude:** REQUIRED SUB-SKILL: Use superpowers:executing-plans to implement this plan task-by-task.

**Goal:** 将当前 B 方案升级为 C 方案：CI 成为合并阻断门禁，并确保本地与 CI 校验口径一致。

**Architecture:** 复用现有 `scripts/verify-change.sh` 作为单一质量检查入口；本地使用 `npm run verify`，CI 使用 `npm run verify:ci`。平台层通过分支保护把 `quality-gate` workflow 设为 Required Status Check，实现阻断合并。

**Tech Stack:** GitHub Actions, Node.js 18, npm scripts, Bash

---

### Task 1: 固化并验证 CI 门禁入口

**Files:**
- Modify: `.github/workflows/quality-gate.yml`
- Modify: `package.json`
- Test: 本地命令验证（无新增测试文件）

**Step 1: 校验 workflow 触发范围**

确认 `pull_request` 与目标分支 push 均触发 `quality-gate`。

**Step 2: 校验 `verify:ci` 行为**

Run: `npm run verify:ci`
Expected: 能在本地 fallback 到最近提交差异，CI 中基于 `origin/$GITHUB_BASE_REF` 差异运行。

**Step 3: 提交门禁入口改动（若有）**

```bash
git add .github/workflows/quality-gate.yml package.json
git commit -m "ci: enforce quality gate workflow entry"
```

### Task 2: 分支保护与 Required Status Check 生效

**Files:**
- Create: `docs/verification/2026-02-25-branch-protection-verification.md`
- Modify: `AGENTS.md`

**Step 1: 平台配置（GitHub 仓库设置）**

在仓库 `Settings -> Branches -> Branch protection rules` 中对默认分支启用：
- Require a pull request before merging
- Require status checks to pass before merging
- Required checks: `Quality Gate / verify`

**Step 2: 记录配置证据**

在 `docs/verification/2026-02-25-branch-protection-verification.md` 记录截图链接、配置项、操作者与时间。

**Step 3: 更新规范为“强制阻断已生效”**

将 `AGENTS.md` 第 6 节从“已接入，待平台强制”更新为“已强制阻断”。

### Task 3: 建立“遗留代码不阻断，新改动必须达标”的过渡策略

**Files:**
- Modify: `scripts/verify-change.sh`
- Modify: `AGENTS.md`
- Create: `docs/verification/2026-02-25-verify-policy-verification.md`

**Step 1: 将 lint 收敛到变更文件（可选）**

若后续切回更严格 ESLint 规则，优先对“变更文件集合”执行 lint，避免一次性被历史遗留代码阻断。

**Step 2: 明确策略文档**

在 `AGENTS.md` 增加一行：
- 遗留问题可存量存在，但新增/修改文件必须通过当前门禁。

**Step 3: 记录策略验证**

写入 `docs/verification/2026-02-25-verify-policy-verification.md`，包含一次成功 PR 校验样例。

### Task 4: 回归验证与发布

**Files:**
- Modify: `README.md`（可选，补充贡献者入口）
- Test: `npm run verify`, `npm run verify:ci`

**Step 1: 本地验证**

Run: `npm run verify`
Expected: 通过。

**Step 2: CI 验证**

发起一条测试 PR，确保 `Quality Gate / verify` 成功后才能 merge。

**Step 3: 提交并说明发布条件**

```bash
git add AGENTS.md scripts/verify-change.sh docs/verification/ README.md
git commit -m "docs: finalize C quality gate rollout"
```

