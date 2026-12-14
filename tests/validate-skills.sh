#!/usr/bin/env bash
# 校验 skills/ 与 references/ 的结构、命名与交叉引用
#
# 用法：tests/validate-skills.sh
# 退出码：0 全部通过 / 1 有不合规项

set -uo pipefail

ROOT="$(cd "$(dirname "$0")/.." && pwd)"
CONV="$ROOT/references/artifact-conventions.md"
FAILURES=0

fail() {
  echo "FAIL: $*" >&2
  FAILURES=$((FAILURES + 1))
}

pass() {
  echo "PASS: $*"
}

# ---- 1. references 不能是空文件 ----
for f in "$ROOT"/references/*.md; do
  [ -s "$f" ] || fail "references/$(basename "$f") 是空文件"
done

# ---- 2. 逐个技能检查 ----
SKILL_NAMES=()
for d in "$ROOT"/skills/*/; do
  [ -d "$d" ] || continue
  name="$(basename "$d")"
  SKILL_NAMES+=("$name")
  file="$d/SKILL.md"

  # 2.1 必须有 SKILL.md
  if [ ! -f "$file" ]; then
    fail "$name: 缺少 SKILL.md"
    continue
  fi

  # 2.2 frontmatter 结构
  head -n 1 "$file" | grep -qx -- '---' || fail "$name: 首行不是 ---"
  fm="$(awk '/^---$/{c++; next} c==1' "$file")"

  fm_name="$(printf '%s\n' "$fm" | sed -n 's/^name: //p')"
  desc="$(printf '%s\n' "$fm" | sed -n 's/^description: //p')"

  [ -n "$fm_name" ] || fail "$name: 缺少 name"
  [ -n "$desc" ] || fail "$name: 缺少 description"
  [ "$fm_name" = "$name" ] || fail "$name: name 与目录名不一致（$fm_name）"

  # 2.3 命名规范：小写 kebab-case，不超过 3 个词
  if ! printf '%s' "$name" | grep -Eq '^[a-z][a-z0-9]*(-[a-z0-9]+)*$'; then
    fail "$name: 不是 kebab-case 小写命名"
  fi
  words="$(printf '%s' "$name" | tr '-' '\n' | wc -l | tr -d ' ')"
  [ "$words" -le 3 ] || fail "$name: 超过 3 个词（$words）"

  # 2.4 description 长度与句式
  dlen="$(printf '%s' "$desc" | wc -m | tr -d ' ')"
  [ "$dlen" -ge 20 ] || fail "$name: description 过短（$dlen 字符）"
  [ "$dlen" -le 250 ] || fail "$name: description 过长（$dlen 字符）"
  printf '%s' "$desc" | grep -q '使用' || fail "$name: description 未说明使用时机"

  # 2.5 体积上限（与 superpowers 一致：20000 字节）
  size="$(wc -c <"$file" | tr -d ' ')"
  [ "$size" -lt 20000 ] || fail "$name: SKILL.md 超过 20000 字节（$size）"

  # 2.6 必备章节
  grep -q '^# ' "$file" || fail "$name: 缺少一级标题"
  if grep -qE '待填写|待补充|TBD' "$file"; then
    fail "$name: 含未完成标记（待填写/待补充/TBD）"
  fi
  grep -Eq '^## 铁律|^\*\*铁律\*\*' "$file" || fail "$name: 缺少铁律段"
  for section in 完成判据 红旗 边界; do
    grep -q "^## $section" "$file" || fail "$name: 缺少章节 ## $section"
  done

  # 2.7 技能目录里不放开发文件
  stray="$(find "$d" -type f ! -name 'SKILL.md' ! -path '*/scripts/*' | sed "s|^$ROOT/||")"
  if [ -n "$stray" ]; then
    while IFS= read -r s; do fail "技能目录混入非技能文件：$s"; done <<<"$stray"
  fi
done

# ---- 3. 交叉引用必须指向存在的技能 ----
for d in "$ROOT"/skills/*/; do
  name="$(basename "$d")"
  refs="$(grep -o 'xc:[a-z][a-z0-9-]*' "$d/SKILL.md" 2>/dev/null | sed 's/^xc://' | sort -u)"
  for r in $refs; do
    [ -d "$ROOT/skills/$r" ] || fail "$name: 引用了不存在的技能 xc:$r"
  done
done

# ---- 4. 产物路径必须在 artifact-conventions 中定义 ----
if [ -f "$CONV" ]; then
  for d in "$ROOT"/skills/*/; do
    name="$(basename "$d")"
    paths="$(grep -o 'docs/xc/[A-Za-z0-9._/-]*' "$d/SKILL.md" 2>/dev/null | sed 's/[.,)]$//' | sort -u)"
    for p in $paths; do
      seg="${p#docs/xc/}"
      seg="${seg%%/*}"
      [ -n "$seg" ] || continue
      grep -qF "$seg" "$CONV" || fail "$name: 产物路径 $p 未在 artifact-conventions 中定义"
    done
  done
else
  fail "references/artifact-conventions.md 不存在"
fi

# ---- 5. README 中的技能清单与实际目录一致 ----
README="$ROOT/README.md"
if [ -f "$README" ]; then
  for name in "${SKILL_NAMES[@]}"; do
    grep -q "xc:$name" "$README" || fail "README 未列出 xc:$name"
  done
  listed="$(grep -o 'xc:[a-z][a-z0-9-]*' "$README" | sed 's/^xc://' | sort -u)"
  for l in $listed; do
    [ -d "$ROOT/skills/$l" ] || fail "README 列出了不存在的技能 xc:$l"
  done
fi

echo
if [ "$FAILURES" -eq 0 ]; then
  pass "全部检查通过（${#SKILL_NAMES[@]} 个技能）"
  exit 0
fi
echo "共 $FAILURES 项不合规" >&2
exit 1
