class VerificationCodeRequestModel {
  final String otp;
  final String email;

  VerificationCodeRequestModel({required this.otp, required this.email});

  Map<String, dynamic> toJson() {
    return {"otp": otp, "email": email};
  }
}
