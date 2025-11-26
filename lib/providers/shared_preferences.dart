import 'package:shared_preferences/shared_preferences.dart';

class SharedPref {
  static Future<SharedPreferences> prefs = SharedPreferences.getInstance();

  // set dark mode preference
  static Future<void> setDarkMode(bool value) async {
    final SharedPreferences sharedPrefs = await prefs;
    sharedPrefs.setBool('darkMode', value);
  }

  static Future<bool> isDarkMode() async {
    final SharedPreferences sharedPrefs = await prefs;
    return sharedPrefs.getBool('darkMode') ?? false; // default is light mode
  }

  // font size preference
  static Future<void> setFontSize(double value) async {
    final SharedPreferences sharedPrefs = await prefs;
    sharedPrefs.setDouble('fontSize', value);
  }

  static Future<double> getFontSize() async {
    final SharedPreferences sharedPrefs = await prefs;
    return sharedPrefs.getDouble('fontSize') ?? 1.0; // default is medium size
  }

  // Add more shared preference methods as needed
  // static method for checking whether onboarding is completed or not, if completed
  // it will not be shown again when user opens the app.
  // ***** NOT IMPLEMENTED YET IN OTHER FILES *****
  static Future<void> setOnboardingCompleted(bool value) async {
    final SharedPreferences sharedPrefs = await prefs;
    sharedPrefs.setBool('onboardingCompleted', value);
  }

  static Future<bool> isOnboardingCompleted() async {
    final SharedPreferences sharedPrefs = await prefs;
    return sharedPrefs.getBool('onboardingCompleted') ?? false;
  }
}
