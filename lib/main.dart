import 'dart:async';
import 'dart:math';
import 'package:flutter/material.dart';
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
                padding: EdgeInsets.all(16.0),
                child: Text("🎈 اختر مغامرتك اليوم 🎈", style: TextStyle(fontSize: 26, fontWeight: FontWeight.bold, color: Colors.white, shadows: [Shadow(color: Colors.black26, blurRadius: 6, offset: Offset(2, 2))])),
              ),
              Expanded(
                child: GridView.count(
                  crossAxisCount: 2,
                  padding: const EdgeInsets.all(16),
                  crossAxisSpacing: 16,
                  mainAxisSpacing: 16,
                  children: [
                    _card(context, "الأرقام الناطقة", "🔢", [Colors.orange, Colors.deepOrange], const NumbersScreen()),
                    _card(context, "الحروف المرحة", "🔤", [Colors.purple, Colors.deepPurple], const LettersScreen()),
                    _card(context, "سورة الفاتحة", "📖", [Colors.green, Colors.teal], const FatihaScreen()),
                    _card(context, "تحدي الألوان", "🎨", [Colors.pink, Colors.redAccent], const ColorsGameScreen()),
                    _card(context, "اللعبة المضحكة", "🤡", [Colors.blue, Colors.indigo], const FunnyGameScreen()),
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
          borderRadius: BorderRadius.circular(30),
          boxShadow: const [BoxShadow(color: Colors.black26, blurRadius: 8, offset: Offset(0, 5))],
          border: Border.all(color: Colors.white, width: 3),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(emoji, style: const TextStyle(fontSize: 55)),
            const SizedBox(height: 10),
            Text(title, style: const TextStyle(color: Colors.white, fontSize: 19, fontWeight: FontWeight.bold), textAlign: TextAlign.center),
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
    await Future.delayed(const Duration(milliseconds: 900));
    if (!mounted) return;
    setState(() {
      num = num < 100 ? num + 1 : 1;
      busy = false;
    });
    VoiceHelper.speak("$num");
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("🔢 اضغط على الرقم"), backgroundColor: Colors.orange, foregroundColor: Colors.white),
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
    await Future.delayed(const Duration(milliseconds: 1400));
    if (!mounted) return;
    setState(() {
      idx = idx < letters.length - 1 ? idx + 1 : 0;
      busy = false;
    });
    _sayCurrent();
  }

  @override
  Widget build(BuildContext context) {
    final cur = letters[idx];
    return Scaffold(
      appBar: AppBar(title: const Text("🔤 اضغط على الحرف"), backgroundColor: Colors.purple, foregroundColor: Colors.white),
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
  Set<int> done = {};

  void _tapWord(int i) async {
    VoiceHelper.speak(verses[vIdx][i]);
    setState(() => done.add(i));
    if (done.length == verses[vIdx].length) {
      await Future.delayed(const Duration(seconds: 1));
      if (!mounted) return;
      VoiceHelper.speak("أَحْسَنْت!");
      await Future.delayed(const Duration(seconds: 1));
      if (!mounted) return;
      setState(() {
        vIdx = vIdx < verses.length - 1 ? vIdx + 1 : 0;
        done.clear();
      });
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
                const Text("المس كل كلمة بالترتيب لتسمعها!", style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: Colors.teal)),
                const SizedBox(height: 30),
                Wrap(
                  spacing: 12,
                  runSpacing: 15,
                  alignment: WrapAlignment.center,
                  children: List.generate(words.length, (i) {
                    final active = done.contains(i);
                    return GestureDetector(
                      onTap: () => _tapWord(i),
                      child: AnimatedContainer(
                        duration: const Duration(milliseconds: 250),
                        padding: const EdgeInsets.symmetric(horizontal: 22, vertical: 16),
                        decoration: BoxDecoration(
                          color: active ? Colors.green : Colors.white,
                          borderRadius: BorderRadius.circular(22),
                          border: Border.all(color: Colors.green, width: 3),
                          boxShadow: const [BoxShadow(color: Colors.black12, blurRadius: 6, offset: Offset(0, 4))],
                        ),
                        child: Text(words[i], style: TextStyle(fontSize: 32, fontWeight: FontWeight.bold, color: active ? Colors.white : Colors.black87)),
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
    {"name": "الأحمر", "color": Colors.red},
    {"name": "الأزرق", "color": Colors.blue},
    {"name": "الأصفر", "color": Colors.amber},
    {"name": "الأخضر", "color": Colors.green},
    {"name": "البرتقالي", "color": Colors.deepOrange},
    {"name": "البنفسجي", "color": Colors.purple},
    {"name": "الوردي", "color": Colors.pinkAccent},
    {"name": "البني", "color": Colors.brown},
    {"name": "الأسود", "color": Colors.black87},
  ];
  late Map<String, dynamic> target;
  final Random _rng = Random();

  @override
  void initState() {
    super.initState();
    _newQuestion(first: true);
  }

  void _newQuestion({bool first = false}) {
    palette.shuffle(_rng);
    target = palette[_rng.nextInt(palette.length)];
    setState(() {});
    if (first) {
      VoiceHelper.speak("أَيْنَ اللَّوْنُ ${target['name']}؟");
    }
  }

  void _onPick(Map<String, dynamic> picked) async {
    if (picked["name"] == target["name"]) {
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
      appBar: AppBar(title: const Text("🎨 تحدي الألوان"), backgroundColor: Colors.pink, foregroundColor: Colors.white),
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
                      decoration: BoxDecoration(
                        color: item["color"],
                        borderRadius: BorderRadius.circular(24),
                        border: Border.all(color: Colors.white, width: 4),
                        boxShadow: const [BoxShadow(color: Colors.black26, blurRadius: 6, offset: Offset(0, 4))],
                      ),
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
  double topPos = 150;
  double leftPos = 120;
  String currentFace = "🤡";
  final Random _rng = Random();

  @override
  void initState() {
    super.initState();
    VoiceHelper.speak("هَيَّا أَمْسِكِ الْمُهَرِّجَ الْمُضْحِك!");
  }

  void _catchMonster(BoxConstraints box) {
    setState(() {
      score++;
      currentFace = faces[_rng.nextInt(faces.length)];
      topPos = _rng.nextDouble() * (box.maxHeight - 140);
      leftPos = _rng.nextDouble() * (box.maxWidth - 120);
    });
    VoiceHelper.speak(laughs[_rng.nextInt(laughs.length)]);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("🤡 صيد المضحكين | النقاط: $score"), backgroundColor: Colors.indigo, foregroundColor: Colors.white),
      body: Container(
        decoration: const BoxDecoration(gradient: LinearGradient(colors: [Color(0xFFE3F2FD), Color(0xFFBBDEFB)], begin: Alignment.topCenter, end: Alignment.bottomCenter)),
        child: LayoutBuilder(
          builder: (context, constraints) {
            return Stack(
              children: [
                const Align(
                  alignment: Alignment.topCenter,
                  child: Padding(
                    padding: EdgeInsets.all(12.0),
                    child: Text("اضغط على الوجه المضحك قبل أن يهرب!", style: TextStyle(fontSize: 19, fontWeight: FontWeight.bold, color: Colors.indigo)),
                  ),
                ),
                AnimatedPositioned(
                  duration: const Duration(milliseconds: 350),
                  curve: Curves.elasticOut,
                  top: topPos,
                  left: leftPos,
                  child: GestureDetector(
                    onTap: () => _catchMonster(constraints),
                    child: Container(
                      width: 110,
                      height: 110,
                      decoration: BoxDecoration(
                        color: Colors.amberAccent,
                        shape: BoxShape.circle,
                        border: Border.all(color: Colors.white, width: 4),
                        boxShadow: const [BoxShadow(color: Colors.black26, blurRadius: 10, offset: Offset(0, 5))],
                      ),
                      child: Center(child: Text(currentFace, style: const TextStyle(fontSize: 65))),
                    ),
                  ),
                ),
              ],
            );
          },
        ),
      ),
    );
  }
}
