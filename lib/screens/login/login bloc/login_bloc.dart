import 'package:assignment/remote/urls_page.dart';
import 'package:assignment/screens/login/login%20bloc/login_event.dart';
import 'package:assignment/screens/login/login%20bloc/login_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../remote/api_helper.dart';

class LoginBloc extends Bloc<LoginEvents,LoginState>{
  ApiHelper apiHelper;
  LoginBloc({required this.apiHelper}):super(LoginInitialState()){
    on<AuthenticationUserEvent>((event, emit)async{
      emit(LoginLoadingState());
      dynamic mData=await apiHelper.postAPI(url:UrlsPage.Login_Api,mBodyParams:{

      "email":event.email,
      "password":event.pass,
      "role": "farmer",
       "type": "email/facebook/google/apple",
       "social_id": "0imfnc8mVLWwsAawjYr4Rx-Af50DDqtlx",
      });
      if(mData["success"]){
        emit(LoginSuccessState());
      }else{
        emit(LoginFailureState(error:mData["message"]));
      }
    },);
  }
}