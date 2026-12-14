import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:provider/provider.dart';

import 'package:come_to_egy/core/resources/strings.dart';
import 'package:come_to_egy/core/routes/routes_manager.dart';
import 'package:come_to_egy/core/utils/validators.dart';
import 'package:come_to_egy/features/auth/data/models/otp_models.dart';
import 'package:come_to_egy/features/auth/data/models/register_request.dart';
import 'package:come_to_egy/features/auth/data/models/user_model.dart';
import 'package:come_to_egy/features/auth/data/repositories/mock_auth_repository.dart';
import 'package:come_to_egy/features/interests/data/models/interest_model.dart';
import 'package:come_to_egy/features/interests/data/repositories/mock_interests_repository.dart';
import 'package:come_to_egy/providers/auth_provider.dart';
import 'package:come_to_egy/providers/interests_provider.dart';

void main() {
  group('Validators', () {
    test('email', () {
      expect(Validators.email(''), AppStrings.errorEmailRequired);
      expect(Validators.email('sara@'), AppStrings.errorEmailInvalid);
      expect(Validators.email('sara@example.com'), isNull);
    });

    test('new password needs 8+ chars with letters and numbers', () {
      expect(Validators.newPassword('abc1'), AppStrings.errorPasswordShort);
      expect(Validators.newPassword('abcdefgh'), AppStrings.errorPasswordWeak);
      expect(Validators.newPassword('abcdefg1'), isNull);
    });

    test('confirm password must match', () {
      expect(
        Validators.confirmPassword('x', 'y'),
        AppStrings.errorPasswordMismatch,
      );
      expect(Validators.confirmPassword('Pass1234', 'Pass1234'), isNull);
    });
  });

  group('Models round-trip JSON', () {
    test(
      'UserModel / InterestModel / OtpVerificationResult / RegisterRequest',
      () {
        const user = UserModel(
          id: 'u1',
          fullName: 'Sara',
          email: 's@x.com',
          phone: '+20',
          nationality: 'EG',
        );
        expect(UserModel.fromJson(user.toJson()).toJson(), user.toJson());

        const interest = InterestModel(
          id: 'a',
          name: 'A',
          imageUrl: 'https://x/a.jpg',
        );
        expect(
          InterestModel.fromJson(interest.toJson()).toJson(),
          interest.toJson(),
        );

        const result = OtpVerificationResult(user: user, resetToken: 't');
        expect(
          OtpVerificationResult.fromJson(result.toJson()).toJson(),
          result.toJson(),
        );

        const request = RegisterRequest(
          fullName: 'Sara',
          email: 's@x.com',
          password: 'Pass1234',
          nationality: 'EG',
          phone: '+201',
        );
        expect(
          RegisterRequest.fromJson(request.toJson()).toJson(),
          request.toJson(),
        );
      },
    );
  });

  group('AuthProvider with MockAuthRepository', () {
    late AuthProvider auth;
    setUp(() => auth = AuthProvider(MockAuthRepository(delay: Duration.zero)));

    test('wrong password is shown on the password field', () async {
      expect(
        await auth.login(email: 'demo@cometoegy.com', password: 'nope'),
        isFalse,
      );
      expect(auth.errorTarget, AuthErrorTarget.password);
      expect(auth.errorMessage, AppStrings.errorWrongPassword);
    });

    test('unknown email is shown on the email field', () async {
      expect(
        await auth.login(email: 'who@x.com', password: 'Password1'),
        isFalse,
      );
      expect(auth.errorTarget, AuthErrorTarget.email);
    });

    test('offline email gives a network error', () async {
      expect(
        await auth.login(email: 'offline@x.com', password: 'Password1'),
        isFalse,
      );
      expect(auth.isNetworkError, isTrue);
      expect(auth.errorTarget, AuthErrorTarget.general);
    });

    test('valid login sets the user', () async {
      expect(
        await auth.login(email: 'demo@cometoegy.com', password: 'Password1'),
        isTrue,
      );
      expect(auth.user?.email, 'demo@cometoegy.com');
      expect(auth.hasError, isFalse);
    });

    test('sign up → wrong OTP → correct OTP verifies the user', () async {
      final ok = await auth.register(
        const RegisterRequest(
          fullName: 'New User',
          email: 'new@x.com',
          password: 'Pass1234',
          nationality: 'DE',
          phone: '+4915123456789',
        ),
      );
      expect(ok, isTrue);
      expect(auth.otpPurpose, OtpPurpose.signUp);

      expect(await auth.verifyOtp('111111'), isFalse);
      expect(auth.errorTarget, AuthErrorTarget.otp);

      expect(await auth.verifyOtp(MockAuthRepository.otpCode), isTrue);
      expect(auth.user?.isVerified, isTrue);
    });

    test('registering a taken email fails on the email field', () async {
      final ok = await auth.register(
        const RegisterRequest(
          fullName: 'Dup',
          email: 'demo@cometoegy.com',
          password: 'Pass1234',
          nationality: 'EG',
          phone: '+201000000000',
        ),
      );
      expect(ok, isFalse);
      expect(auth.errorTarget, AuthErrorTarget.email);
    });

    test(
      'forgot password → OTP → reset → log in with the new password',
      () async {
        expect(await auth.sendResetCode('nobody@x.com'), isFalse);
        expect(auth.errorTarget, AuthErrorTarget.emailOrPhone);

        expect(await auth.sendResetCode('demo@cometoegy.com'), isTrue);
        expect(await auth.verifyOtp(MockAuthRepository.otpCode), isTrue);
        expect(await auth.resetPassword('NewPass99'), isTrue);
        expect(
          await auth.login(email: 'demo@cometoegy.com', password: 'NewPass99'),
          isTrue,
        );
      },
    );
  });

  group('InterestsProvider with MockInterestsRepository', () {
    test('load error, retry, select 3, save for user', () async {
      final repo = MockInterestsRepository(
        delay: Duration.zero,
        failFirstLoad: true,
      );
      final interests = InterestsProvider(repo);

      await interests.loadInterests();
      expect(interests.state, InterestsLoadState.error);
      expect(interests.isNetworkError, isTrue);

      await interests.loadInterests();
      expect(interests.state, InterestsLoadState.loaded);
      expect(interests.interests, hasLength(8));

      interests.toggle('pharaonic');
      interests.toggle('museums');
      expect(interests.canContinue, isFalse);
      interests.toggle('temples');
      expect(interests.canContinue, isTrue);

      expect(await interests.saveForUser('u1'), isTrue);
      expect(
        repo.savedInterests['u1'],
        containsAll(['pharaonic', 'museums', 'temples']),
      );
    });
  });

  testWidgets(
    'Login screen shows field errors, then the wrong-password error',
    (tester) async {
      await tester.pumpWidget(
        MultiProvider(
          providers: [
            ChangeNotifierProvider(
              create: (_) => AuthProvider(
                MockAuthRepository(delay: const Duration(milliseconds: 10)),
              ),
            ),
            ChangeNotifierProvider(
              create: (_) => InterestsProvider(
                MockInterestsRepository(delay: Duration.zero),
              ),
            ),
          ],
          child: const MaterialApp(
            initialRoute: RoutesManager.login,
            onGenerateRoute: RoutesManager.onGenerateRoute,
          ),
        ),
      );
      await tester.pumpAndSettle();

      // Empty submit → required errors.
      await tester.tap(find.widgetWithText(FilledButton, AppStrings.logIn));
      await tester.pump();
      expect(find.text(AppStrings.errorEmailRequired), findsOneWidget);
      expect(find.text(AppStrings.errorPasswordRequired), findsOneWidget);

      // Wrong password → server error under the password field.
      await tester.enterText(
        find.byType(TextField).at(0),
        'demo@cometoegy.com',
      );
      await tester.enterText(find.byType(TextField).at(1), 'wrong');
      await tester.tap(find.widgetWithText(FilledButton, AppStrings.logIn));
      await tester.pump(); // loading
      expect(find.byType(CircularProgressIndicator), findsOneWidget);
      await tester.pumpAndSettle();
      expect(find.text(AppStrings.errorWrongPassword), findsOneWidget);
    },
  );
}
