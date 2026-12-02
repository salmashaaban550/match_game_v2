import 'dart:math';
import 'package:flutter/material.dart';

void main() => runApp(const MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Dark Match',
      theme: ThemeData.dark(useMaterial3: true),
      home: const GamePage(),
    );
  }
}

class GamePage extends StatefulWidget {
  const GamePage({super.key});

  @override
  State<GamePage> createState() => _GamePageState();
}

class _GamePageState extends State<GamePage> {
  static const List<String> images = [
    'assets/images/img1.png',
    'assets/images/img2.png',
    'assets/images/img3.png',
    'assets/images/img4.png',
    'assets/images/img5.png',
    'assets/images/img6.png',
    'assets/images/img7.png',
    'assets/images/img8.png',
  ];

  // ألوان غامقة
  static const Color bg = Color(0xFF0A0A0C);
  static const Color surface = Color(0xFF141418);
  static const Color border = Color(0xFF26262E);
  static const Color crimson = Color(0xFF9B1239);
  static const Color teal = Color(0xFF0B6B63);
  static const Color gold = Color(0xFFB8922A);

  final Random _random = Random();
  int? _first;
  int? _second;

  bool get _won => _first != null && _second != null && _first == _second;

  void _pickFirst() => setState(() => _first = _random.nextInt(images.length));
  void _pickSecond() => setState(() => _second = _random.nextInt(images.length));
  void _reset() => setState(() {
    _first = null;
    _second = null;
  });

  Widget _card(int? index, Color accent) {
    final c = _won ? gold : accent;
    return AnimatedContainer(
      duration: const Duration(milliseconds: 300),
      width: 150,
      height: 190,
      decoration: BoxDecoration(
        color: surface,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: _won ? gold : border, width: _won ? 2 : 1.5),
        boxShadow: [
          BoxShadow(color: c.withOpacity(0.25), blurRadius: 18, offset: const Offset(0, 8)),
        ],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(16),
        child: AnimatedSwitcher(
          duration: const Duration(milliseconds: 300),
          child: index == null
              ? Center(
            key: const ValueKey('empty'),
            child: Icon(Icons.question_mark_rounded, size: 52, color: accent.withOpacity(0.5)),
          )
              : Image.asset(
            images[index],
            key: ValueKey('img$index-${DateTime.now().microsecondsSinceEpoch}'),
            width: double.infinity,
            height: double.infinity,
            fit: BoxFit.cover,
            errorBuilder: (_, __, ___) => Center(
              child: Text('صورة ${index + 1}', style: const TextStyle(color: Colors.white38)),
            ),
          ),
        ),
      ),
    );
  }

  Widget _button(String label, Color color, VoidCallback onTap) {
    return SizedBox(
      width: 150,
      height: 48,
      child: ElevatedButton(
        onPressed: onTap,
        style: ElevatedButton.styleFrom(
          backgroundColor: color,
          foregroundColor: Colors.white,
          elevation: 0,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
          textStyle: const TextStyle(fontSize: 15, fontWeight: FontWeight.w700, letterSpacing: 1),
        ),
        child: Text(label),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: bg,
      body: SafeArea(
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Text(
                'DARK MATCH',
                style: TextStyle(
                  fontSize: 26,
                  fontWeight: FontWeight.w800,
                  letterSpacing: 6,
                  color: Colors.white70,
                ),
              ),
              const SizedBox(height: 6),
              Container(width: 60, height: 3, color: _won ? gold : crimson),
              const SizedBox(height: 40),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  Column(children: [
                    _card(_first, crimson),
                    const SizedBox(height: 16),
                    _button('BUTTON 1', crimson, _pickFirst),
                  ]),
                  Column(children: [
                    _card(_second, teal),
                    const SizedBox(height: 16),
                    _button('BUTTON 2', teal, _pickSecond),
                  ]),
                ],
              ),
              const SizedBox(height: 44),
              AnimatedContainer(
                duration: const Duration(milliseconds: 300),
                padding: const EdgeInsets.symmetric(horizontal: 28, vertical: 14),
                decoration: BoxDecoration(
                  color: _won ? gold.withOpacity(0.15) : surface,
                  borderRadius: BorderRadius.circular(14),
                  border: Border.all(color: _won ? gold : border),
                ),
                child: Text(
                  _won ? 'مبروك! فزت 🏆' : 'دوس على الزراري',
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    color: _won ? gold : Colors.white38,
                  ),
                ),
              ),
              const SizedBox(height: 16),
              SizedBox(
                height: 40,
                child: _won
                    ? TextButton(
                  onPressed: _reset,
                  child: const Text('العب تاني', style: TextStyle(color: Colors.white54)),
                )
                    : null,
              ),
            ],
          ),
        ),
      ),
    );
  }
}