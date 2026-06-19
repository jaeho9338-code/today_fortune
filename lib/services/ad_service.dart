import 'package:flutter/foundation.dart';
import 'package:google_mobile_ads/google_mobile_ads.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:intl/intl.dart';

class AdService {
  static final AdService _instance = AdService._internal();
  factory AdService() => _instance;
  AdService._internal();

  InterstitialAd? _interstitialAd;
  bool _interstitialShownToday = false;
  final String _lastInterstitialDateKey = 'last_interstitial_date';

  // 테스트 ID
  final String bannerAdUnitId = 'ca-app-pub-3940256099942544/6300978111';
  final String interstitialAdUnitId = 'ca-app-pub-3940256099942544/1033173712';

  Future<void> init() async {
    await MobileAds.instance.initialize();
    _checkIfInterstitialShownToday();
  }

  Future<void> _checkIfInterstitialShownToday() async {
    final prefs = await SharedPreferences.getInstance();
    final lastDate = prefs.getString(_lastInterstitialDateKey);
    final today = DateFormat('yyyyMMdd').format(DateTime.now());
    
    if (lastDate == today) {
      _interstitialShownToday = true;
    } else {
      _interstitialShownToday = false;
    }
  }

  void loadInterstitialAd() {
    if (_interstitialShownToday) return;

    InterstitialAd.load(
      adUnitId: interstitialAdUnitId,
      request: const AdRequest(),
      adLoadCallback: InterstitialAdLoadCallback(
        onAdLoaded: (ad) {
          _interstitialAd = ad;
        },
        onAdFailedToLoad: (error) {
          debugPrint('InterstitialAd failed to load: $error');
        },
      ),
    );
  }

  void showInterstitialIfReady() async {
    if (_interstitialShownToday || _interstitialAd == null) return;

    // 2초 딜레이 후 표시
    await Future.delayed(const Duration(seconds: 2));

    if (_interstitialAd != null) {
      _interstitialAd!.show();
      _interstitialAd = null;
      _interstitialShownToday = true;
      
      final prefs = await SharedPreferences.getInstance();
      final today = DateFormat('yyyyMMdd').format(DateTime.now());
      await prefs.setString(_lastInterstitialDateKey, today);
    }
  }

  BannerAd createBannerAd({required Function onLoaded}) {
    return BannerAd(
      adUnitId: bannerAdUnitId,
      size: AdSize.banner,
      request: const AdRequest(),
      listener: BannerAdListener(
        onAdLoaded: (_) {
          onLoaded();
        },
        onAdFailedToLoad: (ad, error) {
          ad.dispose();
          debugPrint('BannerAd failed to load: $error');
        },
      ),
    );
  }

  void dispose() {
    _interstitialAd?.dispose();
  }
}
