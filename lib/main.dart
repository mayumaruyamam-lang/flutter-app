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

  void _toggleCard() {
    setState(() {

      if (!showAnswer) {
        showAnswer = true;
      } else {
        showAnswer = false;
        index++;
        if (index >= words.length) index = 0;
      }

    });
  }

  void _previousWord() {
    setState(() {
      index--;
      if (index < 0) index = words.length - 1;
      showAnswer = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.title),
        centerTitle: true,
        backgroundColor: Colors.deepPurple,
      ),
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Color(0xFF6A11CB), Color(0xFF2575FC)],
          ),
        ),
        child: Center(
          child: GestureDetector(
            onTap: _toggleCard,
            child: Container(
              width: 280,
              height: 200,
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(20),
                boxShadow: const [
                  BoxShadow(
                    color: Colors.black26,
                    blurRadius: 20,
                  ),
                ],
              ),
              child: Center(
                child: Text(
                  showAnswer
                      ? words[index]["jp"]!
                      : words[index]["en"]!,
                  style: const TextStyle(
                    fontSize: 40,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.startFloat,
      floatingActionButton: FloatingActionButton.extended(
        backgroundColor: Colors.deepPurple,
        onPressed: _previousWord,
        icon: const Icon(Icons.arrow_back),
        label: const Text("戻る"),
      ),
    );
  }
}
test