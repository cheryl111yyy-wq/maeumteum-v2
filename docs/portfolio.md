# 11~15주 포트폴리오

## 11주: Chat UI와 움직이는 응답

- ListView.builder, 말풍선, 입력창, 빈 상태, 키보드 처리를 학습했다.
- 전송, 로딩 점, 오류, 재시도를 네 상태로 나눴다.
- AnimatedList 삽입과 Reduce Motion을 실습했다.
- 기록: 이전 작업 저장소 https://github.com/cheryl111yyy-wq/maeumteum-midterm 의 Week 11 커밋과 중간 발표 자료.

## 12주: 암묵적 애니메이션 발표

- 목표 값만 바꾸면 프레임워크가 중간값을 채우는 구조를 발표했다.
- AnimatedContainer, duration, curve, Tween의 역할을 구분했다.
- 움직임을 끌 수 있어야 한다는 WCAG 2.3.3을 발표 근거로 사용했다.
- 기록: 이전 작업 저장소의 중간 발표 자료, `docs/loop_log.md`.

## 13주: 실기기와 개선 루프

- debug, profile, release의 차이를 학습했다.
- 실제 기기에서 overflow, dispose, ticker, 네트워크 권한 문제를 확인하는 순서를 정리했다.
- 릴리스 설치 사진과 loop_log를 발표 근거로 남기는 방법을 배웠다.
- 기록: `docs/loop_log.md`, `docs/learnus-macos-profile-report.md`, 이전 작업 저장소의 실기기 실습 커밋.

## 14주: Provider와 실제 데이터

- 마음틈의 화면 상태를 MoodAppViewModel 하나로 모았다.
- json-server records에 GET, POST, PATCH를 연결했다.
- 기록 상세를 다섯 번째 화면으로 추가했다.
- Form 검증, 애니메이션, Reduce Motion, 다크패턴 예시를 기말 요구에 맞췄다.
- 기록: 현재 저장소의 2026-12-14~18 커밋(`377fcca`, `0ccdda2`, `116b53f`, `d9b5187`), `lib/data/`, `lib/viewmodels/`, `lib/screens/`.

## 15주: 검증과 알리기

- 자동 테스트와 golden 화면을 갱신했다.
- 실제 iPhone 설치 사진과 30초 데모 영상을 확보했다.
- Google Chrome에서 사용자 A와 B가 실제로 앱을 사용했고, 가상 스토어 페이지와 6분 발표 슬라이드를 완성했다.
- 기록: `docs/evidence/`, `docs/user-review.md`, `docs/verification.md`, `884b27f`, `c23e60b`, `f73720b`.

## 성장 회고

중간에는 화면과 발표 자료를 완성하는 데 집중했다. 기말에는 “새로고침 후에도 기록이 남는가”, “두 화면이 같은 값을 보는가”, “실패 상태가 화면에 보이는가”를 먼저 확인하는 습관이 생겼다. 기능을 더 넣는 것보다 상태의 출처와 검증 방법을 설명하는 것이 더 중요하다는 점을 배웠다.

## 과정 증거 위치

- 11~13주: https://github.com/cheryl111yyy-wq/maeumteum-midterm
- 14~15주: https://github.com/cheryl111yyy-wq/maeumteum-v2
- 실제 기기 사진과 화면 기록: `docs/evidence/`
- 검증 기록: `docs/verification.md`
- 사용자 리뷰: `docs/user-review.md`

