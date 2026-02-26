import 'package:assignment/screens/home_page.dart';
import 'package:assignment/utils/widgets.dart';
import 'package:flutter/material.dart';

Future<void> signInWithApple(BuildContext context) async {
  try {
    /// Show loading dialog
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) {
        return const Center(
          child: CircularProgressIndicator(color:Colors.black,),
        );
      },
    );

    /// Simulate API delay
    await Future.delayed(const Duration(seconds: 2));

    /// fake user data
    final user = {
      "userId": "demo_apple_user_123",
      "email": "demo@apple.com",
      "name": "Apple User"
    };

    if (!context.mounted) return;

    /// Close loading dialog
    Navigator.pop(context);

    /// Navigate to Home
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (context) => HomePage()),
    );

  } catch (e) {
    AppSnackBar.error(context,'e');
    if (!context.mounted) return;
    /// ensure dialog is closed if error happens
    Navigator.pop(context);
    AppSnackBar.error(context, "Login failed. Please try again.");
  }
}
