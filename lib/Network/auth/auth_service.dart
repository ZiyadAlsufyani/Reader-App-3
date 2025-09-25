import 'package:amplify_flutter/amplify_flutter.dart';
import 'package:amplify_auth_cognito/amplify_auth_cognito.dart';
import 'package:reader_app/models/User.dart';
import 'package:reader_app/Network/API/api_service.dart';
import 'package:reader_app/services/analytics_service.dart';

/// Signs a user up with a username, password, and email. The required
/// attributes may be different depending on your app's configuration.
Future<void> signUpUser({
  required String email,
  required String givenName,
  required String password,
}) async {
  try {
    final userAttributes = {
      AuthUserAttributeKey.email: email,
      AuthUserAttributeKey.givenName: givenName,
    };
    final result = await Amplify.Auth.signUp(
      username: email,
      password: password,
      options: SignUpOptions(
        userAttributes: userAttributes,
      ),
    );
    await _handleSignUpResult(result);

    // Identify user in Analytics after successful sign up
    if (result.nextStep.signUpStep == AuthSignUpStep.done) {
      await _identifyUser();
      // Track sign up with email/password method
      await AnalyticsService().trackSignUp('email_password');
    }
  } on AuthException catch (e) {
    safePrint('Error signing up user: ${e.message}');
    rethrow;
  }
}

Future<void> _handleSignUpResult(SignUpResult result) async {
  switch (result.nextStep.signUpStep) {
    case AuthSignUpStep.confirmSignUp:
      final codeDeliveryDetails = result.nextStep.codeDeliveryDetails!;
      _handleCodeDelivery(codeDeliveryDetails);
      break;
    case AuthSignUpStep.done:
      safePrint('Sign up is complete');
      break;
  }
}

Future<bool> confirmSignUp({
  required String email,
  required String confirmationCode,
}) async {
  try {
    final result = await Amplify.Auth.confirmSignUp(
      username: email,
      confirmationCode: confirmationCode,
    );

    return result.isSignUpComplete;
  } on AuthException catch (e) {
    safePrint('Error confirming sign up: ${e.message}');
    rethrow;
  }
}

Future<SignInResult> signInUser({
  required String email,
  required String password,
}) async {
  try {
    final result = await Amplify.Auth.signIn(
      username: email,
      password: password,
    );

    if (result.isSignedIn) {
      try {
        // Try to create user record - this will only succeed for first-time users
        // since the User model has owner-based authorization
        await initializeUserRecord();
        // Identify user in Analytics after successful sign in
        await _identifyUser();
        // Track login with email/password method
        await AnalyticsService().trackLogin('email_password');
      } catch (e) {
        // If the user record already exists, this will fail silently
        safePrint('User record may already exist: $e');
        // Still track login even if user record already exists
        await AnalyticsService().trackLogin('email_password');
      }
    }

    return result;
  } on AuthException catch (e) {
    safePrint('Error signing in: ${e.message}');
    rethrow;
  }
}

Future<void> signOutCurrentUser() async {
  final result = await Amplify.Auth.signOut();
  if (result is CognitoCompleteSignOut) {
    safePrint('Sign out completed successfully');
  } else if (result is CognitoFailedSignOut) {
    safePrint('Error signing user out: ${result.exception.message}');
  }
}

/// Signs in user with Google using Amplify Auth Social Sign-In
Future<void> socialSignIn() async {
  try {
    final result = await Amplify.Auth.signInWithWebUI(
      provider: AuthProvider.google,
    );
    safePrint('Sign in result: $result');
    
    // If sign-in is successful, initialize user record and identify user in Analytics
    if (result.isSignedIn) {
      try {
        // Try to create user record - this will only succeed for first-time users
        await initializeUserRecord();
        // Identify user in Analytics after successful sign in
        await _identifyUser();
        // Track login with Google method
        await AnalyticsService().trackLogin('google');
      } catch (e) {
        // If the user record already exists, this will fail silently
        safePrint('User record may already exist: $e');
        // Still track login even if user record already exists
        await AnalyticsService().trackLogin('google');
      }
    }
  } on AuthException catch (e) {
    safePrint('Error signing in: ${e.message}');
    rethrow;
  }
}

