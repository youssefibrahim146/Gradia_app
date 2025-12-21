class NewPasswordRequestModel {
  final String email;
  final String otp;
  final String password;
  final String repassword;

  NewPasswordRequestModel({
    required this.email,
    required this.otp,
    required this.password,
    required this.repassword,
  });

  factory NewPasswordRequestModel.fromJson(Map<String, dynamic> json) {
    return NewPasswordRequestModel(
      email: json['email'],
      otp: json['otp'],
      password: json['password'],
      repassword: json['repassword'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      "email": email,
      "otp": otp,
      "password": password,
      "repassword": repassword,
    };
  }
}