import 'dart:async';
import 'dart:math';
import 'package:flutter/material.dart';
import 'package:flutter_tts/flutter_tts.dart';

void main() {
  runApp(const BaraemKidsApp());
}

class BaraemKidsApp extends StatelessWidget {
  const BaraemKidsApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'براعم',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.orange),
        useMaterial3: true,
      ),
      home: const Directionality(
        textDirection: TextDirection.rtl,
        child: SplashScreen(),
      ),
    );
  }
}

class VoiceHelper {
  static final FlutterTts _tts = FlutterTts();

  static Future<void> speak(String text) async {
    await _tts.setLanguage("ar-SA");
    await _tts.setSpeechRate(0.45);
    await _tts.setPitch(1.1);
    await _tts.speak(text);
  }
}

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    VoiceHelper.speak("بِسْمِ اللَّهِ الرَّحْمَٰنِ الرَّحِيمِ");
    Timer(const Duration(seconds: 4), () {
      if (mounted) {
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(
            builder: (_) => const Directionality(
              textDirection: TextDirection.rtl,
              child: MainMenuScreen(),
            ),
          ),
        );
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      backgroundColor: Color(0xFFFFF8E1),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.star_rounded, size: 120, color: Colors.amber),
            SizedBox(height: 20),
            Text(
              "بِسْمِ اللَّهِ الرَّحْمَٰنِ الرَّحِيمِ",
              style: TextStyle(fontSize: 30, fontWeight: FontWeight.bold, color: Colors.teal),
              textAlign: TextAlign.center,
            ),
            SizedBox(height: 30),
            CircularProgressIndicator(color: Colors.orange),
          ],
        ),
      ),
    );
  }
}

class MainMenuScreen extends StatelessWidget {
  const MainMenuScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFE0F7FA),
      appBar: AppBar(
        title: const Text("عالم البراعم الصغار", style: TextStyle(fontWeight: FontWeight.bold)),
        centerTitle: true,
        backgroundColor: Colors.teal,
        foregroundColor: Colors.white,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: GridView.count(
          crossAxisCount: 2,
          crossAxisSpacing: 15,
          mainAxisSpacing: 15,
          children: [
            _buildMenuCard(context, "١. الأرقام (1-100)", Icons.looks_one, Colors.orange, const NumbersScreen()),
            _buildMenuCard(context, "٢. الحروف (أ - ي)", Icons.abc, Colors.purple, const LettersScreen()),
            _buildMenuCard(context, "٣. سورة الفاتحة", Icons.menu_book, Colors.green, const FatihaScreen()),
            _buildMenuCard(context, "٤. الألوان والصور", Icons.palette, Colors.pink, const BrainFocusScreen()),
            _buildMenuCard(context, "٥. استراحة الألعاب", Icons.sports_esports, Colors.blue, const BalloonGameScreen()),
          ],
        ),
      ),
    );
  }

  Widget _buildMenuCard(BuildContext context, String title, IconData icon, Color color, Widget page) {
    return InkWell(
      onTap: () {
        VoiceHelper.speak(title);
        Navigator.push(
          context,
          MaterialPageRoute(builder: (_) => Directionality(textDirection: TextDirection.rtl, child: page)),
        );
      },
      child: Container(
        decoration: BoxDecoration(
          color: color,
          borderRadius: BorderRadius.circular(25),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, size: 60, color: Colors.white),
            const SizedBox(height: 12),
            Text(title, style: const TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold), textAlign: TextAlign.center),
          ],
        ),
      ),
    );
  }
}

class NumbersScreen extends StatefulWidget {
  const NumbersScreen({super.key});

  @override
  State<NumbersScreen> createState() => _NumbersScreenState();
}

class _NumbersScreenState extends State<NumbersScreen> {
  int currentNumber = 1;

  @override
  void initState() {
    super.initState();
    VoiceHelper.speak("$currentNumber");
  }

  void _nextNumber() {
    if (currentNumber < 100) {
      setState(() => currentNumber++);
      VoiceHelper.speak("$currentNumber");
    } else {
      _goToLetters();
    }
  }

