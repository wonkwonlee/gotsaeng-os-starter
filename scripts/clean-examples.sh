#!/usr/bin/env bash
# 스타터 킷의 예시 노트를 전부 지운다. vault 폴더 안에서 실행할 것.
set -euo pipefail
cd "$(dirname "$0")/../vault"
echo "지울 파일:"
find . -name 'example-*.md' -print
read -rp "정말 지울까요? [y/N] " a
[[ "$a" == "y" || "$a" == "Y" ]] && find . -name 'example-*.md' -delete && echo "완료." || echo "취소."
