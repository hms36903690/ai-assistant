#!/bin/bash
cd "$(dirname "$0")"

if ! command -v claude >/dev/null 2>&1; then
  echo "[1/3] Claude Code 설치 중..."
  curl -fsSL https://claude.ai/install.sh | bash
  export PATH="$HOME/.local/bin:$PATH"
fi

if ! command -v ffmpeg >/dev/null 2>&1; then
  echo "[2/3] ffmpeg 설치 중..."
  if ! command -v brew >/dev/null 2>&1; then
    /bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"
    eval "$(/opt/homebrew/bin/brew shellenv 2>/dev/null || /usr/local/bin/brew shellenv)"
  fi
  brew install ffmpeg
fi

if [ -z "$TYPECAST_API_KEY" ]; then
  echo "[3/3] Typecast API 키가 없습니다. 이 Mac에만 저장됩니다."
  read -rsp "Typecast API 키를 붙여넣고 Enter: " TKEY; echo
  echo "export TYPECAST_API_KEY=\"$TKEY\"" >> "$HOME/.zshrc"
  export TYPECAST_API_KEY="$TKEY"; unset TKEY
fi

echo
echo "준비 완료! 아래에 쿠팡 제품 링크를 붙여넣으면 제작을 시작합니다."
echo
claude
