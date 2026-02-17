import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Word App',
      home: const MyHomePage(title: 'Word App'),
    );
  }
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key, required this.title});

  final String title;

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {

  final List<Map<String, String>> words = [
    {"en": "apple", "jp": "りんご"},
    {"en": "book", "jp": "本"},
    {"en": "travel", "jp": "旅行"},
    {"en": "study", "jp": "勉強"},
    {"en": "future", "jp": "未来"},
  ];

  int index = 0;
  bool showAnswer = false;

  void _nextWord() {
    setState(() {
      index++;
      if (index >= words.length) {
        index = 0;
      }
      showAnswer = false;
    });
  }

  void _toggleCard() {
    setState(() {
      showAnswer = !showAnswer;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.title),
      ),
      body: Center(
        child: GestureDetector(
          onTap: _toggleCard,
          child: Container(
            width: 250,
            height: 180,
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(16),
              boxShadow: const [
                BoxShadow(
                  blurRadius: 10,
                  color: Colors.black12,
                )
              ],
            ),
            child: Center(
              child: Text(
                showAnswer
                    ? words[index]["jp"]!
                    : words[index]["en"]!,
                style: const TextStyle(fontSize: 36),
              ),
            ),
          ),
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: _nextWord,
        child: const Icon(Icons.arrow_forward),
      ),
    );
  }
}
