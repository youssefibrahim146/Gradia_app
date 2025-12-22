class NewPasswordRequestModel {
  final String otp;
  final String email;
  final String password;
  final String repassword;

  NewPasswordRequestModel({required this.otp, required this.email, required this.password, required this.repassword});

  factory NewPasswordRequestModel.fromJson(Map<String, dynamic> json) {
    return NewPasswordRequestModel(otp: json['otp'], email: json['email'], password: json['password'], repassword: json['repassword']);
  }

  Map<String, dynamic> toJson() {
    return {"otp": otp, "email": email, "password": password, "repassword": repassword};
  }
}
