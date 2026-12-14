# 项目画像

每个技能开工前的公共第一步。先有画像，技能才知道用什么命令、按什么分层、守什么约定。

**位置**：目标仓库的 `docs/xc/project-profile.md`（本文件是模板与填写说明）

## 为什么要它

15 个技能如果各自探测一遍项目，会得到 15 份互相矛盾的结论。探测一次、写下来、后续所有技能读它。

## 探测清单

按顺序执行，能用命令得到的不要问人。

### 1. 语言与运行时

| 看哪 | 得到什么 |
| --- | --- |
| `.nvmrc`、`.tool-versions`、`.sdkmanrc` | 运行时版本 |
| `go.mod`、`Cargo.toml`、`pyproject.toml`、`pom.xml`、`build.gradle` | 语言版本、依赖体系 |
| `Dockerfile` / `docker-compose.yml` | 构建与运行环境 |

### 2. 命令入口

```bash
# Node
cat package.json | grep -A 15 '"scripts"'
# Java
ls mvnw gradlew 2>/dev/null
# Python
ls Makefile tox.ini pyproject.toml 2>/dev/null
```

要拿到四个命令：**build / test / lint / run**。拿不到就在画像里写「未找到，需人工确认」，不要编。

### 3. 目录分层

```
src/ 下第一层目录 → 每个目录的职责
```

判断依据：命名惯例、依赖方向（谁 import 谁）、测试目录的镜像结构。

### 4. 外部依赖

- 数据存储：类型、地址来源（配置类 / 环境变量）
- 缓存、消息队列
- 第三方 API、内部服务
- 本地能否容器化

### 5. 工程约定

| 项 | 从哪看 |
| --- | --- |
| 提交规范 | `.commitlintrc`、`CONTRIBUTING.md` |
| 分支策略 | CI 配置、`git branch -r` |
| 代码检查 | `.eslintrc`、`checkstyle.xml`、`.golangci.yml` |
| 格式化 | `.prettierrc`、`.editorconfig` |
| CI 入口 | `.github/workflows/`、`.gitlab-ci.yml`、`Jenkinsfile` |

### 6. 版本与发布

- 版本号在哪（`package.json` / `pom.xml` / tag）
- 发布方式（镜像、jar、静态包）
- 环境划分（dev / test / prod）

## 画像结构

```markdown
<!-- xc:meta
skill: project-profile
date: 2026-12-14
-->

# 项目画像：<仓库名>

## 技术栈
- 语言 / 版本：
- 框架：
- 包管理器：

## 命令
| 用途 | 命令 | 备注 |
| --- | --- | --- |
| 构建 | `npm run build` | |
| 测试 | `npm test` | 全量约 3 分钟 |
| 单测子集 | `npm test -- <path>` | |
| 静态检查 | `npm run lint` | |
| 本地运行 | `npm run dev` | 需要先起 docker-compose |

## 目录分层
| 目录 | 职责 | 备注 |
| --- | --- | --- |

## 外部依赖
| 依赖 | 类型 | 本地如何提供 |
| --- | --- | --- |

## 工程约定
- 提交规范：
- 分支策略：
- 格式化 / 检查：

## 版本与发布
- 版本来源：
- 发布方式：
- 环境：

## 已知坑
-
```

## 使用规则

1. **先读后用**：技能开工第一件事是读 `docs/xc/project-profile.md`；不存在才探测并生成。
2. **命令以画像为准**：画像里的测试命令是唯一正确的，不要临场猜。
3. **失效即更新**：命令跑不通、目录结构变了，就地更新画像，而不是绕过去。
4. **不写猜测**：拿不到的信息标「未确认」，留给人补，不要用默认值填满。

## 更新时机

- 依赖大版本升级
- 构建工具替换
- 目录结构调整
- CI 流程变更
- 新增外部依赖

更新后不需要通知谁——下一个读它的技能自然拿到新版本。