  void _goToLetters() {
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (_) => const Directionality(textDirection: TextDirection.rtl, child: LettersScreen())),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFFF3E0),
      appBar: AppBar(title: const Text("تعلم الأرقام"), backgroundColor: Colors.orange, foregroundColor: Colors.white),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text("اضغط على الرقم لتسمعه", style: TextStyle(fontSize: 20, color: Colors.brown)),
            const SizedBox(height: 20),
            GestureDetector(
              onTap: () => VoiceHelper.speak("$currentNumber"),
              child: Container(
                width: 220,
                height: 220,
                decoration: const BoxDecoration(color: Colors.orange, shape: BoxShape.circle),
                child: Center(
                  child: Text("$currentNumber", style: const TextStyle(fontSize: 90, fontWeight: FontWeight.bold, color: Colors.white)),
                ),
              ),
            ),
            const SizedBox(height: 40),
            ElevatedButton.icon(
              onPressed: _nextNumber,
              icon: const Icon(Icons.arrow_forward, size: 30),
              label: const Text("الرقم التالي", style: TextStyle(fontSize: 24)),
              style: ElevatedButton.styleFrom(backgroundColor: Colors.green, foregroundColor: Colors.white, padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 15)),
            ),
            if (currentNumber >= 10) ...[
              const SizedBox(height: 20),
              ElevatedButton.icon(
                onPressed: _goToLetters,
                icon: const Icon(Icons.fast_forward),
                label: const Text("تجاوز إلى الحروف", style: TextStyle(fontSize: 18)),
                style: ElevatedButton.styleFrom(backgroundColor: Colors.purple, foregroundColor: Colors.white),
              ),
            ]
          ],
        ),
      ),
    );
  }
}

class LettersScreen extends StatefulWidget {
  const LettersScreen({super.key});

  @override
  State<LettersScreen> createState() => _LettersScreenState();
}

class _LettersScreenState extends State<LettersScreen> {
  final List<Map<String, String>> letters = [
    {"char": "أ", "name": "أَلِف"}, {"char": "ب", "name": "بَاء"}, {"char": "ت", "name": "تَاء"},
    {"char": "ث", "name": "ثَاء"}, {"char": "ج", "name": "جِيم"}, {"char": "ح", "name": "حَاء"},
    {"char": "خ", "name": "خَاء"}, {"char": "د", "name": "دَال"}, {"char": "ذ", "name": "ذَال"},
    {"char": "ر", "name": "رَاء"}, {"char": "ز", "name": "زَاي"}, {"char": "س", "name": "سِين"},
    {"char": "ش", "name": "شِين"}, {"char": "ص", "name": "صَاد"}, {"char": "ض", "name": "ضَاد"},
    {"char": "ط", "name": "طَاء"}, {"char": "ظ", "name": "ظَاء"}, {"char": "ع", "name": "عَيْن"},
    {"char": "غ", "name": "غَيْن"}, {"char": "ف", "name": "فَاء"}, {"char": "ق", "name": "قَاف"},
    {"char": "ك", "name": "كَاف"}, {"char": "ل", "name": "لَام"}, {"char": "م", "name": "مِيم"},
    {"char": "ن", "name": "نُون"}, {"char": "هـ", "name": "هَاء"}, {"char": "و", "name": "وَاو"},
    {"char": "ي", "name": "يَاء"},
  ];
  int index = 0;

  @override
  void initState() {
    super.initState();
    VoiceHelper.speak(letters[index]["name"]!);
  }

  void _nextLetter() {
    if (index < letters.length - 1) {
      setState(() => index++);
      VoiceHelper.speak(letters[index]["name"]!);
    } else {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (_) => const Directionality(textDirection: TextDirection.rtl, child: FatihaScreen())),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF3E5F5),
      appBar: AppBar(title: const Text("الحروف الهجائية"), backgroundColor: Colors.purple, foregroundColor: Colors.white),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            GestureDetector(
              onTap: () => VoiceHelper.speak(letters[index]["name"]!),
              child: Container(
                width: 220,
                height: 220,
                decoration: BoxDecoration(color: Colors.purple, borderRadius: BorderRadius.circular(35)),
                child: Center(
                  child: Text(letters[index]["char"]!, style: const TextStyle(fontSize: 110, fontWeight: FontWeight.bold, color: Colors.white)),
                ),
              ),
            ),
            const SizedBox(height: 40),
            ElevatedButton.icon(
              onPressed: _nextLetter,
              icon: const Icon(Icons.arrow_forward, size: 30),
              label: Text(index == letters.length - 1 ? "انتقل للقرآن الكريم" : "الحرف التالي", style: const TextStyle(fontSize: 22)),
              style: ElevatedButton.styleFrom(backgroundColor: Colors.teal, foregroundColor: Colors.white, padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 15)),
            ),
          ],
        ),
      ),
    );
  }
}

class FatihaScreen extends StatefulWidget {
  const FatihaScreen({super.key});

  @override
  State<FatihaScreen> createState() => _FatihaScreenState();
}

