String? validateName(String? value) {
  if (value == null || value.isEmpty) {
    return 'الرجاء إدخال الاسم';
  }
  return null;
}

String? validateUsername(String? value) {
  if (value == null || value.isEmpty) {
    return 'الرجاء إدخال اسم المستخدم';
  }
  if (value.length < 3) {
    return 'يجب أن يكون اسم المستخدم 3 أحرف على الأقل';
  }
  return null;
}

String? validateEmail(String? value) {
  if (value == null || value.isEmpty) {
    return 'الرجاء إدخال البريد الإلكتروني';
  }
  if (!RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$').hasMatch(value)) {
    return 'الرجاء إدخال بريد إلكتروني صحيح';
  }
  return null;
}

String? validatePassword(String? value) {
  if (value == null || value.isEmpty) {
    return 'الرجاء إدخال كلمة المرور';
  }
  if (value.length < 8) {
    return 'يجب أن تكون كلمة المرور 8 أحرف على الأقل';
  }
  if (!RegExp(r'(?=.*[a-z])').hasMatch(value)) {
    return 'يجب أن تحتوي كلمة المرور على حرف صغير واحد على الأقل';
  }
  if (!RegExp(r'(?=.*[A-Z])').hasMatch(value)) {
    return 'يجب أن تحتوي كلمة المرور على حرف كبير واحد على الأقل';
  }
  if (!RegExp(r'(?=.*\d)').hasMatch(value)) {
    return 'يجب أن تحتوي كلمة المرور على رقم واحد على الأقل';
  }
  if (!RegExp(r'(?=.*[@$!%*?&])').hasMatch(value)) {
    return 'يجب أن تحتوي كلمة المرور على رمز خاص واحد على الأقل';
  }
  return null;
}

String? validateConfirmPassword(String? value, String password) {
  if (value == null || value.isEmpty) {
    return 'الرجاء تأكيد كلمة المرور';
  }
  if (value != password) {
    return 'كلمة المرور غير متطابقة';
  }
  return null;
}

String? validateLoginEmail(String? value) {
  if (value == null || value.isEmpty) {
    return 'الرجاء إدخال البريد الإلكتروني';
  }
  if (!RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$').hasMatch(value)) {
    return 'الرجاء إدخال بريد إلكتروني صحيح';
  }
  return null;
}

String? validateLoginPassword(String? value) {
  if (value == null || value.isEmpty) {
    return 'الرجاء إدخال كلمة المرور';
  }
  return null;
}
