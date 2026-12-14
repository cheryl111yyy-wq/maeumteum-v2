# Prompt Log

## P1. 구조 검토

요청: 기록 앱을 FutureBuilder, Provider, json-server CRUD로 확장할 때 화면과 ViewModel의 경계를 제안해 달라.

받아들임:

- Repository는 HTTP만 담당
- ViewModel이 기록 목록과 상태 소유
- 화면은 Provider로 상태 읽기

고침:

- 초기 로딩 알림이 Provider 마운트 중 발생하지 않도록 첫 프레임 이후로 이동

버림:

- 앱 전체 상태를 하나의 거대한 `setState`로 관리하는 제안

## P2. 다섯 번째 화면

요청: 현재 4화면에서 기말 요구를 가장 적은 범위로 충족하는 5번째 화면을 제안해 달라.

받아들임:

- 기록 상세와 수정
- PATCH와 Provider 공유를 동시에 증명

버림:

- 설정, 통계, 소셜 화면 추가

## P3. 애니메이션

요청: 감정 선택 결과를 알리는 1개 애니메이션과 Reduce Motion 처리를 제안해 달라.

받아들임:

- AnimatedContainer 200ms
- `MediaQuery.disableAnimationsOf`

버림:

- 여러 요소의 stagger animation

## P4. 다크패턴

요청: 결제나 개인정보 수집 없이 1개 다크패턴과 정직한 비교를 보여 주는 방법을 제안해 달라.

받아들임:

- 미리 체크된 주간 알림
- 기본 앱 흐름 밖의 디자인 실험실

## P5. 리뷰

요청: 주간 리포트가 저장 기록과 일치하는지 검토해 달라.

고침:

- 서버의 고정 weeklyReport 대신 records에서 계산

버림:

- 감정 간 인과관계 추론

