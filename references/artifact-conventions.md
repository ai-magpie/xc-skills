# 产物约定

所有技能的输出都落在**目标仓库**的 `docs/xc/` 下。本文件是唯一事实源，技能正文只引用、不重复定义。

## 目录结构

```text
docs/xc/
├── project-profile.md          # 项目画像（各技能公共第一步，见 project-profile.md）
├── standards.md                # 编码规范（coding-standards 产出，被 implementing/reviewing 引用）
├── env.md                      # 环境配置（env-setup 产出）
├── mcp.md                      # MCP 清单与治理（mcp-setup 产出）
├── codebase/                   # 代码地图（understanding-codebase）
├── requirements/               # 需求分析（analyzing-requirements）
├── plans/                      # 实施计划（writing-plans）
├── reviews/                    # 逐文件审查（reviewing-changes）
├── tests/                      # 测试记录（writing-tests / running-tests）
├── design/                     # 提测文档（design-doc）
├── release/                    # 上线手册（release-guide）
└── triage/                     # 排查记录（troubleshooting）
```

单文件产物（`standards.md` 等）永远只有一份，覆盖更新；带日期的产物只增不改。

## 命名

**带日期的产物**：`YYYY-MM-DD-<feature>.md`

- `feature` 用 kebab-case，与分支名后半段一致，例如 `order-refund`
- 同一天同一 feature 再出一版：追加 `-v2`，不要覆盖旧文件
- 例：`docs/xc/plans/2026-12-14-order-refund.md`

**不带日期的产物**：`standards.md`、`env.md`、`mcp.md`、`project-profile.md`——这类描述"项目当前状态"，覆盖即可。

## 头部元信息

每份产物开头必须有：

```markdown
<!-- xc:meta
skill: reviewing-changes
date: 2026-12-14
base: 3f2a1bc
head: 9d4e0f1
scope: src/order/**
-->
```

- `skill`：生成它的技能名
- `base` / `head`：与仓库状态相关的产物必填（review、design、release）
- `scope`：本次涉及的范围，便于日后定位

没有元信息的产物视为不可追溯，评审时不予采信。

## 生产者与消费者

| 产物                 | 谁写                             | 谁读                                     |
| -------------------- | -------------------------------- | ---------------------------------------- |
| `project-profile.md` | 任一技能首次探测后               | 全部技能                                 |
| `standards.md`       | `coding-standards`               | `implementing`、`reviewing-changes`      |
| `env.md`             | `env-setup`                      | `running-tests`、`troubleshooting`       |
| `mcp.md`             | `mcp-setup`                      | `troubleshooting`                        |
| `codebase/`          | `understanding-codebase`         | `analyzing-requirements`、`implementing` |
| `requirements/`      | `analyzing-requirements`         | `writing-plans`、`design-doc`            |
| `plans/`             | `writing-plans`                  | `implementing`                           |
| `tests/`             | `writing-tests`、`running-tests` | `design-doc`、`release-guide`            |
| `reviews/`           | `reviewing-changes`              | 合并决策                                 |
| `design/`            | `design-doc`                     | `release-guide`、测试同学                |
| `release/`           | `release-guide`                  | 发布执行人                               |
| `triage/`            | `troubleshooting`                | 复盘、防复发                             |

读的时候：**存在就用，不存在就生成**。不要假设产物一定在。

## 内容规则

1. **可追溯**：每条结论指向 `文件:行` 或 commit SHA。指不到的不写。
2. **不贴大段原文**：日志摘关键行，代码摘关键段，全量内容用路径引用。
3. **不写凭证**：密钥、token、密码、内网地址一律不出现。需要时写"见环境变量 X"。
4. **不写无法验证的表述**：「优化了性能」「提升了体验」这类不算结论，要么给数字，要么删掉。
5. **中文正文**：命令、代码、路径保持原样。

## 生命周期

| 类型                 | 何时清理                            |
| -------------------- | ----------------------------------- |
| `plans/`             | 需求上线后可归档到 `plans/archive/` |
| `triage/`            | 结案后保留，作为复盘素材            |
| `reviews/`           | 合并后保留，作为变更依据            |
| `standards.md`       | 长期，随项目演进更新                |
| `project-profile.md` | 依赖或构建方式变化时更新            |

## 与分支的关系

产物随特性分支提交，与代码同生命周期：

- 在特性分支上生成，跟着分支一起合并
- 不跨分支 cherry-pick 产物——它描述的是那次变更的状态
- 合并冲突时保留双方内容，按日期排列

## 目录不存在时

技能负责创建目录（`mkdir -p`），不要因为目录缺失就跳过产物。产物缺失等于这一步没做完。

## 检查

提交前自查：

```bash
ls docs/xc/
grep -rl "${TOKEN_PATTERN}" docs/xc/ || true
```

第二条命中任何凭证，先清理再提交。
