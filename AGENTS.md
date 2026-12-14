# AGENTS.md

## 프로젝트

- 앱: 마음틈 v2
- 목적: 바쁜 대학생이 감정 하나로 10초 안에 기록을 시작하고 최근 흐름을 돌아보게 한다.
- 기술: Flutter, Provider, http, json-server

## 작업 전

1. `docs/goal.md`와 `docs/menu.md`의 범위를 확인한다.
2. 새 기능은 화면, ViewModel, Repository 중 어느 경계에 속하는지 먼저 적는다.
3. 로그인, 결제, Firebase, 실시간 AI API, 여러 개의 다크패턴은 추가하지 않는다.

## 작업 후

```bash
flutter analyze
flutter test
flutter build web
```

세 명령이 모두 통과한 뒤에만 커밋한다. UI가 바뀌면 golden 이미지도 같은 변경에서 갱신한다.

## 커밋

- 커밋은 기능 단위로 작게 나눈다.
- 모든 커밋 마지막 줄에 다음 형식을 남긴다.

```text
AI: Codex / 받아들임: 구현 초안 / 고침: 상태 초기화 / 버림: 범위 밖 기능
```

- `push --force`, `rebase`, `reset --hard`, `commit --amend`를 사용하지 않는다.
- API 키, 비밀번호, 실명, 학번, 연락처를 코드·문서·스크린샷에 넣지 않는다.

## 코드 규칙

- 앱 전체가 공유하는 기록 상태는 `MoodAppViewModel`이 소유한다.
- HTTP 호출은 `MoodRepository` 밖으로 내보내지 않는다.
- 화면은 Repository를 직접 호출하지 않는다.
- 로딩·오류·빈·데이터 상태를 숨기지 않는다.
- 애니메이션은 1개를 유지하고 `MediaQuery.disableAnimationsOf`를 존중한다.

