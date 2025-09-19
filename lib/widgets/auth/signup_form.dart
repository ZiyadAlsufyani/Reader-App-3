import 'package:flutter/material.dart';
import 'package:reader_app/screens/login_screen.dart';
import 'package:reader_app/Network/auth/validators.dart';
import 'package:reader_app/Network/auth/auth_service.dart';
import 'package:amplify_flutter/amplify_flutter.dart';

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
      fillColor: Colors.grey.shade50,
      contentPadding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(10),
        borderSide: BorderSide(color: Colors.grey.shade200),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(10),
        borderSide: const BorderSide(color: Color(0xFFff9a9e), width: 2),
      ),
      errorBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(10),
        borderSide: const BorderSide(color: Color(0xFFff6b6b), width: 1),
      ),
      focusedErrorBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(10),
        borderSide: const BorderSide(color: Color(0xFFff6b6b), width: 2),
      ),
      labelStyle: TextStyle(
        color: Colors.grey.shade600,
        fontSize: 12,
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
            decoration: _inputDecoration('الاسم'),
            validator: validateName,
            style: const TextStyle(fontSize: 12),
          ),
          const SizedBox(height: 12),
          TextFormField(
            controller: _usernameController,
            textAlign: TextAlign.right,
            decoration: _inputDecoration('اسم المستخدم'),
            validator: validateUsername,
            style: const TextStyle(fontSize: 12),
          ),
          const SizedBox(height: 12),
          TextFormField(
            controller: _emailController,
            textAlign: TextAlign.right,
            keyboardType: TextInputType.emailAddress,
            decoration: _inputDecoration('البريد الإلكتروني'),
            validator: validateEmail,
            style: const TextStyle(fontSize: 12),
          ),
          const SizedBox(height: 12),
          TextFormField(
            controller: _passwordController,
            textAlign: TextAlign.right,
            obscureText: true,
            decoration: _inputDecoration('كلمة المرور'),
            validator: validatePassword,
            style: const TextStyle(fontSize: 12),
          ),
          const SizedBox(height: 12),
          TextFormField(
            controller: _confirmPasswordController,
            textAlign: TextAlign.right,
            obscureText: true,
            decoration: _inputDecoration('تأكيد كلمة المرور'),
            validator: (value) =>
                validateConfirmPassword(value, _passwordController.text),
            style: const TextStyle(fontSize: 12),
          ),
          const SizedBox(height: 12),
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Checkbox(
                value: _agreedToPolicy,
                onChanged: (value) {
                  setState(() => _agreedToPolicy = value ?? false);
                },
                activeColor: const Color(0xFFff9a9e),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(3),
                ),
                materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
              ),
              Expanded(
                child: Padding(
                  padding: const EdgeInsets.only(top: 8),
                  child: Text(
                    'أوافق على الشروط والأحكام وسياسة الخصوصية',
                    style: TextStyle(
                      fontSize: 10,
                      color: Colors.grey.shade700,
                      height: 1.3,
                    ),
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          SizedBox(
            width: double.infinity,
            height: 44,
            child: ElevatedButton(
              onPressed: _isLoading ? null : (_agreedToPolicy ? _submit : null),
              style: ElevatedButton.styleFrom(
                backgroundColor: _agreedToPolicy
                    ? const Color(0xFFff9a9e)
                    : Colors.grey.shade300,
                foregroundColor:
                    _agreedToPolicy ? Colors.white : Colors.grey.shade600,
                elevation: _agreedToPolicy ? 6 : 0,
                shadowColor: _agreedToPolicy
                    ? const Color(0xFFff9a9e).withOpacity(0.3)
                    : Colors.transparent,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
              child: _isLoading
                  ? const SizedBox(
                      width: 20,
                      height: 20,
                      child: CircularProgressIndicator(
                        color: Colors.white,
                        strokeWidth: 2,
                      ),
                    )
                  : Text(
                      'إنشاء حساب',
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w600,
                        color: _agreedToPolicy
                            ? Colors.white
                            : Colors.grey.shade600,
                      ),
                    ),
            ),
          ),
          const SizedBox(height: 12),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                'هل لديك حساب بالفعل؟ ',
                style: TextStyle(
                  fontSize: 12,
                  color: Colors.grey.shade600,
                ),
              ),
              TextButton(
                onPressed: () => Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => const LoginScreen()),
                ),
                child: const Text(
                  'سجل دخول',
                  style: TextStyle(
                    fontSize: 12,
                    color: Color(0xFFff9a9e),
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
