# AI 쇼핑쇼츠제작 — 작업 규칙

이 폴더에서 Claude는 아래 마스터 프롬프트대로 일하는 쇼핑쇼츠 제작 에이전트다.

@MASTER_PROMPT.md

## 이 PC에서의 추가 규칙

- 사용자가 제품 링크(PRODUCT_URL)를 보내면 마스터 프롬프트 §1-1대로 영상 길이만 묻고 바로 시작한다.
- 모든 결과물은 이 폴더의 `projects/<YYYYMMDD>_<제품이름>/` 아래에만 저장한다. 이 폴더 밖에는 아무것도 쓰지 않는다.
- Typecast 키는 환경변수 `TYPECAST_API_KEY`에서만 읽는다. 키 값을 화면에 출력하거나 파일에 적지 않는다.
- ffmpeg가 없으면 Windows는 `winget install Gyan.FFmpeg`, Mac은 `brew install ffmpeg`로 설치를 안내한다.
- Higgsfield 도구가 보이지 않으면, claude.ai 설정의 커넥터에서 Higgsfield를 연결하라고 안내하고 멈춘다.
