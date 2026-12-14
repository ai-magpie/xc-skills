# xc-skills

编程专家技能组。12 项独立能力，每一项都可单独触发，靠共享的产物约定组合，不依赖流程编排。

## 结构

```
.
├── .claude-plugin/plugin.json   # 插件声明（全局安装时用）
├── references/                  # 跨技能共享的约定
│   ├── artifact-conventions.md  # 产物目录与命名
│   └── project-profile.md       # 项目画像模板
└── skills/                      # 12 个独立技能，每个一个目录
    ├── analyzing-requirements/SKILL.md  # 需求分析
    ├── writing-plans/SKILL.md           # 编写实施计划
    ├── implementing/SKILL.md            # 编码实现
    ├── committing-changes/SKILL.md      # 提交与推送
    ├── reviewing-changes/SKILL.md       # 逐文件审查
    ├── testing/SKILL.md                 # 测试验证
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

| 技能 | 职责 |
| --- | --- |
| `xc:analyzing-requirements` | 需求拆解、验收标准、影响面分析 |
| `xc:writing-plans` | 把需求拆成任务级实施计划：改哪些文件、顺序、每步验收点 |
| `xc:implementing` | 依据计划与规范编码 |
| `xc:committing-changes` | 原子化提交、规范 commit message、推送 |
| `xc:reviewing-changes` | 与 baseline 逐文件比对审查 |
| `xc:testing` | 运行测试并解释结果 |
| `xc:troubleshooting` | 问题定位与排查 |

**产物型（名词，表示交付物的种类）**

| 技能 | 职责 |
| --- | --- |
| `xc:coding-standards` | 检查项目实际代码与既有规则，生成该项目专属的编程规范 |
| `xc:design-doc` | 生成提测用的需求设计文档 |
| `xc:release-guide` | 生成上线手册及注意事项 |
| `xc:env-setup` | 探测项目并生成可复现的环境配置 |
| `xc:mcp-setup` | 管理 MCP server 清单、权限边界与凭证方式 |

## 命名规则

1. 全小写 kebab-case，只用 ASCII，不超过 3 个词。
2. **过程型用动名词**：`analyzing-requirements`、`writing-plans`、`implementing`、`committing-changes`、`reviewing-changes`、`testing`、`troubleshooting`。
3. **产物型用名词**：`coding-standards`、`design-doc`、`release-guide`、`env-setup`、`mcp-setup`。
4. **用后缀组成族，不用前缀**：`-changes` 归过程（committing / reviewing），`-plans` 归计划的写与执行，`-doc` / `-guide` 归产物。
5. 不用非通用缩写：`std`（标准库）、`env`（环境变量）、`req`（request）都不单独使用。
6. `description` 一律以 `Use when ...` 开头，写触发条件而不是能力介绍。
7. 全局安装后统一以 `xc:` 前缀调用，命名空间由 `plugin.json` 的 `name` 提供，目录名不再加前缀。

## 状态

结构已建立，各 `SKILL.md` 内容待填写。

## License

MIT
