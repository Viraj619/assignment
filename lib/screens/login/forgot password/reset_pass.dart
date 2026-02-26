import 'package:assignment/utils/text_helper.dart';
import 'package:assignment/utils/widgets.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class ResetPass extends StatefulWidget {
  const ResetPass({super.key});

  @override
  State<ResetPass> createState() => _LoginPageState();
}

class _LoginPageState extends State<ResetPass> {
  final TextEditingController oldPassController = TextEditingController();
  final TextEditingController newPassController = TextEditingController();

  @override
  void dispose() {
    oldPassController.dispose();
    newPassController.dispose();
    super.dispose();
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: true,
      appBar:AppBar(
        forceMaterialTransparency: true,
        title: Padding(
          padding: EdgeInsets.only(left: 20.w),
          child: Text(
            "FarmerEats",
            style: mText16(mColors: Colors.black),
          ),
        ),
      ),

      body: SafeArea(
        child: SingleChildScrollView(
          keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: 30.w),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(height: 90.h),

                Text("Reset Password", style: mText32()),

                SizedBox(height: 24.h),

                CustomTextField(
                  icon: Icon(Icons.lock_outline_rounded),
                  controller: oldPassController,
                  hintText: 'New Password',
                ),

                SizedBox(height: 24.h),

                CustomTextField(
                  icon: Icon(Icons.lock_outline_rounded),
                  controller: newPassController,
                  hintText: 'Confirm New Password',
                ),

                SizedBox(height: 32.h),

                Button(
                  onTap: () {},
                  child: CustomText2(title: "Submit"),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
