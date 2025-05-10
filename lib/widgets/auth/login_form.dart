import 'package:flutter/material.dart';
import 'package:reader_app/screens/forgot_password_screen.dart';
import 'package:reader_app/screens/signup_screen.dart';
import './validators.dart';
import './auth_service.dart';
import 'package:amplify_flutter/amplify_flutter.dart';
import '../../screens/main_screen.dart';
import 'package:reader_app/providers/user_provider.dart';
import 'package:provider/provider.dart';

class LoginForm extends StatefulWidget {
  const LoginForm({super.key});

  @override
  _LoginFormState createState() => _LoginFormState();
}

class _LoginFormState extends State<LoginForm> {
  final _formKey = GlobalKey<FormState>();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  bool _isLoading = false;

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    if (_formKey.currentState!.validate()) {
      setState(() {
        _isLoading = true;
      });

      // Show loading indicator while signing in
      showDialog(
        context: context,
        barrierDismissible: false,
        builder: (BuildContext context) {
          return const Center(
            child: CircularProgressIndicator(),
          );
        },
      );

      // Attempt to sign in the user
      try {
        final result = await signInUser(
          email: _emailController.text.trim(),
          password: _passwordController.text,
        );
        // Check if the user is signed in
        if (result.isSignedIn && mounted) {
          // Load user data after successful sign in
          await Provider.of<UserProvider>(context, listen: false).loadUser();

          // Navigate to the main screen
          if (mounted) {
            setState(() {
              _isLoading = false;
            });
            Navigator.of(context).pop();
            Navigator.of(context).pushReplacement(
              MaterialPageRoute(builder: (context) => const MainScreen()),
            );
          }
        }
      } on AuthException catch (e) {
        // Handle specific Auth exceptions
        String errorMessage = 'خطأ في تسجيل الدخول';

        if (e.message.contains('UserNotFoundException')) {
          errorMessage = 'البريد الإلكتروني غير مسجل';
        } else if (e.message.contains('NotAuthorizedException')) {
          errorMessage = 'كلمة المرور غير صحيحة';
        } else if (e.message.contains('UserNotConfirmedException')) {
          errorMessage = 'الرجاء تأكيد البريد الإلكتروني أولاً';
        }

        if (mounted) {
          setState(() {
            _isLoading = false;
          });
          Navigator.of(context).pop();
          // Show error message only if the widget is still mounted
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text(errorMessage)),
          );
        }
      }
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
            validator: validateLoginEmail,
          ),
          const SizedBox(height: 16),
          TextFormField(
            controller: _passwordController,
            textAlign: TextAlign.right,
            obscureText: true,
            decoration: _inputDecoration('كلمة المرور'),
            validator: validateLoginPassword,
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
          // MainButton(title: 'تسجيل دخول', onPressed: _submit),
          SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              onPressed: _submit,
              style: ElevatedButton.styleFrom(
                padding: const EdgeInsets.symmetric(vertical: 16),
              ),
              child: Text('تسجيل دخول'),
            ),
          ),
          const SizedBox(height: 24),
          TextButton(
              onPressed: () => Navigator.pushReplacement(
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
