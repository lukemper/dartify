import 'package:auth0_flutter/auth0_flutter.dart';
import 'package:dartify/features/authentication/screens/signup/verify_email.dart';
import 'package:dartify/navigation_menu.dart';
import 'package:flutter_native_splash/flutter_native_splash.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';

import '../../../features/authentication/screens/login/login.dart';
import '../../../features/authentication/screens/onboarding/onboarding.dart';
import '../../../utils/popups/loaders.dart';

class AuthenticationRepository extends GetxController {
  static AuthenticationRepository get instance => Get.find();

  /* Variables */
  final deviceStorage = GetStorage();
  final Auth0 _auth0 = Auth0('dartify.eu.auth0.com', 'qG3MCwe0DcQkZh50vj0iVfeBBex3GNfr');

  /* Called from main.dart on app launch */
  @override
  void onReady() {
    FlutterNativeSplash.remove();
    screenRedirect();
  }

  /* Function to show relevant screen */
  screenRedirect() async {
    final isLoggedIn = await _auth0.credentialsManager.hasValidCredentials();

    if (isLoggedIn) {
      final userProfile = await currentUser();

      if (userProfile.isEmailVerified ?? false) {
        Get.offAll(() => const NavigationMenu());
      } else {
        Get.offAll(() => VerifyEmailScreen(email: userProfile.email));
      }
    } else {
      deviceStorage.writeIfNull('isFirstTime', false);

      deviceStorage.read('isFirstTime') != false
          ? Get.offAll(() => const LoginScreen())
          : Get.offAll(const OnboardingScreen());
    }
  }

  Future<void> loginWithEmailAndPassword(String email, String password) async {
    try {
      final credentials = await _auth0.api.login(usernameOrEmail: email, password: password, connectionOrRealm: 'dartify-auth', scopes: { 'openid', 'profile', 'email', 'offline_access' }, audience: '');

      await _auth0.credentialsManager.storeCredentials(credentials);
    } catch (e) {
      rethrow;
    }
  }

  Future<void> loginWithGoogle() async {
    try {
      final credentials = await _auth0.webAuthentication().login(scopes: { 'openid', 'profile', 'email', 'offline_access' }, audience: '', useEphemeralSession: true, parameters: { 'connection': 'google-oauth2' });

      await _auth0.credentialsManager.storeCredentials(credentials);

      screenRedirect();
    } catch (e) {
      rethrow;
    }
  }

  Future<void> registerWithEmailUsernameAndPassword(String email, String username, String password) async {
    try {
      await _auth0.api.signup(email: email, password: password, connection: 'dartify-auth', username: username);
      await loginWithEmailAndPassword(email, password);
    } catch (e) {
      rethrow;
    }
  }

  Future<void> sendEmailVerification() async {
    try {
      return;
      // TLoaders.errorSnackbar(title: 'Not implemented');
    } catch (e) {
      rethrow;
    }
  }

  Future<UserProfile> currentUser() async {
    final credentials = await _auth0.credentialsManager.credentials();
    final userProfile = await _auth0.api.userProfile(accessToken: credentials.accessToken);

    return userProfile;
  }

  Future<void> logout() async {
    try {
      await _auth0.credentialsManager.clearCredentials();
      Get.offAll(() => const LoginScreen());
    } catch (e) {
      rethrow;
    }
  }
}
