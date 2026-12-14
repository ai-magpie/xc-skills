/**
 * 提交信息校验：与 skills/committing-changes 的 type 表和 72 字符上限保持一致。
 * 项目配置优先于技能里的兜底规则，改这里请同步改技能文档。
 */
export default {
  extends: ['@commitlint/config-conventional'],
  rules: {
    // 与技能文档同一张表，不要随手加类型
    'type-enum': [
      2,
      'always',
      ['feat', 'fix', 'docs', 'style', 'refactor', 'perf', 'test', 'build', 'ci', 'chore', 'revert'],
    ],
    'type-case': [2, 'always', 'lower-case'],
    'type-empty': [2, 'never'],
    'scope-empty': [0],
    'subject-empty': [2, 'never'],
    'subject-max-length': [2, 'always', 72],
    'subject-full-stop': [2, 'never', '.'],
    'header-max-length': [2, 'always', 100],
    'body-leading-blank': [2, 'always'],
    'footer-leading-blank': [2, 'always'],
    // 中文没有大小写，这两条只会误伤
    'subject-case': [0],
    'scope-case': [0],
  },
};
