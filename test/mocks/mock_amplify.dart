import 'package:amplify_flutter/amplify_flutter.dart';
import 'package:amplify_auth_cognito/amplify_auth_cognito.dart';
import 'package:mockito/mockito.dart';

// Mock classes for Amplify Auth
class MockAmplifyAuthCognito extends Mock implements AmplifyAuthCognito {}

class MockAuthUser extends Mock implements AuthUser {
  @override
  final String userId;
  @override
  final String username;

  MockAuthUser({
    required this.userId,
    required this.username,
  });
}

class MockAuthSession extends Mock implements AuthSession {
  @override
  final bool isSignedIn;

  MockAuthSession({required this.isSignedIn});
}

// ignore: must_be_immutable
class MockSignUpResult extends Mock implements SignUpResult {
  @override
  final AuthNextSignUpStep nextStep;

  MockSignUpResult({required this.nextStep});
}

// ignore: must_be_immutable
class MockAuthNextSignUpStep extends Mock implements AuthNextSignUpStep {
  @override
  final AuthSignUpStep signUpStep;
  @override
  final AuthCodeDeliveryDetails? codeDeliveryDetails;

  MockAuthNextSignUpStep({
    required this.signUpStep,
    this.codeDeliveryDetails,
  });
}

// ignore: must_be_immutable
class MockAuthCodeDeliveryDetails extends Mock implements AuthCodeDeliveryDetails {
  @override
  final String? destination;

  MockAuthCodeDeliveryDetails({this.destination});
}

// ignore: must_be_immutable
class MockSignInResult extends Mock implements SignInResult {
  @override
  final bool isSignedIn;
  @override
  final AuthNextSignInStep nextStep;

  MockSignInResult({
    required this.isSignedIn,
    required this.nextStep,
  });
}

// ignore: must_be_immutable
class MockAuthNextSignInStep extends Mock implements AuthNextSignInStep {
  @override
  final AuthSignInStep signInStep;

  MockAuthNextSignInStep({required this.signInStep});
}

// Reset password mocks removed - not currently used in tests
// Can be re-added when password reset functionality is tested

// ignore: must_be_immutable
class MockAuthUserAttribute extends Mock implements AuthUserAttribute {
  @override
  final AuthUserAttributeKey userAttributeKey;
  @override
  final String value;

  MockAuthUserAttribute({
    required this.userAttributeKey,
    required this.value,
  });
}

// Helper class to create common mock objects
class MockAmplifyHelper {
  static MockAuthUser createMockUser({
    String? userId,
    String? username,
  }) {
    return MockAuthUser(
      userId: userId ?? 'test-user-id',
      username: username ?? 'testuser',
    );
  }

  static MockAuthSession createMockSession({
    bool isSignedIn = true,
  }) {
    return MockAuthSession(isSignedIn: isSignedIn);
  }

  static MockSignUpResult createMockSignUpResult({
    AuthSignUpStep step = AuthSignUpStep.done,
    String? destination,
  }) {
    final codeDelivery = destination != null
        ? MockAuthCodeDeliveryDetails(destination: destination)
        : null;
    
    return MockSignUpResult(
      nextStep: MockAuthNextSignUpStep(
        signUpStep: step,
        codeDeliveryDetails: codeDelivery,
      ),
    );
  }

  static MockSignInResult createMockSignInResult({
    bool isSignedIn = true,
    AuthSignInStep step = AuthSignInStep.done,
  }) {
    return MockSignInResult(
      isSignedIn: isSignedIn,
      nextStep: MockAuthNextSignInStep(signInStep: step),
    );
  }

  static List<AuthUserAttribute> createMockUserAttributes({
    required String email,
    required String givenName,
    String? username,
  }) {
    return [
      MockAuthUserAttribute(
        userAttributeKey: AuthUserAttributeKey.email,
        value: email,
      ),
      MockAuthUserAttribute(
        userAttributeKey: AuthUserAttributeKey.givenName,
        value: givenName,
      ),
      if (username != null)
        MockAuthUserAttribute(
          userAttributeKey: AuthUserAttributeKey.preferredUsername,
          value: username,
        ),
    ];
  }
}
