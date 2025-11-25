import 'package:flutter/material.dart';
import 'package:reader_app/screens/login_screen.dart';
import 'validators.dart';
import 'package:reader_app/Network/auth/auth_service.dart';
import 'package:amplify_flutter/amplify_flutter.dart';
import 'package:reader_app/core/palette.dart';

const Color primaryColor = Color(0xFF90323D); // New refined color

class SignUpForm extends StatefulWidget {
  const SignUpForm({super.key});

  @override
  State<SignUpForm> createState() => _SignUpFormState();
}

class _SignUpFormState extends State<SignUpForm> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  final _confirmPasswordController = TextEditingController();
  bool _agreedToPolicy = false;
  bool _isLoading = false;

  @override
  void dispose() {
    _nameController.dispose();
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
                ElevatedButton(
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

  @override
  Widget build(BuildContext context) {
    return Form(
      key: _formKey,
      child: Column(
        children: [
          TextFormField(
            controller: _nameController,
            textAlign: TextAlign.right,
            decoration: InputDecoration(labelText: 'الاسم'),
            validator: validateName,
          ),
          const SizedBox(height: 14),
          TextFormField(
            controller: _emailController,
            textAlign: TextAlign.right,
            keyboardType: TextInputType.emailAddress,
            decoration: InputDecoration(
              labelText: 'البريد الإلكتروني',
            ),
            validator: validateEmail,
          ),
          const SizedBox(height: 14),
          TextFormField(
            controller: _passwordController,
            textAlign: TextAlign.right,
            obscureText: true,
            decoration: InputDecoration(labelText: 'كلمة المرور'),
            validator: validatePassword,
          ),
          const SizedBox(height: 14),
          TextFormField(
            controller: _confirmPasswordController,
            textAlign: TextAlign.right,
            obscureText: true,
            decoration: InputDecoration(labelText: 'تأكيد كلمة المرور'),
            validator: (value) =>
                validateConfirmPassword(value, _passwordController.text),
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              Checkbox(
                value: _agreedToPolicy,
                onChanged: (value) {
                  setState(() => _agreedToPolicy = value ?? false);
                },
                materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
              ),
              Expanded(
                child: Text(
                  'أوافق على الشروط والأحكام وسياسة الخصوصية',
                  style: Theme.of(context).textTheme.bodySmall,
                ),
              ),
            ],
          ),
          const SizedBox(height: 18),
          ElevatedButton(
            onPressed: _isLoading ? null : (_agreedToPolicy ? _submit : null),
            style: ElevatedButton.styleFrom(
              backgroundColor:
                  _agreedToPolicy ? BookPalette.forest : Colors.grey.shade300,
              foregroundColor:
                  _agreedToPolicy ? Colors.white : Colors.grey.shade600,
              elevation: _agreedToPolicy ? 8 : 0,
              shadowColor: _agreedToPolicy
                  ? BookPalette.forest.withOpacity(0.3)
                  : Colors.transparent,
            ),
            child: _isLoading
                ? const SizedBox(
                    width: 22,
                    height: 22,
                    child: CircularProgressIndicator(),
                  )
                : Text(
                    'إنشاء حساب',
                  ),
          ),
          const SizedBox(height: 14),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                'هل لديك حساب بالفعل؟ ',
                style: Theme.of(context).textTheme.bodySmall,
              ),
              TextButton(
                onPressed: () => Navigator.pushReplacement(
                  context,
                  MaterialPageRoute(builder: (_) => const LoginScreen()),
                ),
                child: Text(
                  'سجل دخول',
                  style: Theme.of(context).textTheme.bodySmall!.copyWith(
                        fontWeight: FontWeight.bold,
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
