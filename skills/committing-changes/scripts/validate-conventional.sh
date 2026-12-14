#!/usr/bin/env bash
# 校验提交信息是否符合约定式提交（Conventional Commits 1.0.0）
#
# 用法：
#   echo "feat(api): 支持批量查询" | ./validate-conventional.sh
#   ./validate-conventional.sh --message "feat: 新增导出"
#   ./validate-conventional.sh --file .git/COMMIT_EDITMSG
#
# 退出码：0 合规 / 1 不合规 / 2 用法错误

set -uo pipefail

MAX_SUBJECT=72
TYPES='feat|fix|docs|style|refactor|perf|test|build|ci|chore|revert'
REGEX="^($TYPES)(\([A-Za-z0-9._/-]+\))?(!)?: .+\$"

usage() {
  sed -n '2,12p' "$0" | sed 's/^# \{0,1\}//'
}

fail() {
  echo "✗ $*" >&2
  exit 1
}

MSG=""
FILE=""

while [ $# -gt 0 ]; do
  case "$1" in
    --message | -m)
      [ $# -ge 2 ] || { usage >&2; exit 2; }
      MSG="$2"
      shift 2
      ;;
    --file | -f)
      [ $# -ge 2 ] || { usage >&2; exit 2; }
      FILE="$2"
      shift 2
      ;;
    --help | -h)
      usage
      exit 0
      ;;
    *)
      echo "未知参数：$1" >&2
      usage >&2
      exit 2
      ;;
  esac
done

if [ -n "$FILE" ]; then
  [ -r "$FILE" ] || { echo "无法读取文件：$FILE" >&2; exit 2; }
  MSG="$(cat "$FILE")"
elif [ -z "$MSG" ]; then
  if [ -t 0 ]; then
    usage >&2
    exit 2
  fi
  MSG="$(cat)"
fi

# 去掉 CRLF 与行尾空白
MSG="$(printf '%s' "$MSG" | tr -d '\r' | sed 's/[[:space:]]*$//')"

[ -n "$MSG" ] || { echo "提交信息为空" >&2; exit 2; }

HEADER="$(printf '%s\n' "$MSG" | head -n 1)"

# 1. 头部格式：type(scope)!: 描述
if ! [[ "$HEADER" =~ $REGEX ]]; then
  fail "头部不符合 <type>(<scope>): <描述> —— $HEADER"
fi

SUBJ="${HEADER#*: }"

# 2. 描述不以句号结尾
case "$SUBJ" in
  *.) fail "描述不要以句号结尾" ;;
esac

# 3. 描述长度
LEN="$(printf '%s' "$SUBJ" | wc -m | tr -d ' ')"
if [ "$LEN" -gt "$MAX_SUBJECT" ]; then
  fail "描述 $LEN 字符，超过上限 $MAX_SUBJECT"
fi

# 4. 标题与正文之间空一行
LINE_COUNT="$(printf '%s\n' "$MSG" | wc -l | tr -d ' ')"
if [ "$LINE_COUNT" -gt 1 ]; then
  SECOND="$(printf '%s\n' "$MSG" | sed -n '2p')"
  if [ -n "$SECOND" ]; then
    fail "标题与正文之间必须空一行"
  fi
fi

# 5. BREAKING CHANGE 必须大写
if printf '%s' "$MSG" | grep -qi 'breaking change:' &&
  ! printf '%s' "$MSG" | grep -q 'BREAKING CHANGE:'; then
  fail "破坏性变更脚注必须写成大写的 BREAKING CHANGE:"
fi

echo "✓ 合规：$HEADER"
exit 0
