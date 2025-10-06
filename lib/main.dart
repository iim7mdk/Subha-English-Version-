import 'package:flutter/material.dart';

void main() {
  runApp(const SubhaApp());
}

class SubhaApp extends StatelessWidget {
  const SubhaApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Subha App',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primarySwatch: Colors.teal,
        useMaterial3: true,
      ),
      home: const SubhaScreen(),
    );
  }
}

class SubhaScreen extends StatefulWidget {
  const SubhaScreen({super.key});

  @override
  State<SubhaScreen> createState() => _SubhaScreenState();
}

class _SubhaScreenState extends State<SubhaScreen> {
  int count = 0;
  int phase = 0; // 0: SubhanAllah, 1: Alhamdulillah, 2: Allahu Akbar
  final int maxCountPerPhase = 33;

  final List<String> dhikr = [
    "SubhanAllah",
    "Alhamdulillah",
    "Allahu Akbar"
  ];

  void increment() {
    setState(() {
      if (phase < dhikr.length) {
        count++;
        if (count == maxCountPerPhase) {
          count = 0;
          phase++;
        }
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    String displayText;

    if (phase < dhikr.length) {
      displayText = dhikr[phase];
    } else {
      displayText = "✅ Finished! ما شاء الله";
    }

    return Scaffold(
      backgroundColor: Colors.teal.shade50,
      appBar: AppBar(
        title: const Text("Digital Subha"),
        centerTitle: true,
        backgroundColor: Colors.teal,
        foregroundColor: Colors.white,
      ),
      body: SafeArea(
        child: Center(
          child: Padding(
            padding: const EdgeInsets.all(20.0),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  displayText,
                  style: const TextStyle(
                    fontSize: 28,
                    fontWeight: FontWeight.bold,
                    color: Colors.teal,
                  ),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 30),
                if (phase < dhikr.length)
                  Text(
                    "$count / $maxCountPerPhase",
                    style: const TextStyle(fontSize: 22),
                  ),
                const SizedBox(height: 50),
                ElevatedButton(
                  onPressed: (phase < dhikr.length) ? increment : null,
                  style: ElevatedButton.styleFrom(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 60, vertical: 25),
                    backgroundColor: Colors.teal,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(15),
                    ),
                  ),
                  child: const Text(
                    "Tap",
                    style: TextStyle(fontSize: 22, color: Colors.white),
                  ),
                ),
                const SizedBox(height: 40),
                if (phase >= dhikr.length)
                  ElevatedButton(
                    onPressed: () {
                      setState(() {
                        phase = 0;
                        count = 0;
                      });
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.orangeAccent,
                      padding: const EdgeInsets.symmetric(
                          horizontal: 50, vertical: 20),
                    ),
                    child: const Text(
                      "Restart",
                      style: TextStyle(fontSize: 20, color: Colors.white),
                    ),
                  ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
