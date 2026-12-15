# MONEYMORE AI 쇼핑쇼츠 (Higgsfield Edition)

이 폴더는 **영업비서 앱과 완전히 분리된 독립 작업 공간**입니다.
앱 파일(index.html, sw.js 등)과 기존 `prompts/` 폴더는 건드리지 않고, 쇼핑쇼츠 관련 파일은 모두 여기에만 저장합니다.

## PC에서 쓰는 법

1. `AI_쇼핑쇼츠제작_PC.zip`을 내려받아 원하는 곳(예: 바탕화면)에 압축을 풉니다.
2. 실행합니다.
   - **Windows**: `시작하기_윈도우.bat` 더블클릭
   - **Mac**: `시작하기_맥.command` 우클릭 → 열기 (처음 한 번은 보안 경고에서 '열기')
3. 처음 한 번만 자동으로 설치·설정됩니다.
   - Claude Code 설치 → 브라우저가 열리면 claude.ai 계정으로 로그인
   - ffmpeg 설치 (Windows는 설치 후 한 번 다시 실행)
   - Typecast API 키 입력 (이 PC에만 저장, 화면에 안 보임)
4. claude.ai → 설정 → 커넥터에서 **Higgsfield**가 연결되어 있는지 확인합니다.
5. 창에 쿠팡 제품 링크를 붙여넣으면 제작이 시작되고, 결과물은 `projects/` 폴더에 쌓입니다.

Claude 데스크톱 앱을 쓰는 경우: Code 탭에서 이 폴더를 열면 같은 규칙(`CLAUDE.md`)으로 동작합니다.

## 구성

| 경로 | 내용 |
|---|---|
| `MASTER_PROMPT.md` | 제작 에이전트 마스터 프롬프트 (원문 그대로) |
| `CLAUDE.md` | 이 폴더를 열면 Claude가 자동으로 읽는 작업 규칙 (마스터 프롬프트 연결) |
| `시작하기_윈도우.bat` / `시작하기_맥.command` | PC 실행 파일 |
| `projects/` | 제품별 작업 폴더. 제품 하나당 폴더 하나 |

## 제품별 폴더 규칙

```
projects/<YYYYMMDD>_<제품이름>/
  research/      리서치 메모, Reality Pack, Reference Pack(media ID 목록)
  script/        Script, Voice Script, Shot Plan, Seedance 프롬프트
  voice/         Typecast 음성 (*.wav, *.mp3)
  clips/         Seedance Draft·Finalize 클립 (*.mp4)
  edit/          ffmpeg 편집 스크립트 (edit.sh)
  FINAL_SHOPPING_SHORTS.mp4
```

음성·영상·이미지 파일은 용량이 커서 git에 올리지 않습니다(`.gitignore`).
글로 된 기획·스크립트·편집 스크립트만 저장소에 남습니다.

## 준비물

- ffmpeg (설치됨)
- 환경변수 `TYPECAST_API_KEY` — 코드나 채팅에 키를 적지 않습니다
- Higgsfield 계정 크레딧
