# 시스템 아키텍처와 데이터 흐름

## 3층 구조

```mermaid
flowchart LR
    UI["화면\n오늘 · 작성 · 기록 · 상세 · 리포트"] --> VM["MoodAppViewModel\nChangeNotifier"]
    VM --> REPO["MoodRepository"]
    REPO --> BOOT["GET /bootstrap"]
    REPO --> RECORDS["GET /records"]
    REPO --> POST["POST /records"]
    REPO --> PATCH["PATCH /records/:id"]
    BOOT --> JSON[("json-server\ndb.json")]
    RECORDS --> JSON
    POST --> JSON
    PATCH --> JSON
```

## 클래스 경계

- `HttpMoodRepository`: HTTP 요청과 JSON 변환만 담당한다.
- `MoodAppViewModel`: 로딩·오류·빈·데이터 상태와 기록 목록을 소유한다.
- `ChangeNotifierProvider`: ViewModel 하나를 앱 전체에 제공한다.
- 화면: `context.watch`로 같은 기록 상태를 읽고, 저장은 ViewModel 메서드에 요청한다.
- `WeeklyReport.fromRecords`: 최근 7일 기록을 단순 집계한다.

## 기록 생성 흐름

```mermaid
sequenceDiagram
    actor U as 사용자
    participant F as 기록 작성 화면
    participant V as MoodAppViewModel
    participant R as MoodRepository
    participant S as json-server
    U->>F: 감정 선택 후 저장
    F->>F: Form 검증
    F->>V: saveRecord(entry)
    V->>R: createRecord(entry)
    R->>S: POST /records
    S-->>R: id가 포함된 기록
    R-->>V: 저장된 MoodEntry
    V-->>F: notifyListeners
    F-->>U: 오늘·기록·리포트 동시 갱신
```

## 기록 수정 흐름

```text
월간 기록 → 기록 상세 → 수정 → Form 검증
→ PATCH /records/:id → ViewModel 갱신
→ 상세·오늘·월간·리포트 재렌더링
```

## 화면 흐름

| # | 화면 | 입력 | 출력 |
|---|---|---|---|
| 1 | 오늘 | 감정, 생활 태그, 기록 시작 | 오늘의 기록 요약 |
| 2 | 기록 작성·수정 | 감정(필수), 태그·메모(선택) | POST 또는 PATCH |
| 3 | 월간 기록 | 월 이동, 날짜 선택 | 날짜별 감정과 최근 기록 |
| 4 | 기록 상세 | 기록 ID | 감정·태그·메모·수정 버튼 |
| 5 | 주간 리포트 | 최근 7일 기록 | 기록 일수, 최다 감정, 태그 |

## 상태 소유권

- 앱 전체 공유 상태: 서버 데이터, 기록 목록, 로딩 상태
- 한 화면 안의 임시 상태: 선택 중인 감정, 메모 입력, 월 이동, 체크박스

