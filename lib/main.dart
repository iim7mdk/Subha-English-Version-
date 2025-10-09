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
        primarySwatch: Colors.brown,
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
  int count1 = 0;
  int count2 = 0;
  int count3 = 0;
  final int maxCount = 33;
  bool showFinalText = false;


  void increment1() {
    setState(() {
      if(count1 != maxCount){
        count1++;
      }
      checkCompletion();
    });
  }

  void increment2() {
    setState(() {
      if(count2 != maxCount){
        count2++;
      }
      checkCompletion();
    });
  }

  void increment3() {
    setState(() {
      if(count3 != maxCount){
        count3++;
      }
      checkCompletion();
    });
  }

  void clear() {
    setState(() {
      count1 = 0;
      count2 = 0;
      count3 = 0;
    });
  }



  void checkCompletion() {
    if (count1 == maxCount && count2 == maxCount && count3 == maxCount) {
      showDialog(
        context: context,
        barrierDismissible: false, // يمنع الإغلاق بالضغط خارج النافذة
        builder: (context) {
          return AlertDialog(
            backgroundColor: Colors.brown.shade800,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(20),
            ),
            content: const Text(
              "لا إله إلا الله وحده لا شريك له، له الملك وله الحمد وهو على كل شيء قدير",
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
            ),
            actionsAlignment: MainAxisAlignment.center,
            actions: [
              ElevatedButton(
                onPressed: () {
                  Navigator.pop(context);
                  clear(); // تصفير العد بعد الإغلاق
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.brown.shade900,
                ),
                child: const Text(
                  "إغلاق",
                  style: TextStyle(color: Colors.white, fontSize: 18),
                ),
              ),
            ],
          );
        },
      );
    }
  }



  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.brown.shade300,
      appBar: AppBar(
        title: const Text("Digital Subha"),
        centerTitle: true,
        backgroundColor: Colors.brown.shade900,
        foregroundColor: Colors.white,
      ),
      body: SafeArea(
        child: Center(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.all(20.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                // ======== سبحان الله ========
                Text(
                  "سبحان الله",
                  style: const TextStyle(
                    fontSize: 28,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFFD7CCC8),
                  ),
                ),
                const SizedBox(height: 10),
                Text("$count1 / 33", style: const TextStyle(fontSize: 22)),
                const SizedBox(height: 10),
                ElevatedButton(
                  onPressed: increment1,
                  style: ElevatedButton.styleFrom(
                    padding: const EdgeInsets.symmetric(horizontal: 60, vertical: 25),
                    backgroundColor: Colors.brown.shade900,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(15),
                    ),
                  ),
                  child: const Text("اضغط", style: TextStyle(fontSize: 22, color: Colors.white)),
                ),

                const SizedBox(height: 40),

                // ======== الحمد لله ========
                Text(
                  "الحمد لله",
                  style: const TextStyle(
                    fontSize: 28,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFFD7CCC8),
                  ),
                ),
                const SizedBox(height: 10),
                Text("$count2 / 33", style: const TextStyle(fontSize: 22)),
                const SizedBox(height: 10),
                ElevatedButton(
                  onPressed: increment2,
                  style: ElevatedButton.styleFrom(
                    padding: const EdgeInsets.symmetric(horizontal: 60, vertical: 25),
                    backgroundColor: Colors.brown.shade900,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(15),
                    ),
                  ),
                  child: const Text("اضغط", style: TextStyle(fontSize: 22, color: Colors.white)),
                ),

                const SizedBox(height: 40),

                // ======== الله أكبر ========
                Text(
                  "الله أكبر",
                  style: const TextStyle(
                    fontSize: 28,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFFD7CCC8),
                  ),
                ),
                const SizedBox(height: 10),
                Text("$count3 / 33", style: const TextStyle(fontSize: 22)),
                const SizedBox(height: 10),
                ElevatedButton(
                  onPressed: increment3,
                  style: ElevatedButton.styleFrom(
                    padding: const EdgeInsets.symmetric(horizontal: 60, vertical: 25),
                    backgroundColor: Colors.brown.shade900,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(15),
                    ),
                  ),
                  child: const Text("اضغط", style: TextStyle(fontSize: 22, color: Colors.white)),
                ),

                const SizedBox(height: 10),

                // ======== زر التصفير ========
                floatingActionButton: FloatingActionButton(
                  backgroundColor: Colors.brown.shade900,
                  onPressed: clear,
                  child: const Text(
                    "0",
                    style: TextStyle(fontSize: 22, color: Colors.white),
                  ),
                ),
                floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,



              ],
            ),
            ),
          ),
        ),
      ),
    );
  }
}
