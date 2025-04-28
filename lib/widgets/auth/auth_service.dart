import 'package:amplify_flutter/amplify_flutter.dart';
import 'package:amplify_auth_cognito/amplify_auth_cognito.dart';
import 'package:amplify_api/amplify_api.dart';
import 'package:reader_app/models/User.dart';

/// Signs a user up with a username, password, and email. The required
/// attributes may be different depending on your app's configuration.
Future<void> signUpUser({
  required String email,
  required String username,
  required String givenName,
  required String password,
}) async {
  try {
    final userAttributes = {
      AuthUserAttributeKey.email: email,
      AuthUserAttributeKey.givenName: givenName,
      AuthUserAttributeKey.preferredUsername: username,
      // additional attributes as needed
    };
    final result = await Amplify.Auth.signUp(
      username: email,
      password: password,
      options: SignUpOptions(
        userAttributes: userAttributes,
      ),
    );
    await _handleSignUpResult(result);
  } on AuthException catch (e) {
    safePrint('Error signing up user: ${e.message}');
    throw e;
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
    throw e;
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
      } catch (e) {
        // If the user record already exists, this will fail silently
        safePrint('User record may already exist: $e');
      }
    }

    return result;
  } on AuthException catch (e) {
    safePrint('Error signing in: ${e.message}');
    throw e;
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
  }
}

Future<void> _createUserRecord(
  String userId,
  String username,
  String email,
  String givenName,
) async {
  try {
    final user = User(
      id: userId,
      username: username,
      email: email,
      givenName: givenName,
      dailyStreak: 0,
      lastActive: TemporalDateTime.now(),
    );

    final request = ModelMutations.create(user);
    final response = await Amplify.API.mutate(request: request).response;

    if (response.errors.isNotEmpty) {
      throw Exception(
          'Failed to create user: ${response.errors.first.message}');
    }

    if (response.data == null) {
      throw Exception('Failed to create user: No data returned');
    }

    safePrint('User record created in AppSync: ${response.data}');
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
    final getRequest = ModelQueries.get<User>(
      User.classType,
      UserModelIdentifier(id: userId),
    );
    final getResponse = await Amplify.API.query(request: getRequest).response;

    if (getResponse.data != null) {
      // A record already exists – no need to create one.
      safePrint('User record already exists in AppSync: ${getResponse.data}');
      return;
    }

    // 3. No existing record, so fetch attributes and create the record
    final attributes = await Amplify.Auth.fetchUserAttributes();
    final username = attributes
        .firstWhere((attr) => attr.userAttributeKey == AuthUserAttributeKey.preferredUsername)
        .value;
    final email = attributes
        .firstWhere((attr) => attr.userAttributeKey == AuthUserAttributeKey.email)
        .value;
    final givenName = attributes
        .firstWhere((attr) => attr.userAttributeKey == AuthUserAttributeKey.givenName)
        .value;

    await _createUserRecord(
      userId,
      username,
      email,
      givenName,
    );
  } catch (e) {
    safePrint('Error initializing user record: $e');
    throw e;
  }
}