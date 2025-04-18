import 'package:flutter/material.dart';
import 'package:reader_app/core/constants/constants.dart';
import 'package:reader_app/screens/login_screen.dart';
import 'package:reader_app/widgets/auth/login_form.dart';
import 'package:reader_app/widgets/auth/validators.dart';
import 'package:reader_app/widgets/common/main_button.dart';
import 'package:reader_app/widgets/common/pop_up_message.dart';

class ForgotPasswordScreen extends StatelessWidget {
  const ForgotPasswordScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final _emailController = TextEditingController();
    final _formKey = GlobalKey<FormState>();

    return Scaffold(
      body: Center(
        child: SingleChildScrollView(
          padding: EdgeInsets.all(24.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'نسيت كلمة مرورك؟',
                style: TextStyle(
                  fontSize: 28,
                  fontWeight: FontWeight.bold,
                  color: Constants.primaryButtonColor,
                ),
              ),
              SizedBox(height: 20),
              Form(
                child: Column(children: [
                  TextFormField(
                    controller: _emailController,
                    textAlign: TextAlign.right,
                    keyboardType: TextInputType.emailAddress,
                    decoration: _inputDecoration('البريد الإلكتروني'),
                    validator: validateEmail,
                  ),
                  const SizedBox(height: 24),
                  MainButton(
                      title: 'أرسل كود التحقق',
                      onPressed: () {
                        PopUpMessage.show(context,
                            'تم إرسال كود التحقق إلى بريدك الإلكتروني');
                        if (_formKey.currentState!.validate()) {
                          //TODO: Add your email validation logic here
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(
                                content: Text(
                                    'Reset link sent to ${_emailController.text}')),
                          );
                        }
                      }),
                ]),
              ),
              const SizedBox(height: 24),
              Center(
                child: TextButton(
                    onPressed: () => Navigator.pushReplacement(
                          context,
                          MaterialPageRoute(
                              builder: (_) => const LoginScreen()),
                        ),
                    child: const Text(
                      'الرجوع إلى تسجيل الدخول',
                      style: TextStyle(
                        fontSize: 16,
                        color: Colors.black87,
                      ),
                    )),
              ),
            ],
          ),
        ),
      ),
    );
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
}
