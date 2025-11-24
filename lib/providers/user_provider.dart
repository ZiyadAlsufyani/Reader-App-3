import 'package:flutter/material.dart';
import 'package:amplify_flutter/amplify_flutter.dart';
import 'package:reader_app/services/analytics_service.dart';
import '../models/User.dart';
import '../Network/API/api_service.dart';
import 'package:amplify_auth_cognito/amplify_auth_cognito.dart';

class UserProvider extends ChangeNotifier {
  User? _user;
  bool _isLoading = false;

  User? get user => _user;
  bool get isLoading => _isLoading;

  Future<void> loadUser() async {
    _isLoading = true;
    notifyListeners();

    try {
      // Get the current authenticated user's ID
      final cognitoPlugin =
          Amplify.Auth.getPlugin(AmplifyAuthCognito.pluginKey);
      final currentUser = await cognitoPlugin.getCurrentUser();
      final userId = currentUser.userId;

      // Fetch user data from AppSync
      final userData = await ApiService.getUserById(userId);
      _user = userData;

      if (_user != null) {
        await AnalyticsService().identifyUser(
          userId,
          email: _user!
              .email, 
          name: _user!.givenName,
        );
      }
    } catch (e) {
      safePrint('Error loading user data: $e');
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<void> updateUserData(User updatedUser) async {
    try {
      final updatedUserData = await ApiService.updateUser(updatedUser);
      _user = updatedUserData;
      notifyListeners();
    } catch (e) {
      safePrint('Error updating user data: $e');
      rethrow;
    }
  }

  void clearUser() {
    _user = null;
    notifyListeners();
  }
}
