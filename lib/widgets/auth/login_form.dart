import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:reader_app/providers/user_provider.dart';
import 'package:reader_app/screens/forgot_password_screen.dart';
import 'package:reader_app/screens/signup_screen.dart';
import 'package:reader_app/widgets/common/main_button.dart';
import './validators.dart';
import 'package:collection/collection.dart';
import 'package:reader_app/data/User.dart';
import 'package:reader_app/screens/main_screen.dart';

class LoginForm extends StatefulWidget {
  const LoginForm({super.key});

  @override
  _LoginFormState createState() => _LoginFormState();
}

class _LoginFormState extends State<LoginForm> {
  final _formKey = GlobalKey<FormState>();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();

  void _submit() {
    User? matchedUser = users.firstWhereOrNull(
      (user) =>
          user.email == _emailController.text &&
          user.password == _passwordController.text,
    );

    if (matchedUser != null) {
      Provider.of<UserProvider>(context, listen: false).setUser(matchedUser);
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (_) => const MainScreen()),
      );
    } else {
      // failure
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('البريد الإلكتروني أو كلمة المرور غير صحيحة'),
          backgroundColor: Colors.red,
        ),
      );
    }
  }

  InputDecoration _inputDecoration(String label) {
    return InputDecoration(
      labelText: label,
      floatingLabelBehavior: FloatingLabelBehavior.auto,
      filled: true,
      fillColor: Colors.white,
      contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: BorderSide(color: Colors.grey.shade300),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: const BorderSide(color: Color(0xFF3E4C59), width: 2),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Form(
      key: _formKey,
      child: Column(
        children: [
          TextFormField(
            controller: _emailController,
            textAlign: TextAlign.right,
            keyboardType: TextInputType.emailAddress,
            decoration: _inputDecoration('البريد الإلكتروني'),
            validator: validateEmail,
          ),
          const SizedBox(height: 16),
          TextFormField(
            controller: _passwordController,
            textAlign: TextAlign.right,
            obscureText: true,
            decoration: _inputDecoration('كلمة المرور'),
            validator: validatePassword,
          ),
          const SizedBox(height: 8),
          Align(
            alignment: Alignment.centerRight,
            child: TextButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => const ForgotPasswordScreen(),
                  ),
                );
              },
              child: const Text(
                'نسيت كلمة المرور؟',
                style: TextStyle(
                  fontSize: 14,
                  color: Color(0xFF3E4C59),
                ),
              ),
            ),
          ),
          const SizedBox(height: 24),
          MainButton(title: 'تسجيل دخول', onPressed: _submit),
          const SizedBox(height: 24),
          TextButton(
              onPressed: () => Navigator.push(
                    context,
                    MaterialPageRoute(builder: (_) => const SignUpScreen()),
                  ),
              child: const Text(
                'ليس لديك حساب؟ سجل الآن',
                style: TextStyle(
                  fontSize: 16,
                  color: Colors.black87,
                ),
              )),
        ],
      ),
    );
  }
}
