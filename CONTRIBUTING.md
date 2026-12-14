# 贡献指南

本仓库是纯文档型 Claude 插件：15 个技能、2 份共享约定、1 套校验脚本。改动的门槛不在代码复杂度，而在**约定的一致性**——所以质量保障全部靠可执行脚本，不靠口头约定。

仓库是公开仓库：提交前确认不含密钥、内网地址、客户数据；`.env*` 已在 `.gitignore` 中，Secret Scanning 与 Push Protection 均已开启。

## 环境

```bash
node -v      # 26.x（见 .nvmrc），>=22 即可
pnpm -v      # 12.x（packageManager 字段已锁定）
pnpm install # 装依赖，并自动启用 husky 钩子
```

`shellcheck` 可选（`brew install shellcheck`），装了本地 `pnpm lint:sh` 才会真跑；CI 始终用 `bash -n` 兜底。

## 本地检查

| 命令                | 做什么                                              |
| ------------------- | --------------------------------------------------- |
| `pnpm lint`         | 全量：Prettier 校验 + Markdown 结构 + 技能结构 + sh |
| `pnpm format`       | 用 Prettier 重排并写入                              |
| `pnpm lint:md`      | 只查 Markdown 结构（`.markdownlint-cli2.jsonc`）    |
| `pnpm check:skills` | 只跑 `tests/validate-skills.sh`                     |
| `pnpm commitlint`   | 手动校验一条提交信息                                |

提交时会自动跑 `.husky/pre-commit`（lint-staged，只处理暂存文件）和 `.husky/commit-msg`（commitlint）。**钩子失败就修，不要 `--no-verify`。**

## 新增一个技能

1. 建目录 `skills/<name>/`，命名遵循 README 的命名规则（kebab-case、≤3 词、过程型动名词 / 产物型名词）。
2. 写 `SKILL.md`，frontmatter 只放两个字段：
   - `name`：与目录名完全一致；
   - `description`：中文，说明「什么时候用」，句式统一为「……时使用」，20–250 字符；有冲突风险时补「不用于……——用 `xc:<对应技能>`」。
3. 正文必备：**铁律**、完成判据、红旗、边界；建议补何时用、输入、步骤、输出。
4. 在 `README.md` 技能一览表登记，并在 `tests/trigger-cases.md` 增加触发用例。
5. 跑 `pnpm lint`，全绿再提交。

技能体积上限 20000 字节，`references/` 里的路径必须在 `artifact-conventions.md` 有定义——这两条校验脚本会拦。

## 提交规范

Conventional Commits，`type` 只取 11 类：`feat` `fix` `docs` `style` `refactor` `perf` `test` `build` `ci` `chore` `revert`。

- 标题：`<type>(<scope>): <描述>`，英文半角冒号加空格，描述 ≤72 字符，不以句号结尾。
- 一个提交只说一件事；代码与测试、文档与示例可以同提交。
- 破坏性变更加 `!` 或 `BREAKING CHANGE:`（全大写）。
- `git commit` 会加载 `.gitmessage` 模板；`git config --local commit.template .gitmessage` 已配置。

## PR

- 标准流程：`git switch -c <type>/<topic>` → push → 开 PR → 三项检查通过 → Squash merge。
- 说清动机与影响面；`description` 变更会影响技能路由，请在 PR 里单列。
- `main` 受分支保护：不能直接 push、不能强推或删除，只能通过 PR 合并。
- 合并前必须通过三项 CI 检查：技能结构、格式化与静态检查、提交信息（含 PR 内每个提交）。
- 合并后源分支自动删除；不用手动清理。
