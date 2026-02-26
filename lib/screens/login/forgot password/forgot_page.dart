import 'package:assignment/screens/login/forgot%20password/otp_page.dart';
import 'package:assignment/screens/login/login_page.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../utils/text_helper.dart';
import '../../../utils/widgets.dart';

class ForgotPage extends StatefulWidget {
  const ForgotPage({super.key});

  @override
  State<ForgotPage> createState() => _ForgotPageState();
}

class _ForgotPageState extends State<ForgotPage> {

  final TextEditingController phoneNumController = TextEditingController();

  @override
  void dispose() {
    phoneNumController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar:AppBar(title:Padding(
        padding:  EdgeInsets.only(left:20.w),
        child: Text("FarmerEats",style:mText16(mColors:Colors.black),),
      ),),
      body:Padding(
        padding:  EdgeInsets.symmetric(horizontal:30.w),
        child: Column(
          crossAxisAlignment:CrossAxisAlignment.start,
          children: [
            SizedBox(height:90.h,),
            Text("Forgot Password?",style:mText32()),
            SizedBox(height:24.h,),
            Row(
              children: [
                Text("Remember your password?",style:mText14(mColors:Colors.grey),),
                TextButton(onPressed: (){
                  Navigator.pushReplacement(context,MaterialPageRoute(builder: (context) =>LoginPage(),));
                }, child:Text('Login',style:mText14(mColors:Color(0xFFD5715B)),))
              ],
            ),
            SizedBox(height:72.h,),
            /// phone number text field
            CustomTextField(icon:Icon(Icons.phone),controller:phoneNumController, hintText:'Phone Number'),
            SizedBox(height:34.h,),
            /// send code button
            Button(onTap:(){
              Navigator.pushReplacement(context,MaterialPageRoute(builder: (context) =>OtpPage(),));
            }, child:CustomText2(title:"Send Code")),
          ],
        ),
      ),
    );
  }
}
