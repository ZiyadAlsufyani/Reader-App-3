String? validateName(String? value) {
  if (value == null || value.trim().isEmpty) return 'يرجى إدخال الاسم';
  return null;
}

String? validateEmail(String? value) {
  if (value == null || value.trim().isEmpty) {
    return 'يرجى إدخال البريد الإلكتروني';
  }
  final emailRegex = RegExp(r'^[^@]+@[^@]+\.[^@]+');
  if (!emailRegex.hasMatch(value)) return 'بريد إلكتروني غير صالح';
  return null;
}

String? validatePassword(String? value) {
  if (value == null || value.isEmpty) return 'يرجى إدخال كلمة المرور';
  if (value.length < 6) return 'كلمة المرور يجب أن تكون 6 أحرف على الأقل';
  return null;
}

String? validateConfirmPassword(String? value, String originalPassword) {
  if (value == null || value.isEmpty) return 'يرجى تأكيد كلمة المرور';
  if (value != originalPassword) return 'كلمتا المرور غير متطابقتين';
  return null;
}
