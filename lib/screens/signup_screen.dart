import 'package:flutter/material.dart';
import '../auth.dart';

class SignUpPage extends StatefulWidget {
  @override
  _SignUpPageState createState() => _SignUpPageState();
}

class _SignUpPageState extends State<SignUpPage> {
  final _usernameController = TextEditingController();
  final _passwordController = TextEditingController();
  final _departmentController = TextEditingController();

  void _register() async {
    String username = _usernameController.text;
    String password = _passwordController.text;
    String department = _departmentController.text;

    await save(username, password, department);
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('تم إنشاء الحساب بنجاح')),
    );
    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Sign Up')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            TextField(
              controller: _usernameController,
              decoration: InputDecoration(labelText: 'اسم المستخدم'),
            ),
            TextField(
              controller: _passwordController,
              decoration: InputDecoration(labelText: 'كلمة السر'),
              obscureText: true,
            ),
            TextField(
              controller: _departmentController,
              decoration: InputDecoration(labelText: 'التخصص'),
            ),
            SizedBox(height: 20),
            ElevatedButton(onPressed: _register, child: Text('تسجيل'))
          ],
        ),
      ),
    );
  }
}
