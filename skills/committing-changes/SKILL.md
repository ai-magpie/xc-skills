---
name: committing-changes
description: 工作完成、需要提交时使用：切成原子提交、写规范的 commit message、推送。
---

# 提交与推送

把一个已完成的工作切成若干原子提交，写可追溯的 message，然后推送到远端。

**开始前说明**：使用 `xc:committing-changes` 拆分并提交。

## 输入

- `git status` 与 `git diff`：本次到底改了什么
- 需求或计划（可选）：用于写 message 里的「为什么」
- 项目既有规则：commitlint、husky、CONTRIBUTING、分支命名约定。存在就优先遵循，本技能只做兜底

## 步骤

### 1. 盘点改动

```bash
git status --short
git diff --stat
git diff
```

把改动分成三类：

- **属于本次任务的**：正常提交
- **顺手改的**：格式化、拼写、无关清理 —— 单独提交，或直接丢弃
- **不该提交的**：`.env`、本地配置、密钥、大文件、构建产物 —— 排除

### 2. 定提交粒度

一个提交只讲一件事。同一件事的代码、该代码的测试、对应文档放在一起。

**该拆开的**：

- 功能改动 与 纯格式化
- 重命名 与 重命名之后的逻辑修改
- 依赖升级 与 使用新依赖的代码
- 修 A 的 bug 与 修 B 的 bug

**该合并的**：

- 代码与它的测试
- 接口变更与它的调用方更新（拆开会出现编译不过的中间态）

### 3. 写 message

```
<type>(<scope>): <主旨>

<为什么这么改、取舍是什么>
```

- `type`：`feat` / `fix` / `refactor` / `test` / `docs` / `chore` / `perf` / `build` / `ci`
- `scope`：模块或目录名，可省略
- 主旨：祈使句，不加句号，不超过 50 个字符
- body：解释「为什么」，不要重复「改了什么」——diff 已经说了
- 关联：`Refs #123`、`Closes #123`

反例：

- `fix bug`
- `update`
- `修改`
- `feat: 优化了一些东西`

### 4. 提交前自检

- [ ] 每个提交单独 checkout 后能编译通过（条件允许就验证一次）
- [ ] 没有夹带无关文件：`git show --stat HEAD`
- [ ] 没有密钥、密码、内网地址
- [ ] 生成产物符合项目约定：该提交的提交，该忽略的忽略
- [ ] 当前测试状态已知；没跑过就先走 `xc:running-tests`

### 5. 推送

```bash
git fetch origin
git rebase origin/<branch>   # 有分叉时
git push origin <branch>
```

- 只 push 自己的功能分支
- 共享分支不 force push；确实需要时用 `--force-with-lease`，并且先通知相关人
- 推送后确认远端 SHA 与本地一致

## 完成判据

- 每个提交能独立解释，不需要连着看前后两个才看懂
- `git log --oneline` 能读成一条有逻辑的变更序列
- 远端分支与本地一致，CI 正常跑起来

## 红旗

出现任一条就停下重做：

- 一个提交里既有重命名又有逻辑改动，无法一眼看出行为差异
- message 是「修改」「更新」「优化」
- 提交了 `.env`、密钥、`node_modules`、构建产物
- 把 `--force` 推到了 main / master / develop
- 一次推送里包含三个以上互不相关的主题

## 边界

| 情况 | 走哪个技能 |
| --- | --- |
| 提交前要先审查改动 | `xc:reviewing-changes` |
| 不确定测试是否通过 | `xc:running-tests` |
| 改动本身还没写完 | `xc:implementing` |
