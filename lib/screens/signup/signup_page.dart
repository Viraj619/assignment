import 'package:assignment/remote/singup_facebook.dart';
import 'package:assignment/remote/singup_ios.dart';
import 'package:assignment/remote/sinup_google.dart';
import 'package:assignment/screens/login/login_page.dart';
import 'package:assignment/screens/signup/farminfo_page.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../remote/provider.dart';
import '../../utils/text_helper.dart';
import '../../utils/widgets.dart';


class SignupPage extends StatefulWidget {
  const SignupPage({super.key});

  @override
  State<SignupPage> createState() => _SignupPageState();
}

class _SignupPageState extends State<SignupPage> {
  final TextEditingController nameController = TextEditingController();
  final TextEditingController emailController = TextEditingController();
  final TextEditingController phoneController = TextEditingController();
  final TextEditingController passController = TextEditingController();
  final TextEditingController repassController = TextEditingController();



  @override
  void dispose() {
    nameController.dispose();
    emailController.dispose();
    phoneController.dispose();
    passController.dispose();
    repassController.dispose();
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
      )),
      body:SingleChildScrollView(
        child: Padding(
          padding:  EdgeInsets.symmetric(horizontal:30.w),
          child: Column(
            children: [
              SizedBox(height:32.h),
              Align(
                  alignment:Alignment.centerLeft,
                  child: Text("Signup 1 of 4",style:mText14(mColors:Colors.grey),)),
              SizedBox(height:4.h,),
              Align(
                  alignment:Alignment.centerLeft,
                  child: Text("Welcome!",style:mText32())),
              SizedBox(height:40.h,),
              Row(
                mainAxisAlignment:MainAxisAlignment.spaceAround,
                children: [
                  ///  sing up with google
                  Icon_button(onTap:()async{
                    handleGoogleSignIn(context);
                  }, icon:'aasert/icons/icons8-google 1.webp'),
                  /// sing up with IOS
                  Icon_button(onTap:()async{
                    signInWithApple(context);
                  }, icon:'aasert/icons/icons8-apple-logo 1.webp'),
                  /// sing up with facebook
                  Icon_button(onTap:()async{
                    signInWithFacebook(context);
                  }, icon:'aasert/icons/facebook-logo.webp'),
                ],
              ),



              SizedBox(height:43.h,),
              Align(
                  alignment:Alignment.center,
                  child: Text("or Signup with",style:mText10(),)),
              SizedBox(height:32.h,),
              CustomTextField(icon:Icon(Icons.account_circle_outlined),controller:nameController, hintText:'Full Name'),
              SizedBox(height: 24.h,),
              CustomTextField(icon:Icon(Icons.alternate_email_outlined),controller:emailController, hintText:'Email Address'),
              SizedBox(height: 24.h,),
              CustomTextField(icon:Icon(Icons.phone,),controller:phoneController, hintText:'Phone Number'),
              SizedBox(height: 24.h,),
              CustomTextField(icon:Icon(Icons.lock_outline_rounded),controller:passController, hintText:'Password'),
              SizedBox(height: 24.h,),
              CustomTextField(icon:Icon(Icons.lock_outline_rounded),controller:repassController, hintText:'Re-enter Password'),
              SizedBox(height:69.h,),
              Padding(
                padding:  EdgeInsets.only(bottom:45.h),
                child: Row(
                  mainAxisAlignment:MainAxisAlignment.spaceBetween,
                  children: [
                    UnderLineButton(onTap:(){
                      Navigator.pushReplacement(context,MaterialPageRoute(builder:(context) =>LoginPage(),));
                    }, title:'Login'),
                    Continue_Button(onTap:(){
                      if(nameController.text.isNotEmpty && emailController.text.isNotEmpty
                      && phoneController.text.isNotEmpty && passController.text.isNotEmpty
                      && repassController.text.isNotEmpty
                      ){
                        context.read<SignupProvider>().singUp(name: nameController.text, email:emailController.text, phone: phoneController.text, password:passController.text, rePassword: repassController.text);
                        Navigator.push(context,MaterialPageRoute(builder:(context) =>FarminfoPage(),));
                      }else{
                        AppSnackBar.info(context,"Fill the black!!");
                      }
                    }, child:CustomText(title:'Continue')),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
