# MONEYMORE AI 쇼핑쇼츠 (Higgsfield Edition)

이 폴더는 **영업비서 앱과 완전히 분리된 독립 작업 공간**입니다.
앱 파일(index.html, sw.js 등)과 기존 `prompts/` 폴더는 건드리지 않고, 쇼핑쇼츠 관련 파일은 모두 여기에만 저장합니다.

## PC에서 쓰는 법

1. `AI_쇼핑쇼츠제작.zip`을 내려받아 원하는 곳(예: 바탕화면)에 압축을 풉니다.
2. `시작.bat`을 더블클릭합니다.
   - 처음 한 번은 Claude Code와 ffmpeg가 자동으로 설치됩니다. (ffmpeg 설치 후에는 `시작.bat`을 한 번 더 실행)
3. **AI 쇼핑쇼츠제작** 창이 열립니다.
   - **쿠팡 제품 링크** 칸에 링크를 붙여넣습니다.
   - **영상 길이**를 고릅니다 (기본 20초).
   - **Typecast 키** 칸은 처음 한 번만 나옵니다. 키를 붙여넣으면 ●로 가려지고, 이 PC에만 저장됩니다.
4. **시작**을 누르면 검은 창이 새로 열리며 제작이 진행됩니다.
   - 처음 한 번은 브라우저에서 claude.ai 로그인이 필요합니다.
   - 진행 중 확인이 필요하면 검은 창에서 물어봅니다.
5. 창 아래 **만드는 과정**에 지금 단계가 표시됩니다 (✓ 끝남 / ▶ 진행 중 / ○ 대기). [작업 폴더 열기]로 만들어지는 음성·장면 파일을 바로 볼 수 있습니다.
6. 완성되면 **[▶ 완성 영상 보기]**가 켜집니다. 완성 영상은 `projects/` 폴더에 저장됩니다.
7. claude.ai → 설정 → 커넥터에서 **Higgsfield**가 연결되어 있어야 합니다.

### 핸드폰으로 쓰기

`핸드폰연동.bat`을 실행해 두면, 핸드폰 Claude 앱 → Code 에서 이 PC를 골라 제품 링크를 보낼 수 있습니다. 작업하는 동안 창을 닫지 말고 PC를 켜 두세요.

## 구성

| 경로 | 내용 |
|---|---|
| `MASTER_PROMPT.md` | 제작 에이전트 마스터 프롬프트 (원문 그대로) |
| `CLAUDE.md` | 이 폴더를 열면 Claude가 자동으로 읽는 작업 규칙 (마스터 프롬프트 연결) |
| `시작.bat` | 실행 파일 (더블클릭 → 링크 넣는 창이 열림) |
| `쇼츠만들기.ps1` | 링크 넣는 창 (시작.bat이 엽니다) |
| `핸드폰연동.bat` | 핸드폰에서 조종할 때 실행 |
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
