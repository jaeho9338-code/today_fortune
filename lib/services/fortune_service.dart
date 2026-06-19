import 'package:intl/intl.dart';
import '../models/fortune_model.dart';
import '../constants/fortune_data.dart';

class FortuneService {
  static final FortuneService _instance = FortuneService._internal();
  factory FortuneService() => _instance;
  FortuneService._internal();

  final List<String> _zodiacNames = [
    "쥐띠", "소띠", "호랑이띠", "토끼띠", "용띠", "뱀띠",
    "말띠", "양띠", "원숭이띠", "닭띠", "개띠", "돼지띠"
  ];

  final List<String> _directions = ["동쪽", "서쪽", "남쪽", "북쪽"];

  int getZodiacIndex(int birthYear) {
    return (birthYear - 1900) % 12;
  }

  String getZodiacName(int birthYear) {
    return _zodiacNames[getZodiacIndex(birthYear)];
  }

  FortuneModel getTodayFortune(int birthYear) {
    final int zodiacIdx = getZodiacIndex(birthYear);
    final String todayStr = DateFormat('yyyyMMdd').format(DateTime.now());
    final int dateSuffix = int.parse(todayStr.substring(4)); // MMDD
    
    final int seed = (zodiacIdx * 10000) + dateSuffix;

    final String totalText = totalFortunes[seed % totalFortunes.length];
    final String loveText = loveFortunes[(seed * 3) % loveFortunes.length];
    final String moneyText = moneyFortunes[(seed * 7) % moneyFortunes.length];
    final String healthText = healthFortunes[(seed * 11) % healthFortunes.length];
    
    final List<String> zMessages = zodiacMessages[zodiacIdx]!;
    final String zodiacMsg = zMessages[(seed * 13) % zMessages.length];
    
    final int score = 60 + (seed % 41); // 60 ~ 100
    final String luckyColor = luckyColors[(seed * 17) % luckyColors.length];
    
    // 행운의 숫자 3개 생성 (1~45)
    List<int> numbers = [];
    int tempSeed = seed;
    while(numbers.length < 3) {
      tempSeed = (tempSeed * 19) + 7;
      int num = (tempSeed % 45) + 1;
      if (!numbers.contains(num)) {
        numbers.add(num);
      }
    }
    numbers.sort();
    final String luckyNumber = numbers.join(", ");
    
    final String luckyDirection = _directions[(seed * 23) % _directions.length];

    return FortuneModel(
      zodiac: getZodiacName(birthYear),
      score: score,
      totalText: "$zodiacMsg\n\n$totalText",
      loveText: loveText,
      moneyText: moneyText,
      healthText: healthText,
      luckyColor: luckyColor,
      luckyNumber: luckyNumber,
      luckyDirection: luckyDirection,
    );
  }
}
