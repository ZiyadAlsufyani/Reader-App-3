import 'package:flutter/material.dart';
import 'package:reader_app/screens/forgot_password_screen.dart';
import 'package:reader_app/screens/main_screen.dart';
import 'package:reader_app/screens/signup_screen.dart';
import 'validators.dart';
import 'package:reader_app/core/palette.dart';
import 'auth_service.dart';
import 'package:amplify_flutter/amplify_flutter.dart';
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
      fillColor: Colors.grey.shade50,
      contentPadding: const EdgeInsets.symmetric(horizontal: 18, vertical: 16),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: BorderSide(color: Colors.grey.shade200),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: const BorderSide(color: BookPalette.forest, width: 2),
      ),
      errorBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: const BorderSide(color: BookPalette.error, width: 1),
      ),
      focusedErrorBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: const BorderSide(color: BookPalette.error, width: 2),
      ),
      labelStyle: TextStyle(
        color: Colors.grey.shade600,
        fontSize: 15,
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
              child: const Text(
                'نسيت كلمة المرور؟',
                style: TextStyle(
                  fontSize: 13,
                  color: BookPalette.forest,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),
          ),
          const SizedBox(height: 24),
          SizedBox(
            width: double.infinity,
            height: 52,
            child: ElevatedButton(
              onPressed: _isLoading ? null : _submit,
              style: ElevatedButton.styleFrom(
                backgroundColor: BookPalette.forest,
                foregroundColor: Colors.white,
                elevation: 8,
                shadowColor: BookPalette.forest.withOpacity(0.3),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
              child: _isLoading
                  ? const SizedBox(
                      width: 22,
                      height: 22,
                      child: CircularProgressIndicator(
                        color: Colors.white,
                        strokeWidth: 2,
                      ),
                    )
                  : const Text(
                      'تسجيل دخول',
                      style: TextStyle(
                        fontSize: 17,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
            ),
          ),
          const SizedBox(height: 18),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                'ليس لديك حساب؟ ',
                style: TextStyle(
                  fontSize: 15,
                  color: Colors.grey.shade600,
                ),
              ),
              TextButton(
                onPressed: () => Navigator.pushReplacement(
                  context,
                  MaterialPageRoute(builder: (_) => const SignUpScreen()),
                ),
                child: const Text(
                  'سجل الآن',
                  style: TextStyle(
                    fontSize: 15,
                    color: BookPalette.forest,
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
