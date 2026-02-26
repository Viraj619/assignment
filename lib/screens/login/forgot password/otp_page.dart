import 'package:assignment/screens/login/forgot%20password/reset_pass.dart';
import 'package:assignment/screens/login/login_page.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:pinput/pinput.dart';

import '../../../utils/text_helper.dart';
import '../../../utils/widgets.dart';

class OtpPage extends StatefulWidget {
  const OtpPage({super.key});

  @override
  State<OtpPage> createState() => _OtpPageState();
}

class _OtpPageState extends State<OtpPage> {
  final TextEditingController optController = TextEditingController();

  @override
  void dispose() {
    optController.dispose();
    super.dispose();
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar:AppBar(
        forceMaterialTransparency:true,
        title:Padding(
        padding:  EdgeInsets.only(left:20.w),
        child: Text("FarmerEats",style:mText16(mColors:Colors.black),),
      ),),
      body:Padding(
        padding:  EdgeInsets.symmetric(horizontal:30.w),
        child: SingleChildScrollView(
          child: Column(
            children: [
              SizedBox(height:90.h,),
              Text("Forgot Password?",style:mText32()),
              SizedBox(height:24.h,),
              Row(
                children: [
                  Text("Remember your password?",style:mText14(mColors:Colors.grey),),
                  TextButton(onPressed: (){
                    Navigator.pushReplacement(context,MaterialPageRoute(builder:(context) =>LoginPage(),));
                  }, child:Text('Login',style:mText14(mColors:Color(0xFFD5715B)),))
                ],
              ),
              SizedBox(height:72.h,),
              /// otp pin put
              Align(
                alignment:Alignment.center,
                child: Pinput(
                  length:5,
                  defaultPinTheme: PinTheme(
                    width:58.w,
                    height:59.w,
                    textStyle:mText16(mColors:Colors.black),
                    decoration: BoxDecoration(
                      border: Border.all(color: Colors.grey),
                      borderRadius: BorderRadius.circular(8.w),
                    ),
                  ),
          
                    controller: optController,
                    crossAxisAlignment:CrossAxisAlignment.center,
                    obscuringCharacter: "*",
                    obscureText: true,
                ),
              ),
              SizedBox(height:34.h,),
              /// send code button
              Button(onTap:(){
                Navigator.pushReplacement(context,MaterialPageRoute(builder:(context) =>ResetPass(),));
              },child:CustomText2(title:"Submit")),
              SizedBox(height:16.h,),
              /// resent otp
              UnderLineButton(onTap:(){}, title:'Resend Code')
          
          
            ],
          ),
        ),
      ),
    );
  }
}
