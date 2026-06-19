import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:intl/intl.dart';
import 'package:share_plus/share_plus.dart';

import '../constants/app_colors.dart';
import '../models/fortune_model.dart';
import '../services/fortune_service.dart';
import '../services/ad_service.dart';
import '../widgets/banner_ad_widget.dart';
import '../widgets/fortune_card.dart';
import 'birth_input_screen.dart';
import 'privacy_screen.dart';

class FortuneScreen extends StatefulWidget {
  const FortuneScreen({Key? key}) : super(key: key);

  @override
  State<FortuneScreen> createState() => _FortuneScreenState();
}

class _FortuneScreenState extends State<FortuneScreen> {
  int? _birthYear;
  FortuneModel? _fortune;
  final String _todayDateStr = DateFormat('yyyy년 M월 d일 EEEE', 'ko_KR').format(DateTime.now());

  @override
  void initState() {
    super.initState();
    _loadData();
    AdService().loadInterstitialAd();
    AdService().showInterstitialIfReady();
  }

  Future<void> _loadData() async {
    final prefs = await SharedPreferences.getInstance();
    setState(() {
      _birthYear = prefs.getInt('birthYear');
      if (_birthYear != null) {
        _fortune = FortuneService().getTodayFortune(_birthYear!);
      }
    });
  }

  void _shareFortune() {
    if (_fortune == null) return;
    
    final String shareText = '''
오늘의 운세 🔮
$_todayDateStr ${_fortune!.zodiac}
📊 운세점수: ${_fortune!.score}점

🌟 총운:
${_fortune!.totalText}

💕 애정운:
${_fortune!.loveText}

💰 금전운:
${_fortune!.moneyText}

- 오늘의 운세 앱에서 확인
''';

    Share.share(shareText);
  }

  @override
  Widget build(BuildContext context) {
    if (_fortune == null) {
      return const Scaffold(
        backgroundColor: backgroundWarm,
        body: Center(child: CircularProgressIndicator(color: primaryRed)),
      );
    }

    return Scaffold(
      backgroundColor: backgroundWarm,
      appBar: AppBar(
        backgroundColor: primaryRed,
        title: const Text(
          "오늘의 운세",
          style: TextStyle(color: Colors.white, fontSize: 22),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.settings, color: Colors.white),
            onPressed: () {
              Navigator.of(context).pushReplacement(
                MaterialPageRoute(builder: (context) => const BirthInputScreen()),
              );
            },
          )
        ],
      ),
      body: Column(
        children: [
          Expanded(
            child: SingleChildScrollView(
              child: Column(
                children: [
                  // ① 날짜 + 띠 헤더 카드
                  Container(
                    width: double.infinity,
                    color: primaryRed,
                    padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 30),
                    child: Column(
                      children: [
                        Text(
                          _todayDateStr,
                          style: const TextStyle(color: Colors.white, fontSize: 16),
                        ),
                        const SizedBox(height: 10),
                        Text(
                          "🐕 ${_fortune!.zodiac}",
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 32,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(height: 10),
                        Text(
                          "★★★★☆  ${_fortune!.score}점",
                          style: const TextStyle(
                            color: primaryGold,
                            fontSize: 22,
                          ),
                        ),
                      ],
                    ),
                  ),
                  
                  const SizedBox(height: 16),

                  // ② 총운 카드
                  FortuneCard(
                    label: "오늘의 총운",
                    text: _fortune!.totalText,
                    labelColor: primaryRed,
                    icon: "🌟",
                  ),

                  // ③ 애정운 / 금전운 (가로 배치 대신 시니어 타겟을 위해 세로로 넓게 배치하는 것이 좋으나 스펙에 따라 구현)
                  // 스펙: Row(2개 카드). 글씨가 20sp이므로 공간이 좁을 수 있음. Expanded 적용
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Expanded(
                          child: _buildHalfCard(
                            "💕 애정운", 
                            _fortune!.loveText, 
                            Colors.pink,
                          ),
                        ),
                        const SizedBox(width: 16),
                        Expanded(
                          child: _buildHalfCard(
                            "💰 금전운", 
                            _fortune!.moneyText, 
                            Colors.green,
                          ),
                        ),
                      ],
                    ),
                  ),

                  // ④ 건강운 카드
                  FortuneCard(
                    label: "건강운",
                    text: _fortune!.healthText,
                    labelColor: Colors.teal,
                    icon: "💚",
                  ),

                  // ⑤ 행운 정보 카드
                  Container(
                    margin: const EdgeInsets.all(16.0),
                    padding: const EdgeInsets.all(20.0),
                    decoration: BoxDecoration(
                      color: backgroundWarm,
                      borderRadius: BorderRadius.circular(16.0),
                      border: Border.all(color: primaryGold, width: 2),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        _buildLuckyRow("🎨", "행운의 색", _fortune!.luckyColor),
                        const SizedBox(height: 10),
                        _buildLuckyRow("🔢", "행운의 숫자", _fortune!.luckyNumber),
                        const SizedBox(height: 10),
                        _buildLuckyRow("🧭", "오늘의 방향", _fortune!.luckyDirection),
                      ],
                    ),
                  ),

                  // ⑥ 카카오톡 공유 버튼
                  Container(
                    margin: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
                    width: double.infinity,
                    height: 60,
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFFFFE812), // 카카오 노란색
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                      onPressed: _shareFortune,
                      child: const Text(
                        "📤 가족에게 공유하기",
                        style: TextStyle(
                          fontSize: 20,
                          color: Colors.black,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ),
                  
                  const SizedBox(height: 20),

                  // ⑦ 개인정보처리방침
                  TextButton(
                    onPressed: () {
                      Navigator.of(context).push(
                        MaterialPageRoute(builder: (context) => const PrivacyScreen()),
                      );
                    },
                    child: const Text(
                      "개인정보처리방침",
                      style: TextStyle(
                        fontSize: 14,
                        color: textMedium,
                      ),
                    ),
                  ),
                  const SizedBox(height: 40), // 배너 위 여백
                ],
              ),
            ),
          ),
          
          // 하단 고정 배너 광고
          const BannerAdWidget(),
        ],
      ),
    );
  }

  Widget _buildHalfCard(String label, String text, Color labelColor) {
    return Container(
      padding: const EdgeInsets.all(16.0),
      decoration: BoxDecoration(
        color: cardWhite,
        borderRadius: BorderRadius.circular(16.0),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            label,
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: labelColor,
            ),
          ),
          const SizedBox(height: 10),
          Text(
            text,
            style: const TextStyle(
              fontSize: 20,
              color: textDark,
              height: 1.5,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildLuckyRow(String icon, String label, String value) {
    return Row(
      children: [
        Text(icon, style: const TextStyle(fontSize: 20)),
        const SizedBox(width: 8),
        Text(
          "[$label]",
          style: const TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.bold,
            color: textMedium,
          ),
        ),
        const SizedBox(width: 8),
        Expanded(
          child: Text(
            value,
            style: const TextStyle(
              fontSize: 20,
              color: textDark,
              fontWeight: FontWeight.bold,
            ),
            textAlign: TextAlign.right,
          ),
        ),
      ],
    );
  }
}
