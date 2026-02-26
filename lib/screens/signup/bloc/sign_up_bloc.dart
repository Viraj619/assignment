import 'dart:io';

import 'package:assignment/remote/urls_page.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../remote/api_helper.dart';
import 'sign_up_State.dart';
import 'sign_up_event.dart';
class SignUpBloc extends Bloc<SinUpEvent,SignUpState>{
  ApiHelper apiHelper;
  SignUpBloc({required this.apiHelper}):super(InitialSingState()){
    on<SingUser>((event, emit)async{
      emit(LoadingSingState());
      try{
        dynamic res=await apiHelper.postAPI(url:UrlsPage.Register_Api,mBodyParams:{
          "full_name":event.mSingModel.fullName,
          "email":event.mSingModel.email,
          "phone":event.mSingModel.phone,
          "password":event.mSingModel.password,
          "role":event.mSingModel.role,
          "business_name":event.mSingModel.businessName,
          "informal_name":event.mSingModel.informalName,
          "address":event.mSingModel.address,
          "city":event.mSingModel.city,
          "state":event.mSingModel.state,
          "zip_code":event.mSingModel.zipCode,
          "registration_proof":event.mSingModel.registrationProof,
          "business_hours":event.mSingModel.businessHours,
          "device_token": "0imfnc8mVLWwsAawjYr4Rx-Af50DDqtlx",
          "type": "email/facebook/google/apple",
          "social_id": "0imfnc8mVLWwsAawjYr4Rx-Af50DDqtlx",

        });
        if(res["success"]){
          emit(SuccessSingState());
        }else{
          emit(FailureSingState( error:res["message"]));
        }
      }on SocketException catch (e){
        emit(FailureSingState(error:e.toString()));
      }
    },);
  }
}