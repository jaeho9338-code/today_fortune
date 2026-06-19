import 'package:flutter/material.dart';
import '../constants/app_colors.dart';

class PrivacyScreen extends StatelessWidget {
  const PrivacyScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: backgroundWarm,
      appBar: AppBar(
        backgroundColor: primaryRed,
        title: const Text(
          "개인정보처리방침",
          style: TextStyle(color: Colors.white, fontSize: 22),
        ),
        iconTheme: const IconThemeData(color: Colors.white),
      ),
      body: const SingleChildScrollView(
        padding: EdgeInsets.all(20.0),
        child: Text(
          """개인정보처리방침

시행일: 2026년 1월 1일

1. 수집하는 개인정보
본 앱은 운세 서비스 제공을 위해 사용자가 직접 입력한 생년도(연도만)를 기기 내부에만 저장합니다. 서버 전송 없음. 제3자 제공 없음.

2. 광고 서비스
본 앱은 Google AdMob을 통해 광고를 표시합니다. AdMob은 광고 게재를 위해 기기 식별자(광고 ID), 대략적 위치 정보를 수집할 수 있습니다.
자세한 내용: https://policies.google.com/privacy

3. 데이터 보관
입력하신 생년도는 앱을 삭제하면 함께 삭제됩니다.

4. 문의
이메일: [YOUR_EMAIL@gmail.com]

본 앱은 운세 정보를 오락/참고 목적으로만 제공하며, 실제 의사결정의 근거로 사용하지 마시기 바랍니다.""",
          style: TextStyle(
            fontSize: 18,
            color: textDark,
            height: 1.6,
          ),
        ),
      ),
    );
  }
}
