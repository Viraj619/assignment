import 'package:assignment/remote/singup_facebook.dart';
import 'package:assignment/remote/singup_ios.dart';
import 'package:assignment/remote/sinup_google.dart';
import 'package:assignment/screens/login/login%20bloc/login_bloc.dart';
import 'package:assignment/screens/login/login%20bloc/login_event.dart';
import 'package:assignment/screens/login/login%20bloc/login_state.dart';
import 'package:assignment/screens/signup/signup_page.dart';
import 'package:assignment/utils/text_helper.dart';
import 'package:assignment/utils/widgets.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../home_page.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passController = TextEditingController();
  bool isLoading = false;

  @override
  void dispose() {
    emailController.dispose();
    passController.dispose();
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
             crossAxisAlignment:CrossAxisAlignment.start,
            children: [
              SizedBox(height:90.h,),
              Text("Welcome back!",style:mText32()),
              SizedBox(height:24.h,),
              Row(
                children: [
                  Text("New here?",style:mText14(mColors:Colors.grey),),
                  TextButton(onPressed: (){
                    Navigator.pushReplacement(context,MaterialPageRoute(builder:(context) => SignupPage(),));
                  }, child:Text('Create account',style:mText14(mColors:Color(0xFFD5715B)),))
                ],
              ),
              SizedBox(height:72.h,),
              /// email text field
              CustomTextField(icon:Icon(Icons.alternate_email),controller: emailController, hintText:'Email Address'),
              SizedBox(height:24.h,),
              /// password text field
              CustomTextField(icon:Icon(Icons.lock_outline_rounded),forgot:"Forgot?",controller: passController, hintText:'Password'),
              SizedBox(height:32.h,),
              /// login button
              BlocListener<LoginBloc,LoginState>(listener: (_,state){
                if(state is LoginLoadingState){
                  isLoading=true;
                  setState(() {

                  });
                }
                if(state is LoginSuccessState){
                  isLoading=false;
                  AppSnackBar.success(context,'Login successful!');
                  Navigator.pushReplacement(context,MaterialPageRoute(builder:(context) =>HomePage(),));
                }
                if(state is LoginFailureState){
                  isLoading=false;
                  AppSnackBar.error(context, state.error);
                  setState(() {

                  });
                }
              },child: Button(onTap:(){
                if(emailController.text.isNotEmpty && passController.text.isNotEmpty){
                  context.read<LoginBloc>().add(AuthenticationUserEvent(email:emailController.text, pass:passController.text));
                }
              }, child:isLoading?Center(child:CircularProgressIndicator(color:Colors.white)):CustomText2(title:"Login")),
        ),
              SizedBox(height:32.h,),
              Align(
                  alignment:Alignment.center,
                  child: Text("or login with",style:mText10(),)),
              SizedBox(height:32.h,),
              Row(
                mainAxisAlignment:MainAxisAlignment.spaceAround,
                children: [
                  Icon_button(onTap:(){
                    /// sing up with google
                    handleGoogleSignIn(context);
                  }, icon:'aasert/icons/icons8-google 1.webp'),
                  Icon_button(onTap:(){
                    /// sing up with ios
                    signInWithApple(context);
                  }, icon:'aasert/icons/icons8-apple-logo 1.webp'),
                  Icon_button(onTap:(){
                    /// sing up with facebook
                    signInWithFacebook(context);
                  }, icon:'aasert/icons/facebook-logo.webp'),
                ],
              ),
              SizedBox(height:20.h,),
            ],
          ),
        ),
      ),
    );
  }
}
