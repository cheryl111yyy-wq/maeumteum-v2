# 검증 결과

## 자동 검증

| 항목 | 결과 | 증거 |
|---|---|---|
| 정적 분석 | 통과 | `flutter analyze`, 문제 0개 |
| Provider·Form·POST 흐름 | 통과 | `test/widget_test.dart` |
| 주간 리포트 계산 | 통과 | `test/weekly_report_test.dart` |
| 화면 Golden | 통과 | `test/render_goldens_test.dart` |
| Flutter 테스트 전체 | 통과 | `flutter test`, 5건 통과 |
| 웹 release 빌드 | 통과 | `flutter build web` |

## 기능 검증

- 감정을 선택하지 않고 저장하면 서버 요청 없이 오류 문구를 표시한다.
- 감정 하나만 선택해 저장하면 새 기록이 생성된다.
- 기록 상세에서 수정하면 `PATCH /records/:id`로 저장된다.
- 오늘·월간·상세·리포트는 같은 ViewModel 상태를 읽는다.
- 로딩·오류·빈·데이터 상태를 메뉴에서 재현할 수 있다.
- 다크패턴 실험실은 학습용 예시를 기본 앱 흐름 밖에 둔다.

## 범위 및 의존성 확인

- `pubspec.yaml`의 직접 의존성은 Flutter SDK, `http`, `provider`이며 개발 의존성은 `flutter_test`, `flutter_lints`뿐이다.
- Firebase, Firestore, Firebase Auth 등 금지된 의존성은 `pubspec.yaml`, `pubspec.lock`, 코드, Android/iOS 설정에 없다.
- 로그인, 결제, 클라우드 동기화, 실시간 AI API 호출 기능은 코드에 없다.

## 실기기 검증

- [x] iPhone에 release 빌드 설치 및 실행
- [x] 앱에서 `서버 데이터` 모드로 json-server 연결 확인
- [x] `GET /bootstrap`과 `GET /records` 200 응답 확인
- [x] 감정과 태그 저장 후 오늘 화면에 반영 확인
- [x] 기록 상세에서 감정 수정 후 상세 화면에 반영 확인
- [x] 주간 리포트에서 최근 7일 기록 수와 감정 흐름 확인
- [x] 실제 iPhone 화면으로 30초 데모 영상 녹화
- [x] 외부 카메라로 촬영한 실기기 설치 사진
- [x] 기기 설정에서 동작 줄이기 ON/OFF 비교

실기기 화면 기록은 `docs/evidence/iphone-home.jpg`, `docs/evidence/iphone-history.jpg`, `docs/evidence/iphone-report.jpg`에 있다. 외부 카메라로 촬영한 설치 사진은 `docs/evidence/iphone-install-photo.jpg`에 있다. 30초 영상은 최종 제출 폴더의 `Maeumteum_v2_30s_Demo.mp4`에 있다.

### Reduce Motion 실기기 확인

- 확인일: 2026-12-18
- 확인 기기: iPhone 실기기
- 동작 줄이기 ON: 감정 선택 상태가 최종 색상과 테두리로 즉시 반영됨
- 동작 줄이기 OFF: 선택 카드의 색상과 테두리가 약 200ms 동안 전환됨
- 확인 후 기기의 동작 줄이기 설정은 원래 상태인 ON으로 복구함

### iOS 연결 수정

- `ios/Runner/Info.plist`에 `NSLocalNetworkUsageDescription`과 `NSAllowsLocalNetworking`을 추가했다.
- iPhone에서 한 번 허용한 뒤 `http://<YOUR_MAC_IP>:3000`의 json-server에 연결됐다.
- 이 주소는 발표 당시 PC의 Wi-Fi 주소이므로 다른 네트워크에서는 `--dart-define=API_BASE_URL=...`로 다시 설정해야 한다.

## 사용자 검증

- [x] 사용자 A
- [x] 사용자 B
- [ ] 사용자 C (선택)

진행 방법은 `docs/user-review-guide.md`, 기록 양식은 `docs/user-review.md`를 사용한다. 실제 응답을 받기 전에는 후기를 만들어 적지 않는다.

### 사용자 테스트 결과

- 사용자 A와 B 모두 Google Chrome에서 약 1분 만에 저장, 수정, 주간 리포트 확인을 완료했다.
- 좋았던 점: 빠른 감정 기록과 직관적인 주간 리포트
- 개선점: 낯선 아이콘의 의미와 저장된 기록의 편집 입구
- 반영 결정: 두 응답 모두 반영. 핵심 흐름은 유지하고, 편집 입구와 아이콘 의미 안내를 후속 개선 항목으로 남겼다.
- 두 사용자 모두 다시 사용할 의향이 있다고 응답했다.

## 알려진 한계

- json-server는 수업과 발표용 단일 기기 서버이며 실제 배포 서비스가 아니다.
- 계정 동기화, 백업, 다중 기기 충돌 처리는 구현하지 않는다.
- 주간 리포트는 횟수만 집계하며 감정의 원인을 추론하지 않는다.
- 앱은 실시간 AI API나 생성형 AI 기능을 포함하지 않는다.
- 다른 사람의 iPhone에 같은 앱을 배포하려면 별도 서명 또는 TestFlight가 필요하고, 웹 버전은 서버 주소를 포함해 다시 빌드해야 한다.
