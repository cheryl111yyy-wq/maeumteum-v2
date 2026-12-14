# 11~15주 포트폴리오

## 11주: Chat UI와 움직이는 응답

- ListView.builder, 말풍선, 입력창, 빈 상태, 키보드 처리를 학습했다.
- 전송, 로딩 점, 오류, 재시도를 네 상태로 나눴다.
- AnimatedList 삽입과 Reduce Motion을 실습했다.
- 기록: `docs/midterm/`의 11주 참고 기록과 커밋.

## 12주: 암묵적 애니메이션 발표

- 목표 값만 바꾸면 프레임워크가 중간값을 채우는 구조를 발표했다.
- AnimatedContainer, duration, curve, Tween의 역할을 구분했다.
- 움직임을 끌 수 있어야 한다는 WCAG 2.3.3을 발표 근거로 사용했다.
- 기록: `docs/midterm/`, `docs/loop_log.md`.

## 13주: 실기기와 개선 루프

- debug, profile, release의 차이를 학습했다.
- 실제 기기에서 overflow, dispose, ticker, 네트워크 권한 문제를 확인하는 순서를 정리했다.
- 릴리스 설치 사진과 loop_log를 발표 근거로 남기는 방법을 배웠다.
- 기록: `docs/loop_log.md`, `docs/learnus-macos-profile-report.md`.

## 14주: Provider와 실제 데이터

- 마음틈의 화면 상태를 MoodAppViewModel 하나로 모았다.
- json-server records에 GET, POST, PATCH를 연결했다.
- 기록 상세를 다섯 번째 화면으로 추가했다.
- Form 검증, 애니메이션, Reduce Motion, 다크패턴 예시를 기말 요구에 맞췄다.
- 기록: `lib/data/`, `lib/viewmodels/`, `lib/screens/`.

## 15주: 검증과 알리기

- 자동 테스트와 golden 화면을 갱신했다.
- 사용자 검증, 가상 스토어 페이지, 6분 발표를 준비했다.
- 실제 기기 설치와 30초 데모는 최종 촬영 후 이 문서에 증거 경로를 추가한다.

## 성장 회고

중간에는 화면과 발표 자료를 완성하는 데 집중했다. 기말에는 “새로고침 후에도 기록이 남는가”, “두 화면이 같은 값을 보는가”, “실패 상태가 화면에 보이는가”를 먼저 확인하는 습관이 생겼다. 기능을 더 넣는 것보다 상태의 출처와 검증 방법을 설명하는 것이 더 중요하다는 점을 배웠다.

