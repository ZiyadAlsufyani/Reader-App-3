import 'package:flutter/material.dart';
import '../widgets/auth/signup_form.dart';

class SignUpScreen extends StatelessWidget {
  const SignUpScreen({super.key});

  @override
  Widget build(BuildContext context) {
<<<<<<< HEAD
    return const Scaffold(
=======
    return Scaffold(
      backgroundColor: Color(0xFFE0DDCF),
>>>>>>> 7bc58c3 (some pages added)
      body: Center(
        child: SingleChildScrollView(
          padding: EdgeInsets.all(24.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'سجل معنا!',
                style: TextStyle(
                  fontSize: 30,
                  fontWeight: FontWeight.w700,
                  color: Color(0xFF3E4C59),
                  height: 1.4,
                ),
              ),
              SizedBox(height: 8),
              // Text(
              //   'دخل بياناتك',
              //   style: TextStyle(fontSize: 16, color: Colors.grey[700]),
              // ),
              SizedBox(height: 32),
              SignUpForm(),
            ],
          ),
        ),
      ),
    );
  }
}
