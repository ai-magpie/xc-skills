# xc-skills

编程专家技能组。15 项独立能力，每一项都可单独触发，靠共享的产物约定组合，不依赖流程编排。

## 结构

```text
.
├── .claude-plugin/plugin.json   # 插件声明（全局安装时用）
├── references/                  # 跨技能共享的约定
│   ├── artifact-conventions.md  # 产物目录、命名、元信息、生产者与消费者
│   └── project-profile.md       # 项目画像模板与探测清单
└── skills/                      # 15 个独立技能，每个一个目录
    ├── understanding-codebase/SKILL.md  # 读懂陌生代码
    ├── analyzing-requirements/SKILL.md  # 需求分析
    ├── writing-plans/SKILL.md           # 编写实施计划
    ├── writing-tests/SKILL.md           # 补写测试用例
    ├── implementing/SKILL.md            # 编码实现
    ├── refactoring/SKILL.md             # 行为不变的重构
    ├── committing-changes/SKILL.md      # 提交与推送
    ├── reviewing-changes/SKILL.md       # 逐文件审查
    ├── running-tests/SKILL.md           # 运行测试并解释结果
    ├── troubleshooting/SKILL.md         # 问题排查
    ├── coding-standards/SKILL.md        # 编程规范生成
    ├── design-doc/SKILL.md              # 提测用需求设计文档
    ├── release-guide/SKILL.md           # 上线手册
    ├── env-setup/SKILL.md               # 环境配置
    └── mcp-setup/SKILL.md               # MCP 配置管理
```

## 技能一览

命名表达的是「做什么」，不是「第几步」，下表顺序仅为阅读方便。

**过程型（动名词，表示一次完整的动作）**

| 技能                        | 职责                                         | 什么时候不该用                            |
| --------------------------- | -------------------------------------------- | ----------------------------------------- |
| `xc:understanding-codebase` | 接手陌生代码：模块清单、入口、调用链、已知坑 | 已知坏点的定位，用 `troubleshooting`      |
| `xc:analyzing-requirements` | 需求拆解、验收标准、影响面分析               | 需求已明确到文件级，用 `writing-plans`    |
| `xc:writing-plans`          | 任务级实施计划：改哪些文件、顺序、每步验收点 | 单文件小改动不值得出计划                  |
| `xc:writing-tests`          | 补用例、覆盖边界条件、先写测试               | 只跑现有测试，用 `running-tests`          |
| `xc:implementing`           | 依据计划与规范编码                           | 改结构不改行为，用 `refactoring`          |
| `xc:refactoring`            | 行为不变地调整结构，测试必须全绿             | 顺带加功能，用 `implementing`             |
| `xc:committing-changes`     | 原子化提交、规范 commit message、推送        | —                                         |
| `xc:reviewing-changes`      | 与 baseline 逐文件比对审查                   | —                                         |
| `xc:running-tests`          | 运行测试并解释结果                           | 缺用例要补，用 `writing-tests`            |
| `xc:troubleshooting`        | 问题定位与排查                               | 需要整体理解，用 `understanding-codebase` |

**产物型（名词，表示交付物的种类）**

| 技能                  | 职责                                                 |
| --------------------- | ---------------------------------------------------- |
| `xc:coding-standards` | 检查项目实际代码与既有规则，生成该项目专属的编程规范 |
| `xc:design-doc`       | 生成提测用的需求设计文档                             |
| `xc:release-guide`    | 生成上线手册及注意事项                               |
| `xc:env-setup`        | 探测项目并生成可复现的环境配置                       |
| `xc:mcp-setup`        | 管理 MCP server 清单、权限边界与凭证方式             |

## 命名规则

1. 全小写 kebab-case，只用 ASCII，不超过 3 个词。
2. **过程型用动名词，产物型用名词**。
3. **活动级用裸动名词**，不带宾语：`implementing`、`refactoring`、`troubleshooting`。
4. **对象级带宾语**，说明作用对象：`understanding-codebase`、`analyzing-requirements`、`writing-plans`、`writing-tests`、`running-tests`、`committing-changes`、`reviewing-changes`。
5. **成对关系用共享词表达**，不另造前缀：`writing-tests` / `running-tests` 同属 `-tests`，`committing-changes` / `reviewing-changes` 同属 `-changes`。前缀只留给插件名 `xc:`。
6. 不用非通用缩写：`std`（标准库）、`env`（环境变量）、`req`（request）都不单独使用。
7. `description` 一律以 `Use when ...` 开头，并在有冲突风险时补一句 `Not for ... — use xc:<对应技能>`。

## 校验

```bash
bash tests/validate-skills.sh
```

检查结构、命名、description 句式、体积上限、必备章节、目录卫生、交叉引用、产物路径与 README 一致性。CI 在每个 PR 上跑同一脚本。

路由测试用例在 `tests/trigger-cases.md`，跑法与判定标准见 `tests/README.md`。

## 状态

15 个技能的 `name` + `description` + 正文均已完成首版。

每篇统一结构：**铁律** → 何时用 → 输入 → 步骤 → 输出 → 完成判据 → 红旗 → 常见借口 → 边界。

`references/` 是跨技能的唯一事实源：产物路径与命名看 `artifact-conventions.md`，项目探测看 `project-profile.md`，技能正文不重复定义。

产物统一落在 `docs/xc/` 下：`requirements/`、`plans/`、`reviews/`、`tests/`、`design/`、`release/`、`triage/`、`codebase/`、`env.md`、`standards.md`、`mcp.md`。

数量已达预设上限 15–16，后续新增需先证明与现有技能的边界。

## License

MIT