class _FatihaScreenState extends State<FatihaScreen> {
  final List<List<String>> verses = [
    ["بِسْمِ", "اللَّهِ", "الرَّحْمَٰنِ", "الرَّحِيمِ"],
    ["الْحَمْدُ", "لِلَّهِ", "رَبِّ", "الْعَالَمِينَ"],
    ["الرَّحْمَٰنِ", "الرَّحِيمِ"],
    ["مَالِكِ", "يَوْمِ", "الدِّينِ"],
    ["إِيَّاكَ", "نَعْبُدُ", "وَإِيَّاكَ", "نَسْتَعِينُ"],
    ["اهْدِنَا", "الصِّرَاطَ", "الْمُسْتَقِيمَ"],
    ["صِرَاطَ", "الَّذِينَ", "أَنْعَمْتَ", "عَلَيْهِمْ", "غَيْرِ", "الْمَغْضُوبِ", "عَلَيْهِمْ", "وَلَا", "الضَّالِّينَ"],
  ];

  int verseIndex = 0;
  Set<int> tappedWords = {};

  void _onWordTap(int wordIdx, String word) {
    VoiceHelper.speak(word);
    setState(() => tappedWords.add(wordIdx));
  }

  void _nextVerse() {
    if (verseIndex < verses.length - 1) {
      setState(() {
        verseIndex++;
        tappedWords.clear();
      });
    } else {
      VoiceHelper.speak("ما شاء الله! أتممت سورة الفاتحة، هيا نلعب!");
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (_) => const Directionality(textDirection: TextDirection.rtl, child: BalloonGameScreen())),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final currentWords = verses[verseIndex];
    final allTapped = tappedWords.length == currentWords.length;

    return Scaffold(
      backgroundColor: const Color(0xFFE8F5E9),
      appBar: AppBar(title: Text("سورة الفاتحة - آية ${verseIndex + 1}"), backgroundColor: Colors.green, foregroundColor: Colors.white),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text("اضغط على كل كلمة لتسمعها وتضيء باللون الأخضر", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold), textAlign: TextAlign.center),
            const SizedBox(height: 30),
            Wrap(
              spacing: 12,
              runSpacing: 15,
              alignment: WrapAlignment.center,
              children: List.generate(currentWords.length, (i) {
                final isTapped = tappedWords.contains(i);
                return GestureDetector(
                  onTap: () => _onWordTap(i, currentWords[i]),
                  child: Container(
                    padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 15),
                    decoration: BoxDecoration(
                      color: isTapped ? Colors.green : Colors.white,
                      borderRadius: BorderRadius.circular(18),
                      border: Border.all(color: Colors.green, width: 2),
                    ),
                    child: Text(
                      currentWords[i],
                      style: TextStyle(fontSize: 32, fontWeight: FontWeight.bold, color: isTapped ? Colors.white : Colors.black87),
                    ),
                  ),
                );
              }),
            ),
            const SizedBox(height: 40),
            if (allTapped)
              ElevatedButton.icon(
                onPressed: _nextVerse,
                icon: const Icon(Icons.check_circle, size: 28),
                label: Text(verseIndex == verses.length - 1 ? "انطلق للألعاب" : "الآية التالية", style: const TextStyle(fontSize: 22)),
                style: ElevatedButton.styleFrom(backgroundColor: Colors.orange, foregroundColor: Colors.white, padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 15)),
              ),
          ],
        ),
      ),
    );
  }
}

class BrainFocusScreen extends StatefulWidget {
  const BrainFocusScreen({super.key});

  @override
  State<BrainFocusScreen> createState() => _BrainFocusScreenState();
}

class _BrainFocusScreenState extends State<BrainFocusScreen> {
  final List<Map<String, dynamic>> challenges = [
    {
      "question": "أين اللون الأحمر؟",
      "target": "أحمر",
      "options": [
        {"name": "أحمر", "color": Colors.red, "icon": Icons.circle},
        {"name": "أزرق", "color": Colors.blue, "icon": Icons.circle},
        {"name": "أبيض", "color": Colors.white, "icon": Icons.circle},
        {"name": "أصفر", "color": Colors.amber, "icon": Icons.circle},
      ]
    },
    {
      "question": "أين السيارة؟",
      "target": "سيارة",
      "options": [
        {"name": "بيت", "color": Colors.teal, "icon": Icons.home_rounded},
        {"name": "سيارة", "color": Colors.redAccent, "icon": Icons.directions_car_rounded},
        {"name": "طائرة", "color": Colors.blueAccent, "icon": Icons.flight_rounded},
        {"name": "شجرة", "color": Colors.green, "icon": Icons.park_rounded},
      ]
    },
    {
      "question": "أين البيت؟",
      "target": "بيت",
      "options": [
        {"name": "شمس", "color": Colors.orange, "icon": Icons.wb_sunny_rounded},
        {"name": "نجمة", "color": Colors.purple, "icon": Icons.star_rounded},
        {"name": "بيت", "color": Colors.brown, "icon": Icons.home_rounded},
        {"name": "قلب", "color": Colors.pink, "icon": Icons.favorite_rounded},
      ]
    },
  ];

