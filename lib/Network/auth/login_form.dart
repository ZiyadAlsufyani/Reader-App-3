import 'package:flutter/material.dart';
import 'package:reader_app/screens/forgot_password_screen.dart';
import 'package:reader_app/screens/main_screen.dart';
import 'package:reader_app/screens/signup_screen.dart';
import 'package:reader_app/services/analytics_service.dart';
import 'validators.dart';

import 'auth_service.dart';
import 'package:amplify_flutter/amplify_flutter.dart';
import 'package:reader_app/providers/user_provider.dart';
import 'package:provider/provider.dart';

class LoginForm extends StatefulWidget {
  const LoginForm({super.key});

  @override
  State<LoginForm> createState() => _LoginFormState();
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
          await AnalyticsService().trackLogin('email_password');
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
      labelStyle: TextStyle(
        color: Colors.grey.shade600,
        fontSize: 15,
      ),
      floatingLabelBehavior: FloatingLabelBehavior.auto,
      filled: true,
      fillColor: Colors.grey.shade50,
      contentPadding: const EdgeInsets.symmetric(horizontal: 18, vertical: 16),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: BorderSide(color: Colors.grey.shade200),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: BorderSide(color: Theme.of(context).primaryColor, width: 2),
      ),
      errorBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: BorderSide(color: Theme.of(context).colorScheme.error, width: 1),
      ),
      focusedErrorBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: BorderSide(color: Theme.of(context).colorScheme.error, width: 2),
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
            style: const TextStyle(fontSize: 15),
          ),
          const SizedBox(height: 18),
          TextFormField(
            controller: _passwordController,
            textAlign: TextAlign.right,
            obscureText: true,
            decoration: _inputDecoration('كلمة المرور'),
            validator: validateLoginPassword,
            style: const TextStyle(fontSize: 15),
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
              child: Text(
                'نسيت كلمة المرور؟',
                style: Theme.of(context).textTheme.bodySmall,
              ),
            ),
          ),
          const SizedBox(height: 24),
          ElevatedButton(
            onPressed: _isLoading ? null : _submit,
            style: ElevatedButton.styleFrom(
              backgroundColor: Theme.of(context).primaryColor,
              shadowColor: Theme.of(context).primaryColor.withOpacity(0.3),
            ),
            child:
                _isLoading ? CircularProgressIndicator() : Text('تسجيل دخول'),
          ),
          const SizedBox(height: 18),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                'ليس لديك حساب؟ ',
                style: Theme.of(context).textTheme.bodySmall,
              ),
              TextButton(
                onPressed: () => Navigator.pushReplacement(
                  context,
                  MaterialPageRoute(builder: (_) => const SignUpScreen()),
                ),
                child: Text(
                  'سجل الآن',
                  style: Theme.of(context).textTheme.bodySmall!.copyWith(
                        fontWeight: FontWeight.w600,
                      ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
