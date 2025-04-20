import 'package:flutter/material.dart';
import 'package:reader_app/core/constants/constants.dart';
import 'package:reader_app/screens/login_screen.dart';
import 'package:reader_app/screens/main_screen.dart';
import './validators.dart';
import 'package:reader_app/widgets/auth/auth_service.dart';
import 'package:amplify_flutter/amplify_flutter.dart';
import '../../screens/login_screen.dart';

const Color primaryColor = Color(0xFF90323D); // New refined color

class SignUpForm extends StatefulWidget {
  const SignUpForm({super.key});

  @override
  _SignUpFormState createState() => _SignUpFormState();
}

class _SignUpFormState extends State<SignUpForm> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _usernameController = TextEditingController(); // Add this line
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  final _confirmPasswordController = TextEditingController();
  bool _agreedToPolicy = false;
  bool _isLoading = false;

  @override
  void dispose() {
    _nameController.dispose();
    _usernameController.dispose(); // Add this line
    _emailController.dispose();
    _passwordController.dispose();
    _confirmPasswordController.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    if (!_agreedToPolicy) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('يجب الموافقة على الشروط والأحكام')),
      );
      return;
    }

    if (_formKey.currentState!.validate()) {
      setState(() {
        _isLoading = true;
      });

      try {
        await signUpUser(
          email: _emailController.text.trim(),
          username: _usernameController.text.trim(),
          givenName: _nameController.text.trim(),
          password: _passwordController.text,
        );

        String? code;
        if (mounted) {
          code = await showDialog<String>(
            context: context,
            barrierDismissible: false,
            builder: (context) => AlertDialog(
              title: const Text('تأكيد البريد الإلكتروني'),
              content: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Text('تم إرسال رمز التأكيد إلى بريدك الإلكتروني'),
                  TextField(
                    textAlign: TextAlign.center,
                    decoration: const InputDecoration(
                      hintText: 'أدخل رمز التأكيد',
                    ),
                    onChanged: (value) => code = value,
                  ),
                ],
              ),
              actions: [
                TextButton(
                  onPressed: () => Navigator.of(context).pop(code),
                  child: const Text('تأكيد'),
                ),
              ],
            ),
          );

          if (code != null && mounted) {
            final success = await confirmSignUp(
              email: _emailController.text.trim(),
              confirmationCode: code ?? '',
            );

            if (success && mounted) {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('تم تأكيد حسابك بنجاح')),
              );
              Navigator.of(context).pushReplacement(
                MaterialPageRoute(builder: (context) => const LoginScreen()),
              );
            }
          }
        }
      } on AuthException catch (e) {
        String errorMessage = 'خطأ في التسجيل';
        
        if (e.message.contains('UsernameExistsException')) {
          errorMessage = 'البريد الإلكتروني مسجل مسبقاً';
        } else if (e.message.contains('InvalidPasswordException')) {
          errorMessage = 'كلمة المرور غير صالحة';
        }

        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text(errorMessage)),
          );
        }
      } finally {
        if (mounted) {
          setState(() {
            _isLoading = false;
          });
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
        borderSide: BorderSide(color: Colors.white),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: const BorderSide(color: primaryColor, width: 2),
      ),
      errorBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: const BorderSide(color: Colors.red),
      ),
      focusedErrorBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: const BorderSide(color: Colors.red),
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
            controller: _nameController,
            textAlign: TextAlign.right,
            decoration: _inputDecoration('الاسم '),
            validator: validateName,
          ),
          const SizedBox(height: 16),
          TextFormField(
            controller: _usernameController,
            textAlign: TextAlign.right,
            decoration: _inputDecoration('اسم المستخدم'),
            validator: validateUsername,
          ),
          const SizedBox(height: 16),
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
          const SizedBox(height: 16),
          TextFormField(
            controller: _confirmPasswordController,
            textAlign: TextAlign.right,
            obscureText: true,
            decoration: _inputDecoration('تأكيد كلمة المرور'),
            validator: (value) => validateConfirmPassword(value, _passwordController.text),
          ),
          const SizedBox(height: 16),
          Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Checkbox(
                value: _agreedToPolicy,
                onChanged: (value) {
                  setState(() => _agreedToPolicy = value ?? false);
                },
                activeColor: Constants.primaryButtonColor,
              ),
              const Expanded(
                child: Text(
                  'أوافق على الشروط والأحكام',
                  overflow: TextOverflow.ellipsis,
                  maxLines: 2,
                ),
              ),
            ],
          ),
          const SizedBox(height: 24),
          SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              onPressed: _agreedToPolicy
                  ? () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (_) => const MainScreen()),
                      );
                    }
                  : null,
              style: ElevatedButton.styleFrom(
                backgroundColor: _agreedToPolicy
                    ? Constants.primaryButtonColor
                    : Colors.grey.shade300,
                padding: const EdgeInsets.symmetric(vertical: 16),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
              child: _isLoading
                  ? const CircularProgressIndicator(color: Colors.white)
                  : Text(
                      'إنشاء حساب',
                      style: TextStyle(
                        fontSize: 16,
                        color: _agreedToPolicy ? Colors.white : Colors.black54,
                      ),
                    ),
            ),
          ),
          const SizedBox(height: 24),
          TextButton(
              onPressed: () => Navigator.push(
                    context,
                    MaterialPageRoute(builder: (_) => const LoginScreen()),
                  ),
              child: const Text(
                'هل لديك حساب بالفعل؟',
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
