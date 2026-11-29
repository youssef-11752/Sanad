import 'package:awesome_dialog/awesome_dialog.dart';
import 'package:flutter/widgets.dart';
import 'package:go_router/go_router.dart';
import 'package:flutter/material.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:sanad/core/l10n/l10n_helper.dart';

class Auth {
  final supa = Supabase.instance.client.auth;

  //-------------------------------------- getUserTypeId --------------------------------------
  // 1 = client | 2 = provider | 3 = admin
  Future<int?> getUserTypeId() async {
    try {
      final data = await Supabase.instance.client
          .from('users')
          .select('user_type_id')
          .eq('id', supa.currentUser!.id)
          .single();
      return data['user_type_id'] as int;
    } catch (e) {
      return null;
    }
  }

  // -------------------------------------- Login -----------------------------------------
  Future<bool> login(
    String email,
    String password,
    BuildContext context,
  ) async {
    try {
      await supa.signInWithPassword(email: email, password: password);
      if (!context.mounted) return false;

      final userTypeId = await getUserTypeId();
      if (!context.mounted) return false;

      // Client -> Home User
      if (userTypeId == 1) {
        context.go('/clientHome');
        return true;
      }

      // Provider -> Home Provider
      if (userTypeId == 2) {
        context.go('/homeProvider');
        return true;
      }

      // Unknown type -> sign out and show error
      await supa.signOut();
      if (!context.mounted) return false;
      AwesomeDialog(
        context: context,
        dialogType: DialogType.error,
        animType: AnimType.rightSlide,
        title: context.l10n.dialogErrorTitle,
        desc: context.l10n.authUnknownUserType,
        btnOkOnPress: () {},
      ).show();
      return false;
    } on AuthException catch (e) {
      if (!context.mounted) return false;

      String message;
      if (e.code == 'invalid_credentials' ||
          e.message.toLowerCase().contains('invalid login credentials')) {
        message = context.l10n.authInvalidCredentials;
      } else if (e.code == 'email_not_confirmed' ||
          e.message.toLowerCase().contains('email not confirmed')) {
        message = context.l10n.authEmailNotConfirmed;
      } else {
        message = context.l10n.authLoginFailed;
      }
      AwesomeDialog(
        context: context,
        dialogType: DialogType.error,
        animType: AnimType.rightSlide,
        title: context.l10n.dialogErrorTitle,
        desc: message,
        btnCancelOnPress: () {},
        btnOkOnPress: () {},
      ).show();

      return false;
    } catch (e) {
      if (!context.mounted) return false;

      AwesomeDialog(
        context: context,
        dialogType: DialogType.error,
        animType: AnimType.rightSlide,
        title: context.l10n.dialogErrorTitle,
        desc: context.l10n.authLoginConnectionFailed,
        btnCancelOnPress: () {},
        btnOkOnPress: () {},
      ).show();
      return false;
    }
  }

  // -------------------------------------- SignUp -----------------------------------------
  Future<bool> signup(
    String name,
    String email,
    String city,
    String region,
    String password,
    BuildContext context,
  ) async {
    try {
      final res = await supa.signUp(
        password: password,
        email: email,
        data: {'name': name, 'city': city, 'region': region},
      );

      if (!context.mounted) return false;

      // إيميل متسجل قبل كده
      if (res.user != null && (res.user!.identities?.isEmpty ?? false)) {
        AwesomeDialog(
          context: context,
          dialogType: DialogType.error,
          animType: AnimType.rightSlide,
          title: context.l10n.dialogErrorTitle,
          desc: context.l10n.authEmailAlreadyRegistered,
          btnCancelOnPress: () {},
          btnOkOnPress: () {},
        ).show();
        return false;
      }

      AwesomeDialog(
        context: context,
        dialogType: DialogType.success,
        animType: AnimType.rightSlide,
        title: context.l10n.dialogSuccessTitle,
        desc: context.l10n.authAccountCreated,
        btnCancelOnPress: () {},
        btnOkOnPress: () {},
      ).show();

      return true;
    } on AuthException catch (e) {
      if (!context.mounted) return false;

      AwesomeDialog(
        context: context,
        dialogType: DialogType.error,
        animType: AnimType.rightSlide,
        title: context.l10n.dialogErrorTitle,
        desc: e.message,
        btnCancelOnPress: () {},
        btnOkOnPress: () {},
      ).show();

      return false;
    } catch (e) {
      if (!context.mounted) return false;

      AwesomeDialog(
        context: context,
        dialogType: DialogType.error,
        animType: AnimType.rightSlide,
        title: context.l10n.dialogErrorTitle,
        desc: context.l10n.authSignupConnectionFailed,
        btnCancelOnPress: () {},
        btnOkOnPress: () {},
      ).show();
      return false;
    }
  }

