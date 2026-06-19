# 오늘의 운세 (Today's Fortune) — Flutter 앱

생년월일을 입력하면 **오늘의 운세**를 큰 글씨로 보여주는 모바일 앱입니다.
시니어 사용자도 편하게 볼 수 있도록 **가독성(큰 글씨)** 에 집중해 설계했습니다.

## 주요 기능

- 생년월일 입력 → 그날의 운세 카드 생성
- 큰 글씨 중심의 시니어 친화 UI
- 스플래시 → 입력 → 결과 화면 흐름
- 배너 광고(AdMob) 연동
- 개인정보 처리방침 화면 포함

## 구조

```
lib/
├── main.dart
├── constants/   fortune_data.dart, app_colors.dart   # 운세 데이터·색상 토큰
├── models/      fortune_model.dart                    # 운세 데이터 모델
├── screens/     splash · birth_input · fortune · privacy
├── services/    fortune_service.dart, ad_service.dart # 운세 로직·광고
└── widgets/     fortune_card.dart, banner_ad_widget.dart
```

## 기술 스택

- **Flutter** (Dart) — Android / iOS / Web / Desktop 멀티 플랫폼
- **AdMob** 광고 연동

## 실행

```bash
flutter pub get
flutter run
```