void _handleCodeDelivery(AuthCodeDeliveryDetails codeDeliveryDetails) {
  safePrint(
    'A confirmation code has been sent to ${codeDeliveryDetails.destination}. '
    'Please check your ${codeDeliveryDetails.deliveryMedium.name} for the code.',
  );
}

Future<void> resetPassword(String username) async {
  try {
    final result = await Amplify.Auth.resetPassword(
      username: username,
    );
    await _handleResetPasswordResult(result);
  } on AuthException catch (e) {
    safePrint('Error resetting password: ${e.message}');
    rethrow; // Re-throw the exception so the UI can handle it properly
  }
}

Future<void> _handleResetPasswordResult(ResetPasswordResult result) async {
  switch (result.nextStep.updateStep) {
    case AuthResetPasswordStep.confirmResetPasswordWithCode:
      final codeDeliveryDetails = result.nextStep.codeDeliveryDetails!;
      _handleCodeDelivery(codeDeliveryDetails);
      break;
    case AuthResetPasswordStep.done:
      safePrint('Successfully reset password');
      break;
  }
}

Future<void> confirmResetPassword({
  required String email,
  required String newPassword,
  required String confirmationCode,
}) async {
  try {
    final result = await Amplify.Auth.confirmResetPassword(
      username: email,
      newPassword: newPassword,
      confirmationCode: confirmationCode,
    );
    safePrint('Password reset complete: ${result.isPasswordReset}');
  } on AuthException catch (e) {
    safePrint('Error resetting password: ${e.message}');
    rethrow; // Re-throw the exception so the UI can handle it properly
  }
}

Future<void> _createUserRecord(
  String userId,
  String email,
  String givenName,
) async {
  try {
    final user = User(
      id: userId,
      email: email,
      givenName: givenName,
      dailyStreak: 0,
      lastActive: TemporalDateTime.now(),
    );

    final createdUser = await ApiService.createUser(user);
    safePrint('User record created in AppSync: $createdUser');
  } catch (e) {
    safePrint('Error creating user record: $e');
    throw Exception('Failed to create user record');
  }
}

Future<void> initializeUserRecord() async {
  try {
    // 1. Get the current authenticated user
    final cognitoPlugin = Amplify.Auth.getPlugin(
      AmplifyAuthCognito.pluginKey,
    );
    final currentUser = await cognitoPlugin.getCurrentUser();
    final userId = currentUser.userId;

    // 2. Try to fetch an existing User with that id
    final existingUser = await ApiService.getUserById(userId);

    if (existingUser != null) {
      // A record already exists – no need to create one.
      safePrint('User record already exists in AppSync: $existingUser');
      return;
    }

    // 3. No existing record, so fetch attributes and create the record
    final attributes = await Amplify.Auth.fetchUserAttributes();
    
    final email = attributes
        .firstWhere(
            (attr) => attr.userAttributeKey == AuthUserAttributeKey.email)
        .value;
    final givenName = attributes
        .firstWhere(
            (attr) => attr.userAttributeKey == AuthUserAttributeKey.givenName)
        .value;

    await _createUserRecord(
      userId,
      email,
      givenName,
    );
    
    // Track sign up with Google since this is called during social sign-in for new users
    await AnalyticsService().trackSignUp('google');
  } catch (e) {
    safePrint('Error initializing user record: $e');
    rethrow;
  }
}

/// Identifies the user in Analytics with their attributes
Future<void> _identifyUser() async {
  try {
    final userAttributes = await Amplify.Auth.fetchUserAttributes();

    // Get the current user ID
    final cognitoPlugin = Amplify.Auth.getPlugin(AmplifyAuthCognito.pluginKey);
    final currentUser = await cognitoPlugin.getCurrentUser();

    // Get user attributes
    final email = userAttributes
        .firstWhere(
            (element) => element.userAttributeKey == AuthUserAttributeKey.email)
        .value;
    final givenName = userAttributes
        .firstWhere((element) =>
            element.userAttributeKey == AuthUserAttributeKey.givenName)
        .value;

    // Create user profile
    final userProfile = UserProfile(
        name: givenName,
        email: email,
        location: const UserProfileLocation(
          country: 'SA', // Saudi Arabia
        ));

    // Record user identification
    await Amplify.Analytics.identifyUser(
      userId: currentUser.userId,
      userProfile: userProfile,
    );

    safePrint('Successfully identified user in Analytics');
  } catch (e) {
    safePrint('Error identifying user: $e');
  }
}
