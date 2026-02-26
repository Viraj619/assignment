import 'package:assignment/utils/widgets.dart';
import 'package:flutter_facebook_auth/flutter_facebook_auth.dart';
import 'package:flutter/material.dart';
import '../screens/home_page.dart';

Future<void> signInWithFacebook(BuildContext context) async {
  try {
    final result = await FacebookAuth.instance.login(permissions: ['email', 'public_profile']);

    if (result.status == LoginStatus.success) {
      final userData = await FacebookAuth.instance.getUserData();
      /// Navigate to Home Page
      Navigator.pushReplacement(context,
        MaterialPageRoute(
          builder: (_) => HomePage(),
        ),
      );
    } else {
      AppSnackBar.error(context, "Facebook Login Failed: ${result.status}");
    }
  } catch (e) {
    AppSnackBar.error(context,'$e');
  }
}
