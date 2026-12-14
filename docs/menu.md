# 선택한 확장과 제외한 것

| 선택 | 이유 | 확인할 수 있는 근거 |
|---|---|---|
| 화면 5개 | 중간 앱에 기록 상세를 추가해 기록 확인과 수정을 한 흐름으로 연결 | `lib/screens/` |
| Provider | 오늘·기록·상세·리포트가 하나의 `MoodAppViewModel`을 공유 | `lib/viewmodels/mood_app_view_model.dart` |
| json-server CRUD | 화면만 도는 앱이 아니라 저장·수정되는 앱을 증명 | `lib/data/mood_repository.dart` |
| Form 검증 | 감정 미선택 상태가 서버로 전송되지 않게 함 | `lib/screens/record_screen.dart` |
| FutureBuilder 4상태 | 로딩·오류·빈·데이터를 숨기지 않음 | `lib/main.dart`, `AppStateView` |
| AnimatedContainer | 감정 선택 결과를 200ms 동안 보여 주고 Reduce Motion에서는 즉시 전환 | `lib/widgets/selectors.dart` |
| 다크패턴 1개 | 미리 체크된 선택과 정직한 opt-in을 나란히 비교 | `lib/screens/design_lab_screen.dart` |
| 주간 리포트 재계산 | 저장된 기록과 리포트가 서로 다른 값을 보이는 문제를 피함 | `WeeklyReport.fromRecords` |

## 제외

| 제외 | 이유 |
|---|---|
| 로그인·계정 | 기말 필수 요소가 아니며 개인정보 처리 범위를 키운다. |
| Firebase | 수업에서 금지했다. |
| 실시간 AI API | 평가 대상은 AI 기능의 화려함이 아니라 협업 과정과 기본기다. |
| 다중 애니메이션 | 변화 맥락을 읽는 데 방해가 되고 Reduce Motion 검증 범위를 넓힌다. |
| 감정 진단·예측 | 근거 없는 의료·심리 해석을 피한다. |
| 여러 개의 다크패턴 | 가이드가 요구한 1개와 정직한 비교에 집중한다. |

