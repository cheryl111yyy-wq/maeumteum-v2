# 마음틈 MoodPause v2

대학생이 감정 하나로 10초 안에 기록을 시작하고, 생활 태그와 메모는 필요할 때만 더한 뒤 최근 7일을 중립적으로 돌아보는 Flutter 앱입니다.

## 1. 앱 소개

마음틈은 시험이나 과제 직후 “기록하고 싶지만 긴 글을 쓸 에너지는 없는 순간”을 줄이기 위해 만들었습니다. 필수 입력은 감정 하나이고, 저장한 기록은 다시 열어 수정할 수 있습니다. 주간 리포트는 최근 7일의 실제 기록을 집계합니다.

## 2. 문제와 목적

- 사용자: 바쁜 대학생
- 순간: 과제 제출이나 시험 직후, 감정은 남아 있지만 설명을 작성할 힘은 없을 때
- 근거: 기록을 시작하려 해도 선택할 정보가 많다는 사용자 제공 리뷰와 고객 여정 최저점
- 성공 기준: 감정 하나로 저장 완료, 새로고침 후 유지, 수정 결과가 모든 화면에 반영

자세한 내용은 `docs/goal.md`에 있습니다.

## 3. 사용 기술

| 기술 | 구현 위치 | 확인 방법 |
|---|---|---|
| Future·async/await | `MoodRepository`, `MoodAppViewModel` | 저장 중 버튼과 서버 응답 |
| Stateless·Stateful | `ReportScreen`, `RecordScreen` 등 | 상태 소유 위치 |
| Form·입력 검증 | `RecordScreen` | 감정 미선택 저장 차단 |
| FutureBuilder | `main.dart` | 로딩·오류·빈·데이터 |
| Provider | `MoodAppViewModel` | 네 화면이 같은 기록 공유 |
| json-server GET·POST·PATCH | `HttpMoodRepository` | `db.json` 변경 |
| 애니메이션 | `MoodSelector` | 감정 선택 200ms |
| Reduce Motion | `MediaQuery.disableAnimationsOf` | 애니메이션 0ms |
| 다크패턴 비교 | `DesignLabScreen` | 미리 체크 vs 정직한 opt-in |

## 4. 설계와 구현

```text
화면 → MoodAppViewModel(ChangeNotifier) → MoodRepository → json-server
```

화면은 HTTP를 직접 호출하지 않습니다. Repository만 서버와 통신하고, ViewModel이 기록 목록과 네 가지 로딩 상태를 소유합니다. Provider로 오늘·월간·상세·리포트가 같은 상태를 읽습니다.

화면 흐름:

1. 오늘: 감정 선택과 기록 시작
2. 기록 작성·수정: Form 검증, POST/PATCH
3. 월간 기록: 날짜별 기록 확인
4. 기록 상세: 저장 내용 확인과 수정
5. 주간 리포트: 최근 7일 기록 계산

전체 그림은 `docs/architecture.md`에 있습니다.

## 5. 검증과 고찰

```bash
flutter analyze
flutter test
flutter build web
```

- 자동 테스트: Form 검증, POST 저장, Provider 공유, 상세 이동, 주간 리포트 계산, Golden 화면
- 실기기: release 설치, 동작 줄이기 ON/OFF, 네트워크 연결 확인
- 사용자 리뷰: `docs/user-review.md`에 익명으로 기록
- 다크패턴: 학습용 예시를 기본 앱 흐름 밖에 두고 정직한 버전과 비교
- 한계: json-server 기반 수업용 앱이며 로그인·백업·다중 기기 동기화는 제외

검증 상세는 `docs/verification.md`에 있습니다.

## 6. 실행 방법

### 서버

```bash
cd mock_server
npm install
npm start
```

기본 주소: `http://localhost:3000`

### Flutter

```bash
flutter pub get
flutter run -d chrome --dart-define=API_BASE_URL=http://127.0.0.1:3000
```

Android 에뮬레이터:

```bash
flutter run -d emulator-5554 --dart-define=API_BASE_URL=http://10.0.2.2:3000
```

같은 Wi-Fi의 실기기:

```bash
ipconfig getifaddr en0
flutter run -d <device-id> --dart-define=API_BASE_URL=http://<PC-IP>:3000
```

json-server는 `--host 0.0.0.0`으로 실행해야 다른 기기에서 접근할 수 있습니다.

## 7. 참고 자료와 AI 기록

- Flutter: https://docs.flutter.dev
- Provider: https://pub.dev/packages/provider
- http: https://pub.dev/packages/http
- json-server 0.17.4: https://github.com/typicode/json-server/tree/v0.17.4
- 기말 가이드: https://gai3008-final-a6099841.miri.dev

AI 사용의 받아들임·고침·버림은 `docs/ai-use.md`와 각 커밋 마지막 줄에 기록합니다.

## 테스트와 태그

```bash
flutter analyze
flutter test
flutter build web
git tag v2.0
git push origin main --tags
```

태그는 마지막으로 빌드가 성공한 commit에만 붙입니다.

