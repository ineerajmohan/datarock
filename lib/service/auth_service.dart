import 'dart:convert';
import 'package:datarock_app/model/otp_verification_model.dart';
import 'package:http/http.dart' as http;

class AuthService {
  static const _baseUrl = 'https://d34f3cf7-db0d-4107-aeea-2f2a06ed3add.mock.pstmn.io';
  static const _headers = {
    'Content-Type': 'application/json',
    'Authorization': 'Bearer DVYCOuWpcMi6Qk8BpDDVdSxjLwggML9xbMUgr1J6SiIaisHzeamboyCR3RZQrpOd',
  };

  static Future<OtpVerificationModel?> requestOtp(String mobile) async {
    final response = await http.post(
      Uri.parse("$_baseUrl/request-otp/"),
      headers: _headers,
      body: jsonEncode({"mobile": mobile}),
    );
    if (response.statusCode == 200) {
      return OtpVerificationModel.fromJson(jsonDecode(response.body));
    }
    return null;
  }

  static Future<OtpVerificationModel?> verifyOtp(String mobile, String otp) async {
    final response = await http.post(
      Uri.parse("$_baseUrl/verify-otp/"),
      headers: _headers,
      body: jsonEncode({"mobile": mobile, "otp": otp}),
    );
    if (response.statusCode == 200) {
      return OtpVerificationModel.fromJson(jsonDecode(response.body));
    }
    return null;
  }

  static Future<bool> setMpin(String mobile, String mpin) async {
    final response = await http.post(
      Uri.parse("$_baseUrl/set-mpin/"),
      headers: _headers,
      body: jsonEncode({"mobile": mobile, "mpin": mpin}),
    );
    if (response.statusCode == 200) {
      final json = jsonDecode(response.body);
      return json['status'] == 'success';
    }
    return false;
  }
}
