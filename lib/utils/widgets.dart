import 'package:assignment/screens/login/forgot%20password/forgot_page.dart';
import 'package:assignment/utils/text_helper.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class NoHandleSelectionControls extends MaterialTextSelectionControls {
  @override
  Widget buildHandle(
      BuildContext context,
      TextSelectionHandleType type,
      double textLineHeight, [
        VoidCallback? onTap,
      ]) {
    // Remove the selection handle
    return const SizedBox.shrink();
  }
}

class CustomTextField extends StatelessWidget {
  final TextEditingController controller;
  final String hintText,forgot;
  final TextInputType textInputType;
  final TextInputAction textInputAction;
  final Widget? icon;
  final ValueChanged<String>? submitted;

  const CustomTextField({
    super.key,
    required this.controller,
    required this.hintText,
    this.textInputType = TextInputType.text,
    this.textInputAction = TextInputAction.search,
    this.icon,
    this.forgot="",
    this.submitted,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height:48.h,
      child: TextField(
        controller: controller,
        keyboardType: textInputType,
        textInputAction: textInputAction,
        style:mText14(),
        decoration: InputDecoration(
          filled:true,
          fillColor:Color(0xFFEEEDEC),
          hintText: hintText,
          prefixIcon: icon,
          suffixIcon:TextButton(onPressed:(){
            Navigator.pushReplacement(context,MaterialPageRoute(builder: (context) =>ForgotPage(),));
          }, child:Text(forgot,style:mText14(mColors:Color(0xFFD5715B)))),
          hintStyle: TextStyle(
            fontSize: 15.sp,
            color:Colors.grey
          ),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(8.w),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(8.w),
          ),
        ),
      ),
    );
  }
}

class Button extends StatelessWidget {
  VoidCallback onTap;
  var child;
  Button({required this.onTap,required this.child});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width:330.w,
      height:52.h,
      child: OutlinedButton(onPressed:(){
        onTap();
      },style:OutlinedButton.styleFrom(backgroundColor:Color(0xFFD5715B)),child:child,
      ),
    );
  }
}

class Icon_button extends StatelessWidget {
  VoidCallback onTap;
   final String icon;

  Icon_button({required this.onTap,required this.icon});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width:96.w,
      height:52.h,
      child: OutlinedButton(onPressed:(){
        onTap();
      }, child:Image.asset(icon,width:30.w,height:30.w,)));
  }
}

class UnderLineButton extends StatelessWidget{
  VoidCallback onTap;
  final String title;

  UnderLineButton({required this.onTap,required this.title});
  @override
  Widget build(BuildContext context) {
    return  TextButton(
      onPressed: (){
        onTap();
      },
      child:  Text(
        title,
        style: TextStyle(
          fontSize:14.sp,
          fontWeight:FontWeight.w500,
          color:Colors.black,
          decoration: TextDecoration.underline,
        ),
      ),
    );
  }
}

class Continue_Button extends StatelessWidget {
  VoidCallback onTap;
  var child;

  Continue_Button({required this.onTap,required this.child});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width:226.w,
      height:52.h,
      child: OutlinedButton(onPressed:(){
        onTap();
      },style:OutlinedButton.styleFrom(backgroundColor:Color(0xFFD5715B)), child:child,),
    );
  }
}

class CustomText extends StatelessWidget {
  String title;

  CustomText({required this.title});

  @override
  Widget build(BuildContext context) {
    return Text(title,style:mText18(mColors:Colors.white));
  }
}

class CustomText2 extends StatelessWidget {
  String title;

  CustomText2({required this.title});

  @override
  Widget build(BuildContext context) {
    return Text(title,style:mText18(mColors:Colors.white));
  }
}


class AppSnackBar {
  static void show(
      BuildContext context, {
        required String message,
        Color backgroundColor = Colors.black,
        Duration duration = const Duration(seconds: 2),
        SnackBarAction? action,
      }) {
    final messenger = ScaffoldMessenger.of(context);

    messenger.hideCurrentSnackBar();

    messenger.showSnackBar(
      SnackBar(
        content: Text(message,style:mText16(),),
        backgroundColor: backgroundColor,
        duration: duration,
        behavior: SnackBarBehavior.floating,
        action: action,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12.w),
        ),
      ),
    );
  }

  /// Predefined Error
  static void error(BuildContext context, String message) {
    show(
      context,
      message: message,
      backgroundColor: Colors.red,
    );
  }

  /// Predefined Success
  static void success(BuildContext context, String message) {
    show(
      context,
      message: message,
      backgroundColor: Colors.green,
    );
  }

  /// Predefined Info
  static void info(BuildContext context, String message) {
    show(
      context,
      message: message,
      backgroundColor: Colors.blue,
    );
  }
}


