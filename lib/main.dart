import 'dart:async';
import 'dart:math';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_tts/flutter_tts.dart';

void main() => runApp(const MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(useMaterial3: true, fontFamily: 'sans-serif'),
      home: const Directionality(textDirection: TextDirection.rtl, child: SplashScreen()),
    );
  }
}

class VoiceHelper {
  static final FlutterTts _tts = FlutterTts();
  static bool _ready = false;

  static Future<void> speak(String text) async {
    if (!_ready) {
      await _tts.setLanguage("ar-SA");
      await _tts.setSpeechRate(0.45);
      await _tts.setPitch(1.15);
      _ready = true;
    }
    await _tts.stop();
    await _tts.speak(text);
  }

  static void click() => SystemSound.play(SystemSoundType.click);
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
    VoiceHelper.speak("بِسْمِ اللَّهِ الرَّحْمَٰنِ الرَّحِيمِ، أَهْلاً بِكُمْ فِي عَالَمِ الْبَرَاعِم");
    Timer(const Duration(seconds: 4), () {
      if (mounted) {
        Navigator.pushReplacement(context, MaterialPageRoute(builder: (_) => const Directionality(textDirection: TextDirection.rtl, child: MainMenu())));
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(colors: [Color(0xFFFFF3E0), Color(0xFFE0F7FA), Color(0xFFF3E5F5)], begin: Alignment.topLeft, end: Alignment.bottomRight),
        ),
        child: const Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text("🌟 🎈 🌈", style: TextStyle(fontSize: 55)),
              SizedBox(height: 20),
              Text("بِسْمِ اللَّهِ الرَّحْمَٰنِ الرَّحِيمِ", style: TextStyle(fontSize: 30, fontWeight: FontWeight.bold, color: Colors.teal), textAlign: TextAlign.center),
              SizedBox(height: 15),
              Text("عالم البراعم الصغار", style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: Colors.deepOrange)),
            ],
          ),
        ),
      ),
    );
  }
}

