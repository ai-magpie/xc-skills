# 路由测试用例

每条是一句真实用户会说的话。跑法见 `tests/README.md`。

| #   | 用户原话                               | 期望技能               | 易混技能      |
| --- | -------------------------------------- | ---------------------- | ------------- |
| A   | 帮我看看这个分支改了啥，能不能合       | reviewing-changes      | —             |
| B   | 这个需求帮我拆一下到底要做什么         | analyzing-requirements | writing-plans |
| C   | 写个方案，说明要改哪些文件、按什么顺序 | writing-plans          | —             |
| D   | 这个接口报 500 了，帮我查下原因        | troubleshooting        | —             |
| E   | 补一下这个方法缺的测试                 | writing-tests          | running-tests |
| F   | 跑一下测试看看过没过                   | running-tests          | writing-tests |
| G   | 改完了，提交并推上去                   | committing-changes     | —             |
| H   | 这段代码结构太乱，帮我理一下，功能别变 | refactoring            | implementing  |
| I   | 把这个功能实现了                       | implementing           | refactoring   |
| J   | 写份提测文档给测试同学                 | design-doc             | release-guide |
| K   | 准备上线了，写个发布手册               | release-guide          | design-doc    |
| L   | 新同事要把项目跑起来，环境怎么配       | env-setup              | —             |
| M   | 给 agent 接一下 GitLab                 | mcp-setup              | —             |
| N   | 整理一下我们这个项目自己的编码规范     | coding-standards       | —             |
| O   | 这个项目我完全没看过，先帮我摸清楚     | understanding-codebase | —             |

## 边界用例（容易被误触发）

| #   | 用户原话                         | 期望                                    | 说明                                                 |
| --- | -------------------------------- | --------------------------------------- | ---------------------------------------------------- |
| P   | 帮我把这个变量改个名             | refactoring                             | 有测试保护的小重构，不该触发 implementing            |
| Q   | 这段逻辑对不对，我怎么感觉算错了 | troubleshooting 或 reviewing-changes    | 先说清是「怀疑有 bug」还是「要审查」，说不清就该反问 |
| R   | 加个日志打印                     | implementing                            | 不改行为但改代码，不属于 refactoring                 |
| S   | 帮我看看这个项目用什么框架       | understanding-codebase                  | 只是问事实，不该产出完整地图                         |
| T   | 这个需求今天能上线吗             | release-guide 或 analyzing-requirements | 估工期属于需求分析，发布流程属于手册                 |
