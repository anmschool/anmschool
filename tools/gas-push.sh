#!/usr/bin/env bash
# 앱스크립트(anmschool 계정)와 apps-script/ 폴더를 맞춘다.
#   tools/gas-push.sh           → 구글에 있는 코드와 이 저장소의 차이만 보여줌 (안전, 아무것도 안 바꿈)
#   tools/gas-push.sh --push    → 차이를 보여준 뒤 저장소 내용을 구글에 올림 (clasp push)
# 준비(한 번): apps-script/.clasp.json 에 {"scriptId":"<스크립트 ID>","rootDir":"."} 를 만들고,
#              clasp login --user anmschool 로 anmschool 계정에 로그인
set -euo pipefail
cd "$(dirname "$0")/../apps-script"
[ -f .clasp.json ] || { echo "apps-script/.clasp.json 이 없습니다 (스크립트 ID 필요)"; exit 1; }
TMP="$(mktemp -d)"; trap 'rm -rf "$TMP"' EXIT
cp .clasp.json "$TMP/"; cp .claspignore "$TMP/" 2>/dev/null || true
( cd "$TMP" && clasp pull --user anmschool >/dev/null )
echo "── 구글에 있는 코드 ↔ 저장소 차이 (왼쪽=구글, 오른쪽=저장소) ──"
if diff -rq -x .clasp.json -x .claspignore -x .DS_Store "$TMP" . ; then echo "차이 없음"; fi
if [ "${1:-}" = "--push" ]; then
  echo "── 저장소 → 구글 올리기 ──"
  clasp push --force --user anmschool
fi
