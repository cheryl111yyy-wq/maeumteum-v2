# 12월 23일 제출 체크리스트

> 이 체크리스트는 저장소 안의 실제 파일과 최종 제출 폴더의 외부 산출물을 구분한다. 저장소 안에 증거 파일이 없는 항목은 업로드 확인 전에는 완료로 체크하지 않는다.

## 저장소

- [x] GitHub 저장소가 교수자가 접근 가능한 상태인가?
  - 2026-12-18 비로그인 HTTPS 요청으로 공개 저장소 `HTTP 200` 확인
- [ ] 마지막 성공 빌드 commit에 `v2.0` 태그가 있는가?
  - 현재 `v2.0`은 `c23e60b`를 가리킨다. 이번 검증 이후 최신 커밋으로 태그를 이동할지는 별도 확인이 필요하다.
- [x] `README.md`, `AGENTS.md`, `docs/`가 포함되어 있는가?
- [x] `docs/goal.md`, `menu.md`, `progress.md`가 커밋되어 있는가?
- [x] 모든 새 커밋 마지막 줄에 `AI:` 기록이 있는가?

## 앱

- [x] 화면 5개 흐름
- [x] 3개 이상 실제 동작
- [x] Future·async/await
- [x] Stateless·Stateful 구분
- [x] Form 검증
- [x] FutureBuilder 4상태
- [x] Provider 두 화면 이상 공유
- [x] json-server GET·POST·PATCH
- [x] 애니메이션 1개
- [x] Reduce Motion
- [x] 다크패턴 1개와 정직한 비교

## 자동 검증

- [x] `flutter analyze`
- [x] `flutter test`
- [x] `flutter build web`
- [x] iOS release 설치
  - 실제 iPhone에서 release 설치와 json-server 연결 확인
- [ ] `flutter build apk --release`
  - 현재 이유: iOS release 실기기 검증은 완료했지만 Android APK는 아직 빌드하지 않았다. Android 제출 또는 Android 기기 검증이 필요할 때 빌드한다.

## 사람이 해야 하는 검증

- [x] 외부 카메라로 촬영한 실기기 설치 사진
  - 저장소 증거: `docs/evidence/iphone-install-photo.jpg`
- [ ] 30초 실기기 데모 영상
  - 최종 제출 폴더의 `Maeumteum_v2_30s_Demo.mp4`에 있으며 PPT 6페이지에도 삽입되어 있다. 저장소 안에는 영상 파일이 없으므로 LearnUs 업로드/확인 후 체크한다.
- [x] 사용자 리뷰 2~3명
  - `docs/user-review.md`에 Google Chrome 테스트 사용자 A·B 기록
- [x] 리뷰 반영·보류·안 함 기록
  - `docs/user-review.md`와 `docs/verification.md`에 반영 결정과 이유 기록
- [x] 동작 줄이기 ON/OFF 실기기 확인
  - `docs/verification.md`에 iPhone 실기기 비교 결과 기록

## 발표와 알리기

- [ ] 6분 발표 영상
  - 아직 녹화·업로드하지 않음
- [ ] 본인 목소리
  - 발표 영상 녹음 후 확인
- [ ] 슬라이드와 실기기 화면
  - 최종 발표 영상에서 PPT와 실제 iPhone 화면이 함께 보이는지 확인
- [ ] YouTube Unlisted 링크
  - 영상 업로드 후 `提交链接.txt`와 LearnUs에 입력
- [ ] 발표 PPT 또는 PDF
  - 최종 제출 폴더에 `Maeumteum_v2_6min_Presentation.pptx`와 `.pdf`가 있다. 저장소 안에는 해당 발표 파일이 없으므로 LearnUs 업로드 확인 후 체크한다.
- [ ] 가상 스토어 페이지 1장
  - `docs/store-page.md`와 실제 증거 이미지 링크는 저장소에 있고, 최종 제출 폴더에는 `Maeumteum_StorePage.png`가 있다. 저장소 안에 완성 이미지 파일이 없으므로 업로드 확인 후 체크한다.
- [x] 포트폴리오 11~15주
  - `docs/portfolio.md`에 11~15주 기록과 성장 회고, 증거 위치 정리

## 개인정보

- [x] 코드·db.json·커밋에 API 키와 비밀번호가 없다.
- [x] 사용자 리뷰에 실명·학번·연락처가 없다.
- [x] 화면 캡처에 개인 메시지나 알림이 보이지 않는다.
