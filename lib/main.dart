import 'package:assignment/remote/api_helper.dart';
import 'package:assignment/remote/provider.dart';
import 'package:assignment/screens/boarding/boarding_page.dart';
import 'package:assignment/screens/login/login%20bloc/login_bloc.dart';
import 'package:assignment/screens/signup/bloc/sign_up_bloc.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';

void main(){
  runApp(MultiBlocProvider(providers:[
    BlocProvider(create: (context) => SignUpBloc(apiHelper: ApiHelper()),),
    BlocProvider(create: (context) =>LoginBloc(apiHelper: ApiHelper()),),
    ChangeNotifierProvider(create: (context) =>SignupProvider(),),
  ],child: MainApp()));
}
class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
      designSize: const Size(390, 844),
      minTextAdapt: true,
      splitScreenMode: true,
      builder: (context, child) {
        return MaterialApp(
            debugShowCheckedModeBanner: false,
            home:BoardingPage()
          );
      },
    );
  }
}
