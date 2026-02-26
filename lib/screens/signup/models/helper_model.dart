class HelperModel {
  String? fullName;
  String? email;
  String? phone;
  String? password;
  String? rePassword;
  String? role;

  String? businessName;
  String? informalName;
  String? streetAddress;
  String? city;
  String? state;
  int? pinCode;

  String? registrationProof;

  Map<String, List<String>>? day;
  Map<String, List<String>>? businessHours;

  Map<String, dynamic> toJson() {
    return {
      "full_name": fullName,
      "email": email,
      "phone": phone,
      "password": password,
      "rePassword": rePassword,
      "role":role,
      "business_name": businessName,
      "informalName":informalName,
      "streetAddress":streetAddress,
      "city": city,
      "state":state,
      "pinCode":pinCode,
      "registrationProof":registrationProof,
      "day":day,
      "business_hours": businessHours,
    };
  }
}