  // -------------------------------------- Send Otp ---------------------------------------
  Future<bool> sendOtp(String email, BuildContext context) async {
    try {
      await supa.resetPasswordForEmail(email);
      if (!context.mounted) return false;

      AwesomeDialog(
        context: context,
        dialogType: DialogType.success,
        animType: AnimType.rightSlide,
        title: context.l10n.dialogSuccessTitle,
        desc: context.l10n.authCodeSent,
        btnCancelOnPress: () {},
        btnOkOnPress: () {},
      ).show();

      return true;
    } on AuthException catch (e) {
      if (!context.mounted) return false;

      AwesomeDialog(
        context: context,
        dialogType: DialogType.error,
        animType: AnimType.rightSlide,
        title: context.l10n.dialogErrorTitle,
        desc: e.message,
        btnCancelOnPress: () {},
        btnOkOnPress: () {},
      ).show();

      return false;
    } catch (e) {
      if (!context.mounted) return false;

      AwesomeDialog(
        context: context,
        dialogType: DialogType.error,
        animType: AnimType.rightSlide,
        title: context.l10n.dialogErrorTitle,
        desc: context.l10n.authSendCodeFailed,
        btnCancelOnPress: () {},
        btnOkOnPress: () {},
      ).show();

      return false;
    }
  }

  // -------------------------------------- verifyOtp --------------------------------------
  Future<void> verifyOtp(String email, String otp, BuildContext context) async {
    try {
      await supa.verifyOTP(email: email, token: otp, type: OtpType.recovery);
      if (!context.mounted) return;
      context.go('/newPassword');
    } on AuthException catch (e) {
      if (!context.mounted) return;

      AwesomeDialog(
        context: context,
        dialogType: DialogType.error,
        animType: AnimType.rightSlide,
        title: context.l10n.dialogErrorTitle,
        desc: e.message,
        btnCancelOnPress: () {},
        btnOkOnPress: () {},
      ).show();
    } catch (e) {
      if (!context.mounted) return;

      AwesomeDialog(
        context: context,
        dialogType: DialogType.error,
        animType: AnimType.rightSlide,
        title: context.l10n.dialogErrorTitle,
        desc: context.l10n.authVerifyCodeFailed,
        btnCancelOnPress: () {},
        btnOkOnPress: () {},
      ).show();
    }
  }

  // -------------------------------------- Reset Password ----------------------------------
  Future<void> resetPassword(String newpass, BuildContext context) async {
    try {
      await supa.updateUser(UserAttributes(password: newpass));
      await supa.signOut();
      if (!context.mounted) return;

      AwesomeDialog(
        context: context,
        dialogType: DialogType.success,
        animType: AnimType.rightSlide,
        title: context.l10n.dialogSuccessTitle,
        desc: context.l10n.authPasswordUpdated,
        btnCancelOnPress: () {},
        btnOkOnPress: () {},
      ).show();

      context.go('/finishOtp');
    } on AuthException catch (e) {
      if (!context.mounted) return;

      AwesomeDialog(
        context: context,
        dialogType: DialogType.error,
        animType: AnimType.rightSlide,
        title: context.l10n.dialogErrorTitle,
        desc: e.message,
        btnCancelOnPress: () {},
        btnOkOnPress: () {},
      ).show();
    } catch (e) {
      if (!context.mounted) return;
      AwesomeDialog(
        context: context,
        dialogType: DialogType.error,
        animType: AnimType.rightSlide,
        title: context.l10n.dialogErrorTitle,
        desc: context.l10n.authPasswordUpdateFailed,
        btnCancelOnPress: () {},
        btnOkOnPress: () {},
      ).show();
    }
  }
}