  int qIndex = 0;

  @override
  void initState() {
    super.initState();
    VoiceHelper.speak(challenges[qIndex]["question"]);
  }

  void _checkAnswer(String selected) {
    if (selected == challenges[qIndex]["target"]) {
      VoiceHelper.speak("أحسنت يا بطل!");
      if (qIndex < challenges.length - 1) {
        setState(() => qIndex++);
        Future.delayed(const Duration(seconds: 2), () => VoiceHelper.speak(challenges[qIndex]["question"]));
      } else {
        Future.delayed(const Duration(seconds: 2), () {
          if (mounted) {
            Navigator.pushReplacement(
              context,
              MaterialPageRoute(builder: (_) => const Directionality(textDirection: TextDirection.rtl, child: BalloonGameScreen())),
            );
          }
        });
      }
    } else {
      VoiceHelper.speak("حاول مرة أخرى");
    }
  }

  @override
  Widget build(BuildContext context) {
    final current = challenges[qIndex];
    return Scaffold(
      backgroundColor: const Color(0xFFFCE4EC),
      appBar: AppBar(title: const Text("اختبار الذكاء والتركيز"), backgroundColor: Colors.pink, foregroundColor: Colors.white),
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          GestureDetector(
            onTap: () => VoiceHelper.speak(current["question"]),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Icon(Icons.volume_up, size: 35, color: Colors.pink),
                const SizedBox(width: 10),
                Text(current["question"], style: const TextStyle(fontSize: 28, fontWeight: FontWeight.bold)),
              ],
            ),
          ),
          const SizedBox(height: 30),
          GridView.count(
            shrinkWrap: true,
            crossAxisCount: 2,
            padding: const EdgeInsets.all(20),
            crossAxisSpacing: 20,
            mainAxisSpacing: 20,
            children: (current["options"] as List).map((opt) {
              return GestureDetector(
                onTap: () => _checkAnswer(opt["name"]),
                child: Container(
                  decoration: BoxDecoration(
                    color: Colors.grey.shade200,
                    borderRadius: BorderRadius.circular(25),
                    border: Border.all(color: Colors.pink.shade200, width: 3),
                  ),
                  child: Icon(opt["icon"], size: 100, color: opt["color"]),
                ),
              );
            }).toList(),
          ),
        ],
      ),
    );
  }
}

class BalloonGameScreen extends StatefulWidget {
  const BalloonGameScreen({super.key});

  @override
  State<BalloonGameScreen> createState() => _BalloonGameScreenState();
}

class _BalloonGameScreenState extends State<BalloonGameScreen> {
  int score = 0;
  int secondsLeft = 180;
  Timer? _timer;
  final Random _random = Random();
  Color balloonColor = Colors.red;

  @override
  void initState() {
    super.initState();
    VoiceHelper.speak("وقت اللعب! فرقع البالونات");
    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (secondsLeft > 0) {
        setState(() => secondsLeft--);
      } else {
        timer.cancel();
        VoiceHelper.speak("انتهى وقت اللعب! أحسنت اليوم يا بطل");
      }
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  void _popBalloon() {
    if (secondsLeft == 0) return;
    setState(() {
      score++;
      balloonColor = Colors.primaries[_random.nextInt(Colors.primaries.length)];
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFE3F2FD),
      appBar: AppBar(title: const Text("لعبة البالونات"), backgroundColor: Colors.blue, foregroundColor: Colors.white),
      body: Center(
        child: secondsLeft == 0
            ? Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Icon(Icons.emoji_events, size: 120, color: Colors.amber),
                  const Text("انتهت المهمة بنجاح!", style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold)),
                  Text("نقاطك: $score", style: const TextStyle(fontSize: 24, color: Colors.blue)),
                ],
              )
            : Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text("الوقت المتبقي: $secondsLeft ثانية", style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: Colors.red)),
                  const SizedBox(height: 10),
                  Text("النقاط: $score", style: const TextStyle(fontSize: 26, fontWeight: FontWeight.bold)),
                  const SizedBox(height: 40),
                  GestureDetector(
                    onTap: _popBalloon,
                    child: Icon(Icons.circle, size: 160, color: balloonColor),
                  ),
                  const SizedBox(height: 20),
                  const Text("اضغط على البالون بسرعة!", style: TextStyle(fontSize: 20)),
                ],
              ),
      ),
    );
  }
}
