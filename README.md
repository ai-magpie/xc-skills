# xc-skills

编程专家技能组。11 项独立能力，每一项都可单独触发，靠共享的产物约定组合，不依赖流程编排。

## 结构

```
.
├── .claude-plugin/plugin.json   # 插件声明（全局安装时用）
├── references/                  # 跨技能共享的约定
│   ├── artifact-conventions.md  # 产物目录与命名
│   └── project-profile.md       # 项目画像模板
└── skills/                      # 11 个独立技能，每个一个目录
    ├── coding-standards/SKILL.md  # 从项目检查得出编程规范
    ├── env-setup/SKILL.md         # 项目环境配置
    ├── mcp-setup/SKILL.md         # MCP 配置管理
    ├── req-analysis/SKILL.md      # 需求分析
    ├── implement/SKILL.md         # 编码实现
    ├── commit/SKILL.md            # 提交与推送
    ├── review/SKILL.md            # 逐文件审查
    ├── test/SKILL.md              # 测试验证
    ├── design-doc/SKILL.md        # 需求设计文档
    ├── release-guide/SKILL.md     # 上线手册
    └── triage/SKILL.md            # 问题排查
```

## 技能一览

| 技能 | 职责 |
| --- | --- |
| `xc:coding-standards` | 检查项目实际代码与既有规则，生成该项目专属的编程规范 |
| `xc:env-setup` | 探测项目并生成可复现的环境配置 |
| `xc:mcp-setup` | 管理 MCP server 清单、权限边界与凭证方式 |
| `xc:req-analysis` | 需求拆解、验收标准、影响面分析 |
| `xc:implement` | 依据需求与规范编码 |
| `xc:commit` | 原子化提交、规范 commit message、推送 |
| `xc:review` | 与 baseline 逐文件比对审查 |
| `xc:test` | 运行测试并解释结果 |
| `xc:design-doc` | 生成需求设计文档 |
| `xc:release-guide` | 生成上线手册及注意事项 |
| `xc:triage` | 问题定位与排查 |

## 命名规则

1. 全小写 kebab-case，只用 ASCII，长度不超过 3 个词。
2. **单动词够清楚就用单动词**（`implement`、`commit`、`review`、`test`、`triage`）。
3. 动词或名词单独出现有歧义时，补上对象（`req-analysis`、`design-doc`、`release-guide`、`env-setup`、`mcp-setup`）。
4. 不用非通用缩写：`std`（标准库）、`env`（环境变量）、`req`（request）都不单独使用。
5. 名字回答"这一步产出什么、做什么"，不回答"属于第几步"；顺序由文档表达，不写进名字。
6. 全局安装后统一以 `xc:` 前缀调用，避免与其他技能组重名。

## 状态

结构已建立，各 `SKILL.md` 内容待填写。

## License

MIT
