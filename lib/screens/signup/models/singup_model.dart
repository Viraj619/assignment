/*
class SingUpModel{
 String? full_name;
 String? email;
 String? phone;
 String? password;
 String? role;
 String? business_name;
 String? informal_name;
 String? address;
 String? city;
 String? state;
 int? zip_code;
 String? registration_proof;
}*/

class SingModel {
  final String fullName;
  final String email;
  final String phone;
  final String password;
  final String rePassword;
  final String role;
  final String businessName;
  final String informalName;
  final String address;
  final String city;
  final String state;
  final int zipCode;
  final String registrationProof;
  final Map<String, List<String>> businessHours;

  SingModel({
    required this.fullName,
    required this.email,
    required this.phone,
    required this.password,
    required this.rePassword,
    required this.role,
    required this.businessName,
    required this.informalName,
    required this.address,
    required this.city,
    required this.state,
    required this.zipCode,
    required this.registrationProof,
    required this.businessHours,
  });

  factory SingModel.fromJson(Map<String, dynamic> json) {
    return SingModel(
      fullName: json['full_name'] ?? '',
      email: json['email'] ?? '',
      phone: json['phone'] ?? '',
      password: json['password'] ?? '',
      rePassword: json['rePassword'] ?? '',
      role: json['role'] ?? '',
      businessName: json['business_name'] ?? '',
      informalName: json['informal_name'] ?? '',
      address: json['address'] ?? '',
      city: json['city'] ?? '',
      state: json['state'] ?? '',
      zipCode: json['zip_code'] ?? 0,
      registrationProof: json['registration_proof'] ?? '',
      businessHours: (json['business_hours'] as Map<String, dynamic>? ?? {})
          .map(
            (key, value) => MapEntry(
          key,
          List<String>.from(value),
        ),
      ),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'full_name': fullName,
      'email': email,
      'phone': phone,
      'password': password,
      'role': role,
      'business_name': businessName,
      'informal_name': informalName,
      'address': address,
      'city': city,
      'state': state,
      'zip_code': zipCode,
      'registration_proof': registrationProof,
      'business_hours': businessHours,
    };
  }
}