class MainMenu extends StatelessWidget {
  const MainMenu({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(colors: [Color(0xFF4DD0E1), Color(0xFFFFF9C4)], begin: Alignment.topCenter, end: Alignment.bottomCenter),
        ),
        child: SafeArea(
          child: Column(
            children: [
              const Padding(
                padding: EdgeInsets.all(14.0),
                child: Text("🎈 اختر مغامرتك اليوم 🎈", style: TextStyle(fontSize: 25, fontWeight: FontWeight.bold, color: Colors.white, shadows: [Shadow(color: Colors.black26, blurRadius: 6, offset: Offset(2, 2))])),
              ),
              Expanded(
                child: GridView.count(
                  crossAxisCount: 2,
                  padding: const EdgeInsets.all(14),
                  crossAxisSpacing: 14,
                  mainAxisSpacing: 14,
                  children: [
                    _card(context, "صديقي الذكي", "🤖", [Colors.teal, Colors.cyan.shade700], const SmartFriendScreen()),
                    _card(context, "الأرقام الناطقة", "🔢", [Colors.orange, Colors.deepOrange], const NumbersScreen()),
                    _card(context, "الحروف المرحة", "🔤", [Colors.purple, Colors.deepPurple], const LettersScreen()),
                    _card(context, "سورة الفاتحة", "📖", [Colors.green, Colors.teal], const FatihaScreen()),
                    _card(context, "تحدي الألوان", "🎨", [Colors.pink, Colors.redAccent], const ColorsGameScreen()),
                    _card(context, "صيد المضحكين", "🤡", [Colors.blue, Colors.indigo], const FunnyGameScreen()),
                    _card(context, "أصوات الحيوانات", "🐮", [Colors.brown, Colors.amber.shade800], const AnimalsGameScreen()),
                    _card(context, "فرقعة البالونات", "🎈", [Colors.red, Colors.pinkAccent], const BalloonsPopScreen()),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _card(BuildContext ctx, String title, String emoji, List<Color> cols, Widget page) {
    return InkWell(
      onTap: () {
        VoiceHelper.speak(title);
        Navigator.push(ctx, MaterialPageRoute(builder: (_) => Directionality(textDirection: TextDirection.rtl, child: page)));
      },
      child: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(colors: cols, begin: Alignment.topLeft, end: Alignment.bottomRight),
          borderRadius: BorderRadius.circular(28),
          boxShadow: const [BoxShadow(color: Colors.black26, blurRadius: 8, offset: Offset(0, 5))],
          border: Border.all(color: Colors.white, width: 3),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(emoji, style: const TextStyle(fontSize: 50)),
            const SizedBox(height: 8),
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
  int num = 1;
  bool busy = false;

  @override
  void initState() {
    super.initState();
    VoiceHelper.speak("١");
  }

  void _onTapNumber() async {
    if (busy) return;
    setState(() => busy = true);
    await VoiceHelper.speak("$num");
    await Future.delayed(const Duration(milliseconds: 850));
    if (!mounted) return;
    if (num >= 20) {
      await VoiceHelper.speak("أَحْسَنْتَ يَا بَطَل! لَقَدْ أَتْمَمْتَ الْأَرْقَام!");
      await Future.delayed(const Duration(seconds: 2));
      if (mounted) Navigator.pop(context);
      return;
    }
    setState(() {
      num++;
      busy = false;
    });
    VoiceHelper.speak("$num");
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("🔢 الأرقام ($num / 20)"), backgroundColor: Colors.orange, foregroundColor: Colors.white),
      body: Container(
        decoration: const BoxDecoration(gradient: LinearGradient(colors: [Color(0xFFFFF3E0), Color(0xFFFFE0B2)], begin: Alignment.topCenter, end: Alignment.bottomCenter)),
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Text("المس الرقم لتسمعه وتنتقل للتالي!", style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: Colors.brown)),
              const SizedBox(height: 30),
              GestureDetector(
                onTap: _onTapNumber,
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 200),
                  width: busy ? 210 : 240,
                  height: busy ? 210 : 240,
                  decoration: BoxDecoration(
                    gradient: const LinearGradient(colors: [Colors.orange, Colors.deepOrange]),
                    shape: BoxShape.circle,
                    border: Border.all(color: Colors.white, width: 6),
                    boxShadow: const [BoxShadow(color: Colors.black26, blurRadius: 12, offset: Offset(0, 6))],
                  ),
                  child: Center(child: Text("$num", style: const TextStyle(fontSize: 95, fontWeight: FontWeight.bold, color: Colors.white))),
                ),
              ),
              const SizedBox(height: 30),
              IconButton(icon: const Icon(Icons.volume_up_rounded, size: 50, color: Colors.deepOrange), onPressed: () => VoiceHelper.speak("$num")),
            ],
          ),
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
  final letters = [
    {"c": "أ", "n": "أَلِف", "e": "🦁 أَسَد"}, {"c": "ب", "n": "بَاء", "e": "🦆 بَطَّة"},
    {"c": "ت", "n": "تَاء", "e": "🍎 تُفَّاح"}, {"c": "ث", "n": "ثَاء", "e": "🦊 ثَعْلَب"},
    {"c": "ج", "n": "جِيم", "e": "🐪 جَمَل"}, {"c": "ح", "n": "حَاء", "e": "🐴 حِصَان"},
    {"c": "خ", "n": "خَاء", "e": "🐑 خَرُوف"}, {"c": "د", "n": "دَال", "e": "🐻 دُب"},
    {"c": "ذ", "n": "ذَال", "e": "🌽 ذُرَة"}, {"c": "ر", "n": "رَاء", "e": "🪶 رِيشَة"},
    {"c": "ز", "n": "زَاي", "e": "🦒 زَرَافَة"}, {"c": "س", "n": "سِين", "e": "🐟 سَمَكَة"},
    {"c": "ش", "n": "شِين", "e": "☀️ شَمْس"}, {"c": "ص", "n": "صَاد", "e": "🦅 صَقْر"},
    {"c": "ض", "n": "ضَاد", "e": "🐸 ضِفْدَع"}, {"c": "ط", "n": "طَاء", "e": "✈️ طَائِرَة"},
    {"c": "ظ", "n": "ظَاء", "e": "✉️ ظَرْف"}, {"c": "ع", "n": "عَيْن", "e": "🍇 عِنَب"},
    {"c": "غ", "n": "غَيْن", "e": "🦌 غَزَال"}, {"c": "ف", "n": "فَاء", "e": "🐘 فِيل"},
    {"c": "ق", "n": "قَاف", "e": "🌙 قَمَر"}, {"c": "ك", "n": "كَاف", "e": "⚽ كُرَة"},
    {"c": "ل", "n": "لَام", "e": "🍋 لَيْمُون"}, {"c": "م", "n": "مِيم", "e": "🍌 مَوْز"},
    {"c": "ن", "n": "نُون", "e": "🐝 نَحْلَة"}, {"c": "هـ", "n": "هَاء", "e": "🎁 هَدِيَّة"},
    {"c": "و", "n": "وَاو", "e": "🌹 وَرْدَة"}, {"c": "ي", "n": "يَاء", "e": "✋ يَد"},
  ];
  int idx = 0;
  bool busy = false;

  @override
  void initState() {
    super.initState();
    _sayCurrent();
  }

  void _sayCurrent() {
    VoiceHelper.speak("${letters[idx]['n']}.. ${letters[idx]['e']!.substring(2)}");
  }

  void _onTapLetter() async {
    if (busy) return;
    setState(() => busy = true);
    _sayCurrent();
    await Future.delayed(const Duration(milliseconds: 1300));
    if (!mounted) return;
    if (idx >= letters.length - 1) {
      await VoiceHelper.speak("مُمْتَاز يَا بَطَل! لَقَدْ أَتْمَمْتَ جَمِيعَ الْحُرُوف!");
      await Future.delayed(const Duration(seconds: 2));
      if (mounted) Navigator.pop(context);
      return;
    }
    setState(() {
      idx++;
      busy = false;
    });
    _sayCurrent();
  }

  @override
  Widget build(BuildContext context) {
    final cur = letters[idx];
    return Scaffold(
      appBar: AppBar(title: Text("🔤 الحروف (${idx + 1} / 28)"), backgroundColor: Colors.purple, foregroundColor: Colors.white),
      body: Container(
        decoration: const BoxDecoration(gradient: LinearGradient(colors: [Color(0xFFF3E5F5), Color(0xFFE1BEE7)], begin: Alignment.topCenter, end: Alignment.bottomCenter)),
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Text("المس الحرف لتسمعه وتنتقل للحرف التالي!", style: TextStyle(fontSize: 19, fontWeight: FontWeight.bold, color: Colors.purple)),
              const SizedBox(height: 25),
              GestureDetector(
                onTap: _onTapLetter,
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 200),
                  width: busy ? 230 : 260,
                  height: busy ? 250 : 280,
                  decoration: BoxDecoration(
                    gradient: const LinearGradient(colors: [Colors.purple, Colors.deepPurple]),
                    borderRadius: BorderRadius.circular(40),
                    border: Border.all(color: Colors.white, width: 6),
                    boxShadow: const [BoxShadow(color: Colors.black26, blurRadius: 12, offset: Offset(0, 6))],
                  ),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(cur["c"]!, style: const TextStyle(fontSize: 105, fontWeight: FontWeight.bold, color: Colors.white)),
                      Text(cur["e"]!, style: const TextStyle(fontSize: 32, fontWeight: FontWeight.bold, color: Colors.amberAccent)),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 25),
              IconButton(icon: const Icon(Icons.volume_up_rounded, size: 50, color: Colors.purple), onPressed: _sayCurrent),
            ],
          ),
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
  final verses = [
    ["بِسْمِ", "اللَّهِ", "الرَّحْمَٰنِ", "الرَّحِيمِ"],
    ["الْحَمْدُ", "لِلَّهِ", "رَبِّ", "الْعَالَمِينَ"],
    ["الرَّحْمَٰنِ", "الرَّحِيمِ"],
    ["مَالِكِ", "يَوْمِ", "الدِّينِ"],
    ["إِيَّاكَ", "نَعْبُدُ", "وَإِيَّاكَ", "نَسْتَعِينُ"],
    ["اهْدِنَا", "الصِّرَاطَ", "الْمُسْتَقِيمَ"],
    ["صِرَاطَ", "الَّذِينَ", "أَنْعَمْتَ", "عَلَيْهِمْ", "غَيْرِ", "الْمَغْضُوبِ", "عَلَيْهِمْ", "وَلَا", "الضَّالِّينَ"],
  ];
  int vIdx = 0;
  int nextWordIndex = 0;
  int? wrongIndex;

  void _tapWord(int i) async {
    if (i == nextWordIndex) {
      VoiceHelper.speak(verses[vIdx][i]);
      setState(() {
        nextWordIndex++;
        wrongIndex = null;
      });
      if (nextWordIndex == verses[vIdx].length) {
        await Future.delayed(const Duration(seconds: 1));
        if (!mounted) return;
        if (vIdx >= verses.length - 1) {
          await VoiceHelper.speak("مَا شَاءَ اللَّه! أَحْسَنْتَ يَا بَطَل، أَتْمَمْتَ سُورَةَ الْفَاتِحَةِ بِإِتْقَان!");
          await Future.delayed(const Duration(seconds: 2));
          if (mounted) Navigator.pop(context);
          return;
        }
        await VoiceHelper.speak("أَحْسَنْت!");
        await Future.delayed(const Duration(milliseconds: 900));
        if (!mounted) return;
        setState(() {
          vIdx++;
          nextWordIndex = 0;
          wrongIndex = null;
        });
      }
    } else if (i > nextWordIndex) {
      setState(() => wrongIndex = i);
      VoiceHelper.speak("اِنْتَبِهْ لِلتَّرْتِيبِ يَا بَطَل! اَلْكَلِمَةُ التَّالِيَةُ هِيَ: ${verses[vIdx][nextWordIndex]}");
    } else {
      VoiceHelper.speak(verses[vIdx][i]);
    }
  }

  @override
  Widget build(BuildContext context) {
    final words = verses[vIdx];
    return Scaffold(
      appBar: AppBar(title: Text("📖 سورة الفاتحة (${vIdx + 1}/7)"), backgroundColor: Colors.green, foregroundColor: Colors.white),
      body: Container(
        decoration: const BoxDecoration(gradient: LinearGradient(colors: [Color(0xFFE8F5E9), Color(0xFFC8E6C9)], begin: Alignment.topCenter, end: Alignment.bottomCenter)),
        child: Center(
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Text("المس الكلمات بالترتيب الصحيح!", style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: Colors.teal)),
                const SizedBox(height: 30),
                Wrap(
                  spacing: 12,
                  runSpacing: 15,
                  alignment: WrapAlignment.center,
                  children: List.generate(words.length, (i) {
                    final done = i < nextWordIndex;
                    final isWrong = wrongIndex == i;
                    return GestureDetector(
                      onTap: () => _tapWord(i),
                      child: AnimatedContainer(
                        duration: const Duration(milliseconds: 250),
                        padding: const EdgeInsets.symmetric(horizontal: 22, vertical: 16),
                        decoration: BoxDecoration(
                          color: done ? Colors.green : (isWrong ? Colors.red.shade100 : Colors.white),
                          borderRadius: BorderRadius.circular(22),
                          border: Border.all(color: isWrong ? Colors.red : Colors.green, width: 3),
                          boxShadow: const [BoxShadow(color: Colors.black12, blurRadius: 6, offset: Offset(0, 4))],
                        ),
                        child: Text(words[i], style: TextStyle(fontSize: 32, fontWeight: FontWeight.bold, color: done ? Colors.white : Colors.black87)),
                      ),
                    );
                  }),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class ColorsGameScreen extends StatefulWidget {
  const ColorsGameScreen({super.key});
  @override
  State<ColorsGameScreen> createState() => _ColorsGameScreenState();
}

class _ColorsGameScreenState extends State<ColorsGameScreen> {
  List<Map<String, dynamic>> palette = [
    {"name": "الأحمر", "color": Colors.red}, {"name": "الأزرق", "color": Colors.blue},
    {"name": "الأصفر", "color": Colors.amber}, {"name": "الأخضر", "color": Colors.green},
    {"name": "البرتقالي", "color": Colors.deepOrange}, {"name": "البنفسجي", "color": Colors.purple},
    {"name": "الوردي", "color": Colors.pinkAccent}, {"name": "البني", "color": Colors.brown},
    {"name": "الأسود", "color": Colors.black87},
  ];
  late Map<String, dynamic> target;
  final Random _rng = Random();
  int correctCount = 0;

  @override
  void initState() {
    super.initState();
    palette.shuffle(_rng);
    target = palette[_rng.nextInt(palette.length)];
    VoiceHelper.speak("أَيْنَ اللَّوْنُ ${target['name']}؟");
  }

  void _onPick(Map<String, dynamic> picked) async {
    if (picked["name"] == target["name"]) {
      correctCount++;
      if (correctCount >= 8) {
        await VoiceHelper.speak("أَحْسَنْتَ يَا بَطَل! أَنْتَ عَبْقَرِيُّ الْأَلْوَان!");
        await Future.delayed(const Duration(seconds: 2));
        if (mounted) Navigator.pop(context);
        return;
      }
      palette.shuffle(_rng);
      Map<String, dynamic> nextTarget;
      do {
        nextTarget = palette[_rng.nextInt(palette.length)];
      } while (nextTarget["name"] == target["name"]);
      setState(() => target = nextTarget);
      await VoiceHelper.speak("أَحْسَنْت! وَأَيْنَ اللَّوْنُ ${target['name']}؟");
    } else {
      await VoiceHelper.speak("لِلْأَسَف، هَذَا اللَّوْنُ ${picked['name']}. حَاوِلْ مَرَّةً أُخْرَى.. أَيْنَ اللَّوْنُ ${target['name']}؟");
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("🎨 تحدي الألوان ($correctCount / 8)"), backgroundColor: Colors.pink, foregroundColor: Colors.white),
      body: Container(
        decoration: const BoxDecoration(gradient: LinearGradient(colors: [Color(0xFFFCE4EC), Color(0xFFFFF8E1)], begin: Alignment.topCenter, end: Alignment.bottomCenter)),
        child: Column(
          children: [
            const SizedBox(height: 15),
            GestureDetector(
              onTap: () => VoiceHelper.speak("أَيْنَ اللَّوْنُ ${target['name']}؟"),
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
                decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(25), boxShadow: const [BoxShadow(color: Colors.black12, blurRadius: 8)]),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const Icon(Icons.volume_up, color: Colors.pink, size: 32),
                    const SizedBox(width: 10),
                    Text("أين اللون ${target['name']}؟", style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: Colors.pink)),
                  ],
                ),
              ),
            ),
            Expanded(
              child: GridView.builder(
                padding: const EdgeInsets.all(18),
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(crossAxisCount: 3, crossAxisSpacing: 14, mainAxisSpacing: 14),
                itemCount: palette.length,
                itemBuilder: (ctx, i) {
                  final item = palette[i];
                  return GestureDetector(
                    onTap: () => _onPick(item),
                    child: Container(
                      decoration: BoxDecoration(color: item["color"], borderRadius: BorderRadius.circular(24), border: Border.all(color: Colors.white, width: 4), boxShadow: const [BoxShadow(color: Colors.black26, blurRadius: 6, offset: Offset(0, 4))]),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class FunnyGameScreen extends StatefulWidget {
  const FunnyGameScreen({super.key});
  @override
  State<FunnyGameScreen> createState() => _FunnyGameScreenState();
}

class _FunnyGameScreenState extends State<FunnyGameScreen> {
  final faces = ["🤡", "😜", "🐵", "🐸", "🦖", "🐙", "🤖", "👻"];
  final laughs = ["هَاهَاهَا أَمْسَكْتَنِي!", "يَا سَلَام، أَنْتَ سَرِيع!", "أُوه، لَقَدْ هَرَبْت!", "بَطَل! هَاهَاهَا!"];
  int score = 0;
  double topPos = 150, leftPos = 120;
  String currentFace = "🤡";
  final Random _rng = Random();

  @override
  void initState() {
    super.initState();
    VoiceHelper.speak("هَيَّا أَمْسِكِ الْمُهَرِّجَ الْمُضْحِك!");
  }

  void _catchMonster(BoxConstraints box) async {
    setState(() {
      score++;
      currentFace = faces[_rng.nextInt(faces.length)];
      topPos = _rng.nextDouble() * (box.maxHeight - 140);
      leftPos = _rng.nextDouble() * (box.maxWidth - 120);
    });
    if (score >= 10) {
      await VoiceHelper.speak("أَحْسَنْتَ يَا بَطَل! أَمْسَكْتَ بِهِمْ جَمِيعاً! هَاهَاهَا!");
      await Future.delayed(const Duration(seconds: 2));
      if (mounted) Navigator.pop(context);
      return;
    }
    VoiceHelper.speak(laughs[_rng.nextInt(laughs.length)]);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("🤡 صيد المضحكين ($score / 10)"), backgroundColor: Colors.indigo, foregroundColor: Colors.white),
      body: Container(
        decoration: const BoxDecoration(gradient: LinearGradient(colors: [Color(0xFFE3F2FD), Color(0xFFBBDEFB)], begin: Alignment.topCenter, end: Alignment.bottomCenter)),
        child: LayoutBuilder(
          builder: (context, constraints) => Stack(
            children: [
              const Align(alignment: Alignment.topCenter, child: Padding(padding: EdgeInsets.all(12.0), child: Text("أمسك 10 وجوه مضحكة لتفوز!", style: TextStyle(fontSize: 19, fontWeight: FontWeight.bold, color: Colors.indigo)))),
              AnimatedPositioned(
                duration: const Duration(milliseconds: 350),
                curve: Curves.elasticOut,
                top: topPos,
                left: leftPos,
                child: GestureDetector(
                  onTap: () => _catchMonster(constraints),
                  child: Container(
                    width: 110, height: 110,
                    decoration: BoxDecoration(color: Colors.amberAccent, shape: BoxShape.circle, border: Border.all(color: Colors.white, width: 4), boxShadow: const [BoxShadow(color: Colors.black26, blurRadius: 10, offset: Offset(0, 5))]),
                    child: Center(child: Text(currentFace, style: const TextStyle(fontSize: 65))),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class AnimalsGameScreen extends StatefulWidget {
  const AnimalsGameScreen({super.key});
  @override
  State<AnimalsGameScreen> createState() => _AnimalsGameScreenState();
}

class _AnimalsGameScreenState extends State<AnimalsGameScreen> {
  final animals = [
    {"e": "🐮", "n": "البقرة", "s": "مُوووو! أَنَا الْبَقَرَةُ أُعْطِيكُمُ الْحَلِيبَ اللَّذِيذ!"},
    {"e": "🐑", "n": "الخروف", "s": "مَاءْ مَاءْ! أَنَا الْخَرُوفُ الصَّغِيرُ! هَاهَاهَا!"},
    {"e": "🦁", "n": "الأسد", "s": "زَئِير! أَنَا الْأَسَدُ مَلِكُ الْغَابَةِ الشُّجَاع!"},
    {"e": "🐸", "n": "الضفدع", "s": "نَقِيق نَقِيق! أَنَا الضِّفْدَعُ أَقْفِزُ فِي الْمَاء!"},
    {"e": "🐱", "n": "القطة", "s": "مِيَاوْ مِيَاوْ! أَنَا الْقِطَّةُ اللَّطِيفَة!"},
    {"e": "🐓", "n": "الديك", "s": "كُوكُوكُوكُو! اِسْتَيْقِظُوا يَا أَطْفَال!"},
  ];
  int tapped = -1;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("🐮 أصوات الحيوانات المرحة"), backgroundColor: Colors.brown, foregroundColor: Colors.white),
      body: Container(
        decoration: const BoxDecoration(gradient: LinearGradient(colors: [Color(0xFFFFF8E1), Color(0xFFD7CCC8)], begin: Alignment.topCenter, end: Alignment.bottomCenter)),
        child: GridView.builder(
          padding: const EdgeInsets.all(16),
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(crossAxisCount: 2, crossAxisSpacing: 16, mainAxisSpacing: 16),
          itemCount: animals.length,
          itemBuilder: (ctx, i) {
            final a = animals[i];
            return GestureDetector(
              onTap: () {
                setState(() => tapped = i);
                VoiceHelper.speak(a["s"]!);
              },
              child: AnimatedScale(
                scale: tapped == i ? 1.1 : 1.0,
                duration: const Duration(milliseconds: 200),
                child: Container(
                  decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(28), border: Border.all(color: Colors.brown, width: 3), boxShadow: const [BoxShadow(color: Colors.black12, blurRadius: 8)]),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(a["e"]!, style: const TextStyle(fontSize: 65)),
                      Text(a["n"]!, style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: Colors.brown)),
                    ],
                  ),
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}

class BalloonsPopScreen extends StatefulWidget {
  const BalloonsPopScreen({super.key});
  @override
  State<BalloonsPopScreen> createState() => _BalloonsPopScreenState();
}

class _BalloonsPopScreenState extends State<BalloonsPopScreen> {
  List<bool> popped = List.filled(12, false);
  final colors = [Colors.red, Colors.blue, Colors.green, Colors.orange, Colors.purple, Colors.pink, Colors.teal, Colors.amber, Colors.indigo, Colors.cyan, Colors.deepOrange, Colors.lime];

  void _pop(int i) async {
    if (popped[i]) return;
    VoiceHelper.click();
    setState(() => popped[i] = true);
    if (popped.every((e) => e)) {
      await VoiceHelper.speak("بُوم! أَحْسَنْتَ يَا بَطَل، فَرْقَعْتَ كُلَّ الْبَالُونَات!");
      await Future.delayed(const Duration(seconds: 2));
      if (mounted) Navigator.pop(context);
    } else {
      VoiceHelper.speak("بُوم!");
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("🎈 فرقعة البالونات"), backgroundColor: Colors.redAccent, foregroundColor: Colors.white),
      body: Container(
        decoration: const BoxDecoration(gradient: LinearGradient(colors: [Color(0xFFE1F5FE), Color(0xFFB3E5FC)], begin: Alignment.topCenter, end: Alignment.bottomCenter)),
        child: GridView.builder(
          padding: const EdgeInsets.all(18),
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(crossAxisCount: 3, crossAxisSpacing: 14, mainAxisSpacing: 14),
          itemCount: 12,
          itemBuilder: (ctx, i) {
            return GestureDetector(
              onTap: () => _pop(i),
              child: Center(
                child: popped[i]
                    ? const Text("💥", style: TextStyle(fontSize: 55))
                    : Icon(Icons.circle, size: 95, color: colors[i]),
              ),
            );
          },
        ),
      ),
    );
  }
}
class SmartFriendScreen extends StatefulWidget {
  const SmartFriendScreen({super.key});
  @override
  State<SmartFriendScreen> createState() => _SmartFriendScreenState();
}

class _SmartFriendScreenState extends State<SmartFriendScreen> {
  int step = 0;
  String childName = "";
  String childAge = "";
  String favPlay = "كرة القدم";
  String favRead = "القرآن الكريم";

  double ballTop = 80, ballLeft = 120;
  int goals = 0;
  double carX = 0;
  int blocksCount = 1;
  List<Offset?> points = [];
  Color brushColor = Colors.red;
  int quranWordIdx = 0;
  int storyIdx = 0;
  int miniNum = 1;
  int miniLetterIdx = 0;

  final arabicChars = ["أ","ب","ت","ث","ج","ح","خ","د","ذ","ر","ز","س","ش","ص","ض","ط","ظ","ع","غ","ف","ق","ك","ل","م","ن","هـ","و","ي","ة","ى"," "];
  final Random _rng = Random();

  @override
  void initState() {
    super.initState();
    VoiceHelper.speak("أَهْلاً يَا صَدِيقِي! اُكْتُبِ اسْمَكَ بِالْحُرُوفِ الْجَمِيلَة!");
  }

  void _kickBall(BoxConstraints box) {
    VoiceHelper.click();
    setState(() {
      goals++;
      ballTop = _rng.nextDouble() * (box.maxHeight - 100);
      ballLeft = _rng.nextDouble() * (box.maxWidth - 90);
    });
    VoiceHelper.speak(goals % 3 == 0 ? "جُوووول! هَدَفٌ رَائِع يَا $childName! هَاهَاهَا!" : "شُوتَة قَوِيَّة! يَا سَلَام!");
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("🤖 صديقي الذكي"), backgroundColor: Colors.teal, foregroundColor: Colors.white),
      body: Container(
        decoration: const BoxDecoration(gradient: LinearGradient(colors: [Color(0xFFE0F7FA), Color(0xFFFFFDE7)], begin: Alignment.topCenter, end: Alignment.bottomCenter)),
        child: SafeArea(child: _buildStep()),
      ),
    );
  }

  Widget _buildStep() {
    if (step == 0) {
      return Column(
        children: [
          const SizedBox(height: 12),
          const Text("ما هو اسمك يا بطل؟", style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: Colors.teal)),
          const SizedBox(height: 10),
          Container(
            margin: const EdgeInsets.symmetric(horizontal: 20),
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
            decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(20), border: Border.all(color: Colors.teal, width: 3)),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Expanded(child: Text(childName.isEmpty ? "اضغط الحروف بالأسفل..." : childName, style: TextStyle(fontSize: 26, fontWeight: FontWeight.bold, color: childName.isEmpty ? Colors.grey : Colors.deepOrange))),
                if (childName.isNotEmpty)
                  IconButton(icon: const Icon(Icons.backspace, color: Colors.red, size: 30), onPressed: () => setState(() => childName = childName.substring(0, childName.length - 1))),
              ],
            ),
          ),
          Expanded(
            child: GridView.builder(
              padding: const EdgeInsets.all(12),
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(crossAxisCount: 6, crossAxisSpacing: 8, mainAxisSpacing: 8),
              itemCount: arabicChars.length,
              itemBuilder: (ctx, i) => ElevatedButton(
                style: ElevatedButton.styleFrom(backgroundColor: Colors.primaries[i % Colors.primaries.length], foregroundColor: Colors.white, padding: EdgeInsets.zero, shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12))),
                onPressed: () {
                  VoiceHelper.click();
                  setState(() => childName += arabicChars[i]);
                },
                child: Text(arabicChars[i] == " " ? "مسافة" : arabicChars[i], style: TextStyle(fontSize: arabicChars[i] == " " ? 11 : 22, fontWeight: FontWeight.bold)),
              ),
            ),
          ),
          if (childName.trim().isNotEmpty)
            Padding(
              padding: const EdgeInsets.only(bottom: 14),
              child: ElevatedButton.icon(
                style: ElevatedButton.styleFrom(backgroundColor: Colors.green, foregroundColor: Colors.white, padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 14)),
                onPressed: () {
                  VoiceHelper.speak("يَا سَلَام! عَاشَتِ الْأَسَامِي يَا $childName! هَاهَاهَا! وَكَمْ عُمْرُكَ يَا $childName؟");
                  setState(() => step = 1);
                },
                icon: const Icon(Icons.check_circle, size: 28),
                label: const Text("هذا اسمي!", style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
              ),
            ),
        ],
      );
    }

    if (step == 1) {
      final ages = ["٣ سنوات", "٤ سنوات", "٥ سنوات", "٦ سنوات", "٧ سنوات", "٨ سنوات"];
      return Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text("كم عمرك يا $childName؟ 🎂", style: const TextStyle(fontSize: 25, fontWeight: FontWeight.bold, color: Colors.teal)),
          const SizedBox(height: 20),
          GridView.count(
            shrinkWrap: true,
            crossAxisCount: 2,
            padding: const EdgeInsets.all(20),
            crossAxisSpacing: 15,
            mainAxisSpacing: 15,
            childAspectRatio: 2.2,
            children: ages.map((a) => ElevatedButton(
              style: ElevatedButton.styleFrom(backgroundColor: Colors.orange, foregroundColor: Colors.white, shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20))),
              onPressed: () {
                setState(() {
                  childAge = a;
                  step = 2;
                });
                VoiceHelper.speak("مَا شَاءَ اللَّه، عُمْرُكَ $a! مَاذَا تُحِبُّ أَنْ تَلْعَبَ يَا $childName؟");
              },
              child: Text(a, style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
            )).toList(),
          ),
        ],
      );
    }

    if (step == 2) {
      return Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(10),
            child: Text("ماذا تحب أن تلعب يا $childName؟ 🎮", style: const TextStyle(fontSize: 21, fontWeight: FontWeight.bold, color: Colors.teal)),
          ),
          Expanded(child: _buildPlayArea()),
          Container(
            padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 10),
            color: Colors.white,
            child: Column(
              children: [
                const Text("تحب تلعب لعبة ثانية؟ اختر من هنا:", style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold, color: Colors.grey)),
                const SizedBox(height: 6),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: [
                    _switchChip("⚽", "كرة القدم", favPlay == "كرة القدم", () {
                      setState(() => favPlay = "كرة القدم");
                      VoiceHelper.speak("هَيَّا نَلْعَبُ كُرَةَ الْقَدَم! اِلْمِسِ الْكُرَةَ بِسُرْعَة!");
                    }),
                    _switchChip("🚗", "السيارات", favPlay == "السيارات", () {
                      setState(() => favPlay = "السيارات");
                      VoiceHelper.speak("بِيب بِيب! حَرِّكِ السَّيَّارَةَ يَمِيناً وَيَسَاراً!");
                    }),
                    _switchChip("🧱", "المكعبات", favPlay == "المكعبات", () {
                      setState(() => favPlay = "المكعبات");
                      VoiceHelper.speak("هَيَّا نَبْنِي بُرْجاً كَبِيراً مِنَ الْمُكَعَّبَات!");
                    }),
                    _switchChip("🎨", "الرسم", favPlay == "الرسم", () {
                      setState(() => favPlay = "الرسم");
                      VoiceHelper.speak("اُرْسُمْ بِإِصْبَعِكَ لَوْحَةً جَمِيلَة!");
                    }),
                  ],
                ),
                const SizedBox(height: 8),
                ElevatedButton(
                  style: ElevatedButton.styleFrom(backgroundColor: Colors.teal, foregroundColor: Colors.white),
                  onPressed: () {
                    setState(() => step = 3);
                    VoiceHelper.speak("رَائِع! وَالْآنَ مَاذَا تُحِبُّ أَنْ تَقْرَأَ وَتَتَعَلَّمَ يَا $childName؟");
                  },
                  child: const Text("السؤال التالي >>", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                ),
              ],
            ),
          ),
        ],
      );
    }

    if (step == 3) {
      return Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(10),
            child: Text("ماذا تحب أن تقرأ يا $childName؟ 📚", style: const TextStyle(fontSize: 21, fontWeight: FontWeight.bold, color: Colors.purple)),
          ),
          Expanded(child: _buildReadArea()),
          Container(
            padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 10),
            color: Colors.white,
            child: Column(
              children: [
                const Text("غيّر موضوع القراءة من هنا:", style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold, color: Colors.grey)),
                const SizedBox(height: 6),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: [
                    _switchChip("📖", "القرآن الكريم", favRead == "القرآن الكريم", () {
                      setState(() => favRead = "القرآن الكريم");
                      VoiceHelper.speak("سُورَةُ الْإِخْلَاص! اِلْمِسِ الْكَلِمَات!");
                    }),
                    _switchChip("🦁", "القصص", favRead == "القصص", () {
                      setState(() => favRead = "القصص");
                      VoiceHelper.speak("قِصَّةُ الْأَسَدِ وَالْفَأْر!");
                    }),
                    _switchChip("🔢", "الأرقام", favRead == "الأرقام", () {
                      setState(() => favRead = "الأرقام");
                      VoiceHelper.speak("هَيَّا نَعُدُّ مَعاً!");
                    }),
                    _switchChip("🔤", "الحروف", favRead == "الحروف", () {
                      setState(() => favRead = "الحروف");
                      VoiceHelper.speak("حُرُوفٌ جَمِيلَة!");
                    }),
                  ],
                ),
                const SizedBox(height: 8),
                ElevatedButton.icon(
                  style: ElevatedButton.styleFrom(backgroundColor: Colors.deepOrange, foregroundColor: Colors.white),
                  onPressed: () {
                    setState(() => step = 4);
                    VoiceHelper.speak("أَحْسَنْتَ يَا $childName! هَذِهِ بِطَاقَتُكَ الرَّائِعَةُ لِأَبِيكَ وَأُمِّك!");
                  },
                  icon: const Icon(Icons.card_giftcard),
                  label: const Text("عرض بطاقتي للأم والأب", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                ),
              ],
            ),
          ),
        ],
      );
    }

    return Center(
      child: Container(
        margin: const EdgeInsets.all(20),
        padding: const EdgeInsets.all(24),
        decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(30), border: Border.all(color: Colors.amber, width: 5), boxShadow: const [BoxShadow(color: Colors.black26, blurRadius: 12)]),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Text("🏆 بطاقة البطل المبدع 🏆", style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: Colors.deepOrange)),
            const Divider(thickness: 2, height: 25),
            Text("الاسم: $childName", style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: Colors.teal)),
            const SizedBox(height: 10),
            Text("العمر: $childAge", style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
            const SizedBox(height: 10),
            Text("اللعبة المفضلة: $favPlay", style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: Colors.blue)),
            const SizedBox(height: 10),
            Text("يفضّل قراءة: $favRead", style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: Colors.purple)),
            const SizedBox(height: 25),
            ElevatedButton.icon(
              style: ElevatedButton.styleFrom(backgroundColor: Colors.green, foregroundColor: Colors.white, padding: const EdgeInsets.symmetric(horizontal: 25, vertical: 12)),
              onPressed: () => Navigator.pop(context),
              icon: const Icon(Icons.home),
              label: const Text("العودة للقائمة الرئيسية", style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
            ),
          ],
        ),
      ),
    );
  }

  Widget _switchChip(String emoji, String label, bool selected, VoidCallback onTap) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
        decoration: BoxDecoration(color: selected ? Colors.amber.shade200 : Colors.grey.shade100, borderRadius: BorderRadius.circular(15), border: Border.all(color: selected ? Colors.orange : Colors.grey.shade300, width: 2)),
        child: Column(children: [Text(emoji, style: const TextStyle(fontSize: 24)), Text(label, style: const TextStyle(fontSize: 11, fontWeight: FontWeight.bold))]),
      ),
    );
  }

  Widget _buildPlayArea() {
    if (favPlay == "كرة القدم") {
      return Container(
        margin: const EdgeInsets.symmetric(horizontal: 14),
        decoration: BoxDecoration(color: Colors.green.shade600, borderRadius: BorderRadius.circular(25), border: Border.all(color: Colors.white, width: 4)),
        child: LayoutBuilder(
          builder: (ctx, box) => Stack(
            children: [
              Align(alignment: Alignment.topCenter, child: Container(width: 140, height: 35, decoration: BoxDecoration(border: Border.all(color: Colors.white, width: 3)), child: Center(child: Text("الأهداف: $goals 🥅", style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold))))),
              AnimatedPositioned(
                duration: const Duration(milliseconds: 550),
                curve: Curves.bounceOut,
                top: ballTop,
                left: ballLeft,
                child: GestureDetector(onTap: () => _kickBall(box), child: const Text("⚽", style: TextStyle(fontSize: 65))),
              ),
            ],
          ),
        ),
      );
    }
    if (favPlay == "السيارات") {
      return Container(
        margin: const EdgeInsets.symmetric(horizontal: 14),
        decoration: BoxDecoration(color: Colors.grey.shade800, borderRadius: BorderRadius.circular(25)),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            const Text("🛣️ سباق الأبطال 🛣️", style: TextStyle(color: Colors.amber, fontSize: 22, fontWeight: FontWeight.bold)),
            AnimatedAlign(alignment: Alignment(carX, 0), duration: const Duration(milliseconds: 300), child: const Text("🏎️", style: TextStyle(fontSize: 75))),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                ElevatedButton(onPressed: () { VoiceHelper.speak("بِيب بِيب!"); setState(() => carX = 0.7); }, child: const Text("يسار ⬅️", style: TextStyle(fontSize: 20))),
                const SizedBox(width: 20),
                ElevatedButton(onPressed: () { VoiceHelper.speak("تِرِن تِرِن!"); setState(() => carX = -0.7); }, child: const Text("➡️ يمين", style: TextStyle(fontSize: 20))),
              ],
            ),
          ],
        ),
      );
    }
    if (favPlay == "المكعبات") {
      return Column(
        mainAxisAlignment: MainAxisAlignment.end,
        children: [
          Expanded(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.end,
              children: List.generate(blocksCount, (i) => Container(width: 160 - (i * 12.0), height: 32, margin: const EdgeInsets.only(bottom: 3), decoration: BoxDecoration(color: Colors.primaries[i % Colors.primaries.length], borderRadius: BorderRadius.circular(8)))),
            ),
          ),
          const SizedBox(height: 10),
          ElevatedButton.icon(
            onPressed: () { VoiceHelper.click(); setState(() => blocksCount = blocksCount < 7 ? blocksCount + 1 : 1); VoiceHelper.speak(blocksCount == 7 ? "بُرْجٌ عَمْلَاق! هَاهَاهَا!" : "مُكَعَّبٌ جَمِيل!"); },
            icon: const Icon(Icons.add_box),
            label: const Text("أضف مكعباً فوق البرج", style: TextStyle(fontSize: 18)),
          ),
          const SizedBox(height: 10),
        ],
      );
    }
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 14),
      decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(25), border: Border.all(color: Colors.pink, width: 3)),
      child: Stack(
        children: [
          GestureDetector(
            onPanUpdate: (details) => setState(() => points.add(details.localPosition)),
            onPanEnd: (details) => points.add(null),
            child: CustomPaint(painter: _DrawPainter(points, brushColor), size: Size.infinite),
          ),
          Positioned(
            top: 8, right: 8,
            child: Row(
              children: [Colors.red, Colors.blue, Colors.green, Colors.orange].map((c) => GestureDetector(onTap: () => setState(() => brushColor = c), child: CircleAvatar(backgroundColor: c, radius: 15))).toList()
                ..add(GestureDetector(onTap: () => setState(() => points.clear()), child: const CircleAvatar(backgroundColor: Colors.grey, radius: 15, child: Icon(Icons.delete, size: 16, color: Colors.white)))),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildReadArea() {
    if (favRead == "القرآن الكريم") {
      final words = ["قُلْ", "هُوَ", "اللَّهُ", "أَحَدٌ"];
      return Center(
        child: Wrap(
          spacing: 12,
          children: List.generate(words.length, (i) => GestureDetector(
            onTap: () { VoiceHelper.speak(words[i]); setState(() => quranWordIdx = i + 1); },
            child: Chip(backgroundColor: i < quranWordIdx ? Colors.green : Colors.white, label: Text(words[i], style: TextStyle(fontSize: 30, fontWeight: FontWeight.bold, color: i < quranWordIdx ? Colors.white : Colors.black))),
          )),
        ),
      );
    }
    if (favRead == "القصص") {
      final stories = [
        {"e": "🦁🐭", "t": "ساعد الفأرُ الصغيرُ الأسدَ وفكَّ الشبكة، فأصبحا صديقين!"},
        {"e": "🐢🐇", "t": "مشت السلحفاةُ بجدٍّ ونشاط فسبقت الأرنبَ المغرور!"},
      ];
      return Center(
        child: GestureDetector(
          onTap: () { VoiceHelper.speak(stories[storyIdx]["t"]!); setState(() => storyIdx = (storyIdx + 1) % stories.length); },
          child: Container(
            margin: const EdgeInsets.all(20),
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(25)),
            child: Column(mainAxisSize: MainAxisSize.min, children: [Text(stories[storyIdx]["e"]!, style: const TextStyle(fontSize: 60)), const SizedBox(height: 10), Text(stories[storyIdx]["t"]!, style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold), textAlign: TextAlign.center)]),
          ),
        ),
      );
    }
    if (favRead == "الأرقام") {
      return Center(
        child: GestureDetector(
          onTap: () { setState(() => miniNum = miniNum < 10 ? miniNum + 1 : 1); VoiceHelper.speak("$miniNum"); },
          child: CircleAvatar(radius: 75, backgroundColor: Colors.orange, child: Text("$miniNum", style: const TextStyle(fontSize: 70, color: Colors.white, fontWeight: FontWeight.bold))),
        ),
      );
    }
    final miniLetters = ["أ 🦁", "ب 🦆", "ت 🍎", "ج 🐪"];
    return Center(
      child: GestureDetector(
        onTap: () { setState(() => miniLetterIdx = (miniLetterIdx + 1) % miniLetters.length); VoiceHelper.speak(miniLetters[miniLetterIdx]); },
        child: Container(padding: const EdgeInsets.all(30), decoration: BoxDecoration(color: Colors.purple, borderRadius: BorderRadius.circular(25)), child: Text(miniLetters[miniLetterIdx], style: const TextStyle(fontSize: 65, color: Colors.white, fontWeight: FontWeight.bold))),
      ),
    );
  }
}

class _DrawPainter extends CustomPainter {
  final List<Offset?> points;
  final Color color;
  _DrawPainter(this.points, this.color);

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()..color = color..strokeCap = StrokeCap.round..strokeWidth = 8.0;
    for (int i = 0; i < points.length - 1; i++) {
      if (points[i] != null && points[i + 1] != null) {
        canvas.drawLine(points[i]!, points[i + 1]!, paint);
      }
    }
  }

  @override
  bool shouldRepaint(_DrawPainter oldDelegate) => true;
}
