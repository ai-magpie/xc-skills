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
    ├── std/SKILL.md             # 11 编程规范生成（从项目检查得出）
    ├── env/SKILL.md             # 9  项目环境配置
    ├── mcp/SKILL.md             # 10 MCP 配置管理
    ├── req/SKILL.md             # 1  需求分析
    ├── code/SKILL.md            # 2  编码
    ├── commit/SKILL.md          # 3  提交与推送（规范）
    ├── review/SKILL.md          # 4  逐文件审查（对 baseline）
    ├── verify/SKILL.md          # 5  测试验证
    ├── design/SKILL.md          # 6  需求设计文档
    ├── release/SKILL.md         # 7  上线手册与注意事项
    └── triage/SKILL.md          # 8  问题排查
```

## 技能一览

| 技能 | 职责 |
| --- | --- |
| `xc:std` | 检查项目实际代码与既有规则，生成该项目专属的编程规范 |
| `xc:env` | 探测项目并生成可复现的环境配置 |
| `xc:mcp` | 管理 MCP server 清单、权限边界与凭证方式 |
| `xc:req` | 需求拆解、验收标准、影响面分析 |
| `xc:code` | 依据需求与规范编码 |
| `xc:commit` | 原子化提交、规范 commit message、推送 |
| `xc:review` | 与 baseline 逐文件比对审查 |
| `xc:verify` | 运行测试并解释结果 |
| `xc:design` | 生成需求设计文档 |
| `xc:release` | 生成上线手册及注意事项 |
| `xc:triage` | 问题定位与排查 |

## 状态

结构已建立，各 `SKILL.md` 内容待填写。

## License

MIT
