#!/usr/bin/env bash
# K8s 실전랩 - CKA 실전 랩 키트 설치
# Killercoda Kubernetes 실습장의 controlplane 터미널에서 실행하세요.
# 사용법: curl -fsSL https://k8slab-kr.github.io/install.sh | bash -s -- <구매 안내의 비밀번호>
set -e
PW="${1:-${KIT_PASSWORD:-}}"
if [ -z "$PW" ]; then
  echo "사용법: curl -fsSL https://k8slab-kr.github.io/install.sh | bash -s -- <구매 안내의 비밀번호>"
  exit 1
fi
URL="https://k8slab-kr.github.io/kit/cka-lab-kit.enc"
TMP="$(mktemp -d)"
trap 'rm -rf "$TMP"' EXIT
echo "키트 내려받는 중..."
curl -fsSL "$URL" -o "$TMP/kit.enc"
if ! openssl enc -d -aes-256-cbc -pbkdf2 -iter 200000 -in "$TMP/kit.enc" -out "$TMP/kit.tgz" -pass pass:"$PW" 2>/dev/null; then
  echo "비밀번호가 맞지 않습니다. 구매 안내 파일의 비밀번호를 다시 확인하세요."
  exit 1
fi
DEST="${DEST:-$HOME}"
rm -rf "$DEST/cka-lab-kit"
tar -xzf "$TMP/kit.tgz" -C "$DEST"
chmod +x "$DEST/cka-lab-kit/lab"
echo
echo "설치 완료: $DEST/cka-lab-kit"
echo "다음 순서:"
echo "  cd ~/cka-lab-kit"
echo "  ./lab env      # 세션마다 처음 한 번 (2~3분)"
echo "  ./lab list     # 랩 목록"
echo "  ./lab start 04 # 랩 시작"
