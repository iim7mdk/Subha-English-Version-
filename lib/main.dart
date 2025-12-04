import 'package:flutter/material.dart';
import 'screens/signin_screen.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Login System',
      debugShowCheckedModeBanner: false,
      home: SignInPage(),
    );
  }
}
