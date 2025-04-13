import 'package:flutter/material.dart';
import '../widgets/auth/reset_password_form.dart';

class ResetPasswordScreen extends StatelessWidget {
  const ResetPasswordScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color(0xFF3E4C59),
        title: const Text('إعادة تعيين كلمة المرور'),
        centerTitle: true,
      ),
      body: const Center(
        child: SingleChildScrollView(
          padding: EdgeInsets.all(24.0),
          child: ResetPasswordForm(),
        ),
      ),
    );
  }
}