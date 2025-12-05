import 'package:flutter/material.dart';

class HomePage extends StatelessWidget {
  final String username;
  HomePage({required this.username});

  @override
  Widget build(BuildContext context) {
    return Directionality(
        textDirection: TextDirection.rtl,
        child: Scaffold(

          appBar: AppBar(
            title: Text('Home Page'),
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

          body: Center(
            child: Text('مرحباً، $username!', style: TextStyle(fontSize: 24)),
          ),
        ),
    );
  }
}
