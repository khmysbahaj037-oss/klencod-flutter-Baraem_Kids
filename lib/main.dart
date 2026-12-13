import 'dart:async';
import 'dart:math';
import 'package:flutter/material.dart';

void main() => runApp(const MyApp());

class MyApp extends StatefulWidget {
  const MyApp({super.key});
  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Directionality(textDirection: TextDirection.rtl, child: Splash()),
    );
  }
}

class Splash extends StatefulWidget {
  const Splash({super.key});
  @override
  State<Splash> createState() => _SplashState();
}

class _SplashState extends State<Splash> {
  @override
  void initState() {
    super.initState();
    Timer(const Duration(seconds: 3), () => Navigator.pushReplacement(context, MaterialPageRoute(builder: (_) => const Directionality(textDirection: TextDirection.rtl, child: Home()))));
  }
  @override
  Widget build(BuildContext context) {
    return const Scaffold(backgroundColor: Color(0xFFFFF8E1), body: Center(child: Text("بِسْمِ اللَّهِ الرَّحْمَٰنِ الرَّحِيمِ", style: TextStyle(fontSize: 30, fontWeight: FontWeight.bold, color: Colors.teal))));
  }
}

class Home extends StatelessWidget {
  const Home({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("براعم الصغار"), backgroundColor: Colors.teal, foregroundColor: Colors.white),
      body: GridView.count(
        crossAxisCount: 2, padding: const EdgeInsets.all(15), crossAxisSpacing: 15, mainAxisSpacing: 15,
        children: [
          btn(context, "١. الأرقام (1-100)", Colors.orange, const Numbers()),
          btn(context, "٢. الحروف (أ-ي)", Colors.purple, const Letters()),
          btn(context, "٣. سورة الفاتحة", Colors.green, const Fatiha()),
          btn(context, "٤. الألوان والصور", Colors.pink, const Brain()),
          btn(context, "٥. لعبة البالونات", Colors.blue, const Game()),
        ],
      ),
    );
  }
  Widget btn(BuildContext c, String t, Color col, Widget p) => InkWell(
    onTap: () => Navigator.push(c, MaterialPageRoute(builder: (_) => Directionality(textDirection: TextDirection.rtl, child: p))),
    child: Container(decoration: BoxDecoration(color: col, borderRadius: BorderRadius.circular(20)), child: Center(child: Text(t, style: const TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold), textAlign: TextAlign.center))),
  );
}

class Numbers extends StatefulWidget {
  const Numbers({super.key});
  @override
  State<Numbers> createState() => _NumbersState();
}

class _NumbersState extends State<Numbers> {
  int n = 1;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("الأرقام"), backgroundColor: Colors.orange),
      body: Center(child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
        CircleAvatar(radius: 90, backgroundColor: Colors.orange, child: Text("$n", style: const TextStyle(fontSize: 70, color: Colors.white))),
        const SizedBox(height: 30),
        ElevatedButton(onPressed: () => setState(() => n < 100 ? n++ : n = 1), child: const Text("الرقم التالي", style: TextStyle(fontSize: 22))),
        if (n >= 10) TextButton(onPressed: () => Navigator.pushReplacement(context, MaterialPageRoute(builder: (_) => const Directionality(textDirection: TextDirection.rtl, child: Letters()))), child: const Text("تجاوز إلى الحروف >>")),
      ])),
    );
  }
}

class Letters extends StatefulWidget {
  const Letters({super.key});
  @override
  State<Letters> createState() => _LettersState();
}

class _LettersState extends State<Letters> {
  final l = ["أ","ب","ت","ث","ج","ح","خ","د","ذ","ر","ز","س","ش","ص","ض","ط","ظ","ع","غ","ف","ق","ك","ل","م","ن","هـ","و","ي"];
  int i = 0;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("الحروف"), backgroundColor: Colors.purple),
      body: Center(child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
        Container(width: 180, height: 180, decoration: BoxDecoration(color: Colors.purple, borderRadius: BorderRadius.circular(30)), child: Center(child: Text(l[i], style: const TextStyle(fontSize: 90, color: Colors.white)))),
        const SizedBox(height: 30),
        ElevatedButton(onPressed: () => i < l.length - 1 ? setState(() => i++) : Navigator.pushReplacement(context, MaterialPageRoute(builder: (_) => const Directionality(textDirection: TextDirection.rtl, child: Fatiha()))), child: const Text("الحرف التالي", style: TextStyle(fontSize: 22))),
      ])),
    );
  }
}

class Fatiha extends StatefulWidget {
  const Fatiha({super.key});
  @override
  State<Fatiha> createState() => _FatihaState();
}

