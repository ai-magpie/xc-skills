---
name: committing-changes
description: 工作完成、需要提交时使用：按约定式提交规范整理提交信息并推送。不用于审查改动——用 xc:reviewing-changes。
---

# 提交与推送

按 **约定式提交（Conventional Commits 1.0.0）** 规范拆分提交、撰写提交信息并推送。

- 规范：<https://www.conventionalcommits.org/zh-hans/v1.0.0/>
- 与语义化版本对应：`fix` → PATCH，`feat` → MINOR，`BREAKING CHANGE` → MAJOR

**开始前说明**：使用 `xc:committing-changes`，按约定式提交规范处理。

## 第 0 步：先拿意图

提交信息里的「为什么」必须来自用户，不能由 diff 反推。开工前确认三件事，缺一件就问，不要编：

1. 这次改的是**什么**（功能、修复、重构，还是文档/构建）
2. **为什么**改（问题背景、需求单号）
3. 关联的 issue / 需求号

用户只给了一句「提交一下」时，先读 `git diff`，再用一句话复述理解并请确认，然后才写 message。

## 项目规则的优先级

存在以下任一配置时，**以项目配置为准**，本技能只做兜底：

- `commitlint.config.{js,mjs,cjs,ts}`、`.commitlintrc.{js,yml,json}`
- `package.json` 里的 `commitlint` 字段
- `CONTRIBUTING.md` 里的提交约定、分支命名约定

特别注意 `type-enum`：项目可能收窄或扩展类型集合，此时不要用下面的默认表硬套。

## 提交信息格式

```
<type>[可选 scope][可选 !]: <description>

[可选 body]

[可选 footer(s)]
```

- `type` 后接可选 `(scope)`、可选 `!`、**英文半角冒号加空格**，再跟描述
- `body` 与描述之间空一行；`footer` 与 body 之间空一行
- 描述是变更的简短总结，不以句号结尾；建议不超过 72 字符（commitlint 默认上限 100）

## type 的取值

**规范强制使用的两类**：

| type | 含义 | 对应版本 |
| --- | --- | --- |
| `feat` | 新增功能 | MINOR |
| `fix` | 修复 bug | PATCH |

**社区通行扩展**（来自 commitlint 的 `config-conventional`，规范本身允许任意 type）：

| type | 含义 |
| --- | --- |
| `build` | 构建系统、依赖、外部接口 |
| `chore` | 非业务性杂务、工具配置 |
| `ci` | 持续集成流程 |
| `docs` | 文档 |
| `style` | 格式、缩进、空格（不改逻辑） |
| `refactor` | 重构（不改行为） |
| `perf` | 性能优化 |
| `test` | 测试用例 |
| `revert` | 还原提交，配 `Refs: <被还原的 sha>` |

判断口诀：**用户能感知的行为变化 → `feat` / `fix`；感知不到 → 其余**。

## 破坏性变更

两种写法，至少用其一，`BREAKING CHANGE` 必须全大写：

```
feat!: 移除 v1 配置格式支持

BREAKING CHANGE: 配置文件中 deprecated 字段不再被读取，需迁移到新版字段。
```

```
feat(config): 支持多环境配置

BREAKING CHANGE: 配置结构从数组改为对象，旧配置需要一次性迁移。
```

- `!` 放在 `:` 之前：`feat(api)!:`
- 用了 `!` 时脚注可以省，但推荐两者都写，让 CHANGELOG 与人工阅读都清楚
- 破坏性变更可以是**任意 type** 的提交，`refactor`、`fix` 都可能带

## footer 写法

每行一个令牌，采用 git trailer 形式：

```
Closes: #123
Refs: #456
Reviewed-by: 张三
BREAKING CHANGE: 旧接口 /v1/user 已删除
```

- 令牌之间用 `-` 连接（如 `Reviewed-by`），`BREAKING CHANGE` 是唯一允许带空格的例外
- 关闭类用 `Closes` / `Fixes`，仅引用用 `Refs`
- 令牌的值可以跨行，直到下一个令牌出现

## 步骤

### 1. 盘点改动

```bash
git status --short
git diff --stat
git diff
```

分成三类：属于本次任务的、顺手改的（格式化、拼写）、不该提交的（`.env`、本地配置、密钥、构建产物）。

### 2. 定提交粒度

一个提交讲一件事。代码、它的测试、对应文档放在一起。

**该拆开**：功能与纯格式化、重命名与重命名后的逻辑修改、依赖升级与使用新依赖的代码、修 A 与修 B。

**该合并**：代码与测试、接口变更与调用方更新（拆开会出现编译不过的中间态）。

规范对此的建议很直接：**一个提交符合多个类型时，回退并拆成多次提交**。

### 3. 逐条起草

先写 type 和描述，再补 body 说明取舍，最后挂 footer。

### 4. 校验

项目有 commitlint 时直接跑：

```bash
echo "feat(api): 支持批量查询" | npx commitlint
```

没有工具就对照下面的自检清单。

### 5. 提交并推送

```bash
git add <明确列出的文件>
git commit -m "<type>(<scope>): <描述>" -m "<body>" -m "<footer>"
git fetch origin
git rebase origin/<branch>
git push origin <branch>
```

推送后回读一次 `git log --oneline -5`，确认格式没有被改变。

## 自检清单

- [ ] 每个提交都以 type 开头，冒号为英文半角且后有空格
- [ ] `feat` / `fix` 用对了：用户可感知的新增或修复
- [ ] scope 是描述代码部分的名词，不是路径
- [ ] 描述不以句号结尾，一句话说清改了什么
- [ ] body 写的是「为什么」，不是把 diff 抄一遍
- [ ] 破坏性变更用 `!` 或 `BREAKING CHANGE:` 标了，且全大写
- [ ] footer 用 `Token: value` 形式
- [ ] 没有夹带无关文件（`git show --stat HEAD`）
- [ ] 没有密钥、密码、内网地址
- [ ] 只推自己的功能分支

## 红旗

出现任一条就停下重做：

- 提交信息是「修改」「更新」「优化」「fix bug」
- 一个提交里既有重命名又有逻辑改动
- 破坏性变更没标，靠 reviewer 自己发现
- 把 `--force` 推到 main / master / develop
- 一次推送里有三个以上互不相关的主题
- 为了让 commitlint 通过而改 type，而不是拆提交

## 边界

| 情况 | 走哪个技能 |
| --- | --- |
| 提交前要先审查改动 | `xc:reviewing-changes` |
| 不确定测试是否通过 | `xc:running-tests` |
| 改动本身还没写完 | `xc:implementing` |
