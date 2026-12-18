# AI 사용 기록

## 사용 원칙

- 기획, 구현, 검증, 리뷰를 나눠 요청했다.
- AI 답을 그대로 제출하지 않고 정적 분석과 테스트 결과로 확인했다.
- 받아들임, 고침, 버림을 커밋 마지막 줄에 남긴다.

## 받아들인 것

- Repository와 ChangeNotifier를 분리하는 3층 구조
- FutureBuilder 4상태와 오류 재시도 패턴
- FormField로 감정 선택을 검증하는 방식
- AnimatedContainer와 `MediaQuery.disableAnimationsOf` 조합
- 기록 상세를 다섯 번째 화면으로 추가하는 범위

## 고친 것

- ViewModel 초기 로딩이 Provider 마운트 중 알림을 보내던 문제를 첫 프레임 이후로 이동
- 주간 리포트가 서버의 고정 값을 읽던 구조를 저장 기록 계산으로 변경
- 중간 앱의 메모리 전용 기록을 json-server POST/PATCH로 변경
- Android release에서 인터넷 권한이 빠질 수 있던 문제를 main manifest에 반영
- 기록 목록과 상세가 서로 다른 복사본을 사용하지 않도록 같은 ViewModel을 읽게 변경

## 버린 것

- 로그인, 결제, Firebase, 클라우드 동기화
- 여러 개의 애니메이션과 여러 개의 다크패턴
- AI API 실시간 호출
- 감정 원인 추론과 심리 진단 문구
- 실제 사용자 인터뷰 없이 후기를 만들어 적는 방식

## 마지막 수정에서 확인한 것

- iOS 실기기에서 json-server 요청이 실패한 원인을 로컬 네트워크 권한과 무선 데이터 허용 설정으로 좁혔다.
- 앱 설치와 서버 연결은 실제 iPhone에서 확인했다.
- 사용자 A와 B의 Google Chrome 테스트 응답은 사용자가 제공한 내용만 정리했으며, AI가 후기를 새로 만들지 않았다.
- 외부 카메라로 촬영한 실제 iPhone 설치 사진을 검증 증거로 추가했다.

## 확인 명령

```bash
flutter analyze
flutter test
flutter build web
```

