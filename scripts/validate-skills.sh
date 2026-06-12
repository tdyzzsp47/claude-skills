#!/usr/bin/env bash
# スキルの整合性検査: frontmatter / 必須セクション / [[参照]] / 禁止表記
set -u
cd "$(dirname "$0")/.."
fail=0
err() { echo "NG: $1"; fail=1; }

for dir in skills/*/; do
  name=$(basename "$dir")
  f="${dir}SKILL.md"
  if [ ! -f "$f" ]; then
    err "$name: SKILL.md が存在しない"
    continue
  fi
  head -1 "$f" | grep -q '^---$' || err "$name: frontmatter がない"
  grep -q "^name: ${name}$" "$f" || err "$name: frontmatter の name がディレクトリ名と不一致"
  grep -q '^description:' "$f" || err "$name: description がない"
  for sec in '## 目的' '## モデル委譲ガイド' '## 関連スキル'; do
    # orchestration はモデル委譲プロトコルそのものなので委譲ガイド節を免除
    if [ "$name" = "orchestration" ] && [ "$sec" = '## モデル委譲ガイド' ]; then
      continue
    fi
    grep -q "^${sec}" "$f" || err "$name: 必須セクション「${sec}」がない"
  done
  grep -q 'Fable' "$f" && err "$name: 固有モデル名(Fable)が焼き込まれている"
  for ref in $(grep -o '\[\[[a-z0-9-]*\]\]' "$f" | sort -u | tr -d '[]'); do
    [ -d "skills/${ref}" ] || err "$name: 参照先 [[${ref}]] が存在しない"
  done
done

# README に全スキルが載っているか
for dir in skills/*/; do
  name=$(basename "$dir")
  grep -q "skills/${name}/SKILL.md" README.md || err "README.md: ${name} が一覧にない"
done

if [ "$fail" -eq 0 ]; then
  echo "OK: 全スキル検証通過 ($(ls -d skills/*/ | wc -l | tr -d ' ') skills)"
fi
exit "$fail"
