import 'package:flutter/material.dart';

import '../screens/signup/models/helper_model.dart';

class SignupProvider extends ChangeNotifier {
  final HelperModel _data = HelperModel();

  HelperModel get data => _data;

  void singUp({
    required String name,
    required String email,
    required String phone,
    required String password,
    required String rePassword
  }) {
    _data.fullName = name;
    _data.email = email;
    _data.phone = phone;
    _data.password = password;
    _data.rePassword = rePassword;
    notifyListeners();
  }

  void setFarmInfo({
    required String businessName,
    required String informalName,
    required String streetAddress,
    required String city,
    required String state,
    required int pinCode,
  }) {
    _data.businessName = businessName;
    _data.informalName = informalName;
    _data.streetAddress = streetAddress;
    _data.city = city;
    _data.state = state;
    _data.pinCode = pinCode;
    notifyListeners();
  }

  void setVerification({required String registrationProof}){
    _data.registrationProof=registrationProof;
}

  // void setBusinessHours(Map<String, List<String>> hours) {
  //   _data.businessHours = hours;
  //   notifyListeners();
  // }

  void setBusinessHours(String day, List<String> hours) {
    _data.businessHours ??= {};

    _data.businessHours![day] = hours;

    notifyListeners();
  }
}