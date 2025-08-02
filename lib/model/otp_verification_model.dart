class OtpVerificationModel {
  final String status;
  final String message;

  OtpVerificationModel({required this.status, required this.message});

  factory OtpVerificationModel.fromJson(Map<String, dynamic> json) {
    return OtpVerificationModel(
      status: json['status'],
      message: json['message'],
    );
  }
}
