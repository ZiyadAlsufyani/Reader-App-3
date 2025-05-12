import 'package:flutter/material.dart';
import '../widgets/auth/signup_form.dart';

class SignUpScreen extends StatelessWidget {
  const SignUpScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Padding(
          padding: EdgeInsets.all(24.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                'سجل معنا!',
                style: Theme.of(context).textTheme.headlineLarge,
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
