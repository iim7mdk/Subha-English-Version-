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
    return Directionality(
        textDirection: TextDirection.rtl,
        child: Scaffold(
      appBar: AppBar(
        title: Text('إنشاء حساب جديد'),
        backgroundColor: Colors.deepPurple,
        leading: IconButton(
          icon: Icon(Icons.arrow_back),
          onPressed: () {
            if (Navigator.canPop(context)) {
              Navigator.pop(context);
            }
          },
        ),
      ),

      body: Padding(
        padding: const EdgeInsets.all(16.0),
         // تحديد الاتجاه من اليمين لليسار
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            SizedBox(height: 40),

            Align(
              alignment: Alignment.centerRight,
              child: Text(
                'سجل حساب جديد',
                style: TextStyle(
                  fontSize: 26,
                  color: Colors.deepPurple.shade800,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),

            SizedBox(height: 30),

            TextField(
              controller: _usernameController,
              decoration: InputDecoration(
                labelText: 'اسم المستخدم',
                labelStyle: TextStyle(color: Colors.deepPurple),
                focusedBorder: UnderlineInputBorder(
                  borderSide: BorderSide(color: Colors.deepPurple),
                ),
                prefixIcon: Icon(Icons.person, color: Colors.deepPurple),
              ),
            ),

            SizedBox(height: 20),

            TextField(
              controller: _passwordController,
              decoration: InputDecoration(
                labelText: 'كلمة السر',
                labelStyle: TextStyle(color: Colors.deepPurple),
                focusedBorder: UnderlineInputBorder(
                  borderSide: BorderSide(color: Colors.deepPurple),
                ),
                prefixIcon: Icon(Icons.lock, color: Colors.deepPurple),
              ),
              obscureText: true,
            ),

            SizedBox(height: 20),

            TextField(
              controller: _departmentController,
              decoration: InputDecoration(
                labelText: 'التخصص',
                labelStyle: TextStyle(color: Colors.deepPurple),
                focusedBorder: UnderlineInputBorder(
                  borderSide: BorderSide(color: Colors.deepPurple),
                ),
                prefixIcon: Icon(Icons.school, color: Colors.deepPurple),
              ),
            ),

            SizedBox(height: 40),


            ElevatedButton(
              onPressed: _register,
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.deepPurple,
                foregroundColor: Colors.white,
                minimumSize: Size(double.infinity, 50),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
              child: Text(
                'تسجيل',
                style: TextStyle(fontSize: 18),
              ),
            ),

            SizedBox(height: 20),
            TextButton(
              onPressed: () {
                Navigator.pop(context);
              },
              child: Text(
                'لديك حساب بالفعل؟ سجل دخول',
                style: TextStyle(
                  color: Colors.deepPurple,
                  fontWeight: FontWeight.bold,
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
