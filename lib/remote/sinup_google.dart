import 'package:assignment/utils/widgets.dart';
import 'package:flutter/material.dart';
import 'package:google_sign_in/google_sign_in.dart';
import '../screens/home_page.dart';

final GoogleSignIn _googleSignIn = GoogleSignIn.instance;
Future<void> handleGoogleSignIn(BuildContext context) async {
  try {
    await _googleSignIn.initialize(serverClientId: "129319132832-cplbgiqrrmnk2psafvsn8aj6bii7mte9.apps.googleusercontent.com",);
    final GoogleSignInAccount? account =
    await _googleSignIn.authenticate();

    if (account == null) return;
    if (!context.mounted) return;
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (_) => HomePage()),
    );
  } catch (e, stack) {
    AppSnackBar.error(context,'$e');
    AppSnackBar.error(context,'$stack');
  }
}