class _FatihaState extends State<Fatiha> {
  final v = [
    ["بِسْمِ", "اللَّهِ", "الرَّحْمَٰنِ", "الرَّحِيمِ"],
    ["الْحَمْدُ", "لِلَّهِ", "رَبِّ", "الْعَالَمِينَ"],
    ["الرَّحْمَٰنِ", "الرَّحِيمِ"],
    ["مَالِكِ", "يَوْمِ", "الدِّينِ"],
    ["إِيَّاكَ", "نَعْبُدُ", "وَإِيَّاكَ", "نَسْتَعِينُ"],
    ["اهْدِنَا", "الصِّرَاطَ", "الْمُسْتَقِيمَ"],
    ["صِرَاطَ", "الَّذِينَ", "أَنْعَمْتَ", "عَلَيْهِمْ", "غَيْرِ", "الْمَغْضُوبِ", "عَلَيْهِمْ", "وَلَا", "الضَّالِّينَ"],
  ];
  int vi = 0;
  Set<int> tap = {};
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("سورة الفاتحة (${vi + 1}/7)"), backgroundColor: Colors.green),
      body: Center(child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
        Wrap(spacing: 10, runSpacing: 10, alignment: WrapAlignment.center, children: List.generate(v[vi].length, (idx) => ChoiceChip(label: Text(v[vi][idx], style: const TextStyle(fontSize: 26)), selected: tap.contains(idx), selectedColor: Colors.green.shade200, onSelected: (_) => setState(() => tap.add(idx))))),
        const SizedBox(height: 30),
        if (tap.length == v[vi].length) ElevatedButton(onPressed: () => vi < v.length - 1 ? setState(() { vi++; tap.clear(); }) : Navigator.pushReplacement(context, MaterialPageRoute(builder: (_) => const Directionality(textDirection: TextDirection.rtl, child: Game()))), child: const Text("التالي", style: TextStyle(fontSize: 22))),
      ])),
    );
  }
}

class Brain extends StatefulWidget {
  const Brain({super.key});
  @override
  State<Brain> createState() => _BrainState();
}

class _BrainState extends State<Brain> {
  int q = 0;
  final qs = [
    {"t": "أين اللون الأحمر؟", "ok": 0, "ops": [Colors.red, Colors.blue, Colors.white, Colors.amber], "ic": [Icons.circle, Icons.circle, Icons.circle, Icons.circle]},
    {"t": "أين السيارة؟", "ok": 1, "ops": [Colors.teal, Colors.red, Colors.blue, Colors.green], "ic": [Icons.home, Icons.directions_car, Icons.flight, Icons.park]},
  ];
  @override
  Widget build(BuildContext context) {
    final cur = qs[q];
    return Scaffold(
      appBar: AppBar(title: const Text("التركيز"), backgroundColor: Colors.pink),
      body: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
        Text(cur["t"] as String, style: const TextStyle(fontSize: 26, fontWeight: FontWeight.bold)),
        GridView.count(shrinkWrap: true, crossAxisCount: 2, padding: const EdgeInsets.all(20), children: List.generate(4, (idx) => InkWell(
          onTap: () { if (idx == cur["ok"]) { q < qs.length - 1 ? setState(() => q++) : Navigator.pushReplacement(context, MaterialPageRoute(builder: (_) => const Directionality(textDirection: TextDirection.rtl, child: Game()))); } },
          child: Card(child: Icon((cur["ic"] as List)[idx], size: 80, color: (cur["ops"] as List)[idx])),
        ))),
      ]),
    );
  }
}

class Game extends StatefulWidget {
  const Game({super.key});
  @override
  State<Game> createState() => _GameState();
}

class _GameState extends State<Game> {
  int s = 0, sec = 180;
  Color c = Colors.red;
  Timer? t;
  @override
  void initState() { super.initState(); t = Timer.periodic(const Duration(seconds: 1), (_) => sec > 0 ? setState(() => sec--) : t?.cancel()); }
  @override
  void dispose() { t?.cancel(); super.dispose(); }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("اللعبة"), backgroundColor: Colors.blue),
      body: Center(child: sec == 0 ? Text("انتهت المهمة! نقاطك: $s", style: const TextStyle(fontSize: 26)) : Column(mainAxisAlignment: MainAxisAlignment.center, children: [
        Text("الوقت: $sec ثانية | النقاط: $s", style: const TextStyle(fontSize: 22)),
        const SizedBox(height: 30),
        GestureDetector(onTap: () => setState(() { s++; c = Colors.primaries[Random().nextInt(Colors.primaries.length)]; }), child: Icon(Icons.circle, size: 150, color: c)),
      ])),
    );
  }
}
 