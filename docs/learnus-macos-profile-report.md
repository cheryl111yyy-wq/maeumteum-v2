# 모바일 앱(Flutter) 디버깅 및 프로파일링 환경 보고서

## 1. 문서 개요

- 작성일자: 2026년 11월 26일
- 작성자 / 담당팀: LI, JIAYI / [팀명 기입]
- 목적: macOS 기반 개발 호스트에서 Android Flutter 앱의 디버깅 및 성능 프로파일링 환경을 점검한다.
- 참고: LearnUs에 제공된 기본 양식은 Windows 환경을 기준으로 작성되어 있다. 이 문서는 실제 사용 환경인 macOS를 기준으로 사실대로 작성했다.

## 2. 개발 호스트(PC) 하드웨어 및 OS 사양

| 항목 | 실제 환경 |
|---|---|
| 기기 | MacBook Air (M2, 2022) / Mac14,2 |
| 운영체제 | macOS Sonoma 14.6 (23G80) |
| CPU | Apple M2, 8코어 (성능 코어 4개, 효율 코어 4개) |
| 메모리 | 16GB |
| 저장장치 | 228GB SSD, 약 105GB 여유 공간 |
| 연결 인터페이스 | USB-C |
| 개발 호스트 상태 | Android SDK 미설치, Android 실기기 미연결 |

## 3. 소프트웨어 및 SDK 버전

| 항목 | 실제 환경 |
|---|---|
| Flutter SDK | 3.47.5 Stable |
| Dart SDK | 3.13.4 |
| IDE | Visual Studio Code 사용 가능, Android Studio 미설치 |
| Android SDK | 미설치 |
| Target / Compile SDK | 미설정 |
| Android Gradle Plugin | 프로젝트 설정 9.1.0 |
| Gradle Wrapper | 9.3.1 |
| ADB Platform-Tools | 미설치 |
| Flutter DevTools | 2.60.0 |
| Xcode / CocoaPods | Xcode 불완전, CocoaPods 미설치 |

## 4. 테스트 모바일 기기 정보

| 구분 | 항목 | 실제 환경 | 확인 결과 |
|---|---|---|---|
| 기기 식별 | 제조사 / 모델명 | Android 실기기 없음 | 측정 불가 |
| OS 정보 | Android 버전 / API 레벨 | Android 실기기 없음 | 측정 불가 |
| 하드웨어 | AP / CPU | Android 실기기 없음 | 측정 불가 |
| 하드웨어 | RAM | Android 실기기 없음 | 측정 불가 |
| 디스플레이 | 해상도 / 주사율 | Android 실기기 없음 | 측정 불가 |
| 연결 상태 | 연결 방식 / 네트워크 | 미연결 | 측정 불가 |

현재 `flutter devices`에서 확인되는 기기는 macOS와 Chrome뿐이며 Android 실기기는 없다.

## 5. 디버깅 및 프로파일링 사전 점검

| 점검 항목 | 상태 | 비고 |
|---|---|---|
| Android 개발자 옵션 및 USB 디버깅 | 미완료 | Android 실기기 없음 |
| PC RSA 지문 승인 | 미완료 | 연결할 기기 없음 |
| Debug 모드 기능 오류 추적 | 대기 | Android SDK 및 기기 필요 |
| Profile 모드 성능 측정 | 대기 | Android SDK 및 기기 필요 |
| `flutter doctor -v` Android toolchain | 실패 | Android SDK를 찾을 수 없음 |
| 백그라운드 앱 종료 및 절전 해제 | 대기 | 실기기 연결 후 수행 |

## 6. 초기 프로파일링 기준 지표

| 항목 | 측정값 | 상태 |
|---|---:|---|
| Cold Start | 측정하지 않음 | Android 실기기 없음 |
| 평균 UI 프레임 시간 | 측정하지 않음 | Android 실기기 없음 |
| 평균 Raster 프레임 시간 | 측정하지 않음 | Android 실기기 없음 |
| Idle RSS | 측정하지 않음 | Android 실기기 없음 |
| Dart Heap | 측정하지 않음 | Android 실기기 없음 |

## 7. 현재 결론

이 Mac은 Flutter 프로젝트 편집과 정적 분석에는 사용할 수 있지만, LearnUs 양식이 요구하는 Android 실기기 디버깅 및 성능 프로파일링은 현재 환경에서 완료할 수 없다.

완료를 위해 필요한 항목:

1. Android Studio 설치
2. Android SDK, Platform-Tools, Build-Tools 설치
3. Android 실기기 또는 팀에서 지원된 테스트 기기 연결
4. `flutter devices`에서 실기기 인식 확인
5. `flutter run --profile` 실행 후 실제 성능 수치 측정

측정하지 않은 성능 수치와 기기 정보는 실제 데이터가 아니므로 임의로 작성하지 않는다.
