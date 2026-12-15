# MONEYMORE AI 쇼핑쇼츠 (Higgsfield Edition)

이 폴더는 **영업비서 앱과 완전히 분리된 독립 작업 공간**입니다.
앱 파일(index.html, sw.js 등)과 기존 `prompts/` 폴더는 건드리지 않고, 쇼핑쇼츠 관련 파일은 모두 여기에만 저장합니다.

## 구성

| 경로 | 내용 |
|---|---|
| `MASTER_PROMPT.md` | 제작 에이전트 마스터 프롬프트 (원문 그대로) |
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
