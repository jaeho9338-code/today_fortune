// ============================================================
// DATA SAFETY DECLARATION (Google Play Console 입력용)
// ============================================================
// 수집 데이터:
//   - 없음 (생년도는 기기 로컬 저장, 서버 미전송)
// 공유 데이터:
//   - Google AdMob: 광고 ID, 대략적 위치 (광고 목적)
//     → Play Console Data Safety에 반드시 신고
// 암호화: 전송 데이터 없음
// 사용자 요청 삭제: 앱 삭제 시 전체 삭제
// ============================================================

import 'package:flutter/material.dart';
import 'package:intl/date_symbol_data_local.dart';
import 'services/ad_service.dart';
import 'screens/splash_screen.dart';
import 'constants/app_colors.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  
  // Intl 한글 로케일 초기화
  await initializeDateFormatting('ko_KR', null);
  
  // AdMob 초기화
  await AdService().init();

  runApp(const TodayFortuneApp());
}

class TodayFortuneApp extends StatelessWidget {
  const TodayFortuneApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: '오늘의 운세 - 큰글씨',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        brightness: Brightness.light,
        scaffoldBackgroundColor: backgroundWarm,
        primaryColor: primaryRed,
        fontFamily: 'NotoSansKR', // 구글 폰트는 pubspec에 선언, 로컬 자산 또는 시스템 폰트로 대체 동작할 수 있음
      ),
      darkTheme: ThemeData(
        brightness: Brightness.light, // 강제 라이트 모드
        scaffoldBackgroundColor: backgroundWarm,
        primaryColor: primaryRed,
        fontFamily: 'NotoSansKR',
      ),
      themeMode: ThemeMode.light, // 시스템 설정 무시
      home: const SplashScreen(),
    );
  }
}
