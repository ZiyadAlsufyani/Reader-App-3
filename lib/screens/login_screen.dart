import 'package:flutter/material.dart';
import '../widgets/auth/login_form.dart';

class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      // appBar: AppBar(
      //   backgroundColor: Color(0xFF3E4C59),
      //   title: Text('تسجيل الدخول'),
      //   centerTitle: true,
      // ),
      body: Center(
        child: Padding(
          padding: EdgeInsets.all(24.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                'مرحباً بعودتك!',
                style: TextStyle(
                  fontSize: 28,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF3E4C59),
                ),
              ),
              SizedBox(height: 16),
              // Text(
              //   'أدخل بريدك الإلكتروني وكلمة المرور لتسجيل الدخول.',
              //   style: TextStyle(fontSize: 16, color: Colors.grey[700]),
              // ),
              // SizedBox(height: 32),
              LoginForm(),
            ],
          ),
        ),
      ),
    );
  }
}
