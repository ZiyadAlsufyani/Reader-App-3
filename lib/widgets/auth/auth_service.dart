import 'package:amplify_flutter/amplify_flutter.dart';
import 'package:amplify_auth_cognito/amplify_auth_cognito.dart';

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
      safePrint('Sign in successful');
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