import 'package:flutter/material.dart';

import '../service/auth_service.dart';

class AuthController extends ChangeNotifier {
  String mobile = '';
  String otp = '';
  String mpin = '';
  bool isMobileValid = false;
  bool isOtpValid = false;

  void updateMobile(String value) {
    mobile = value;
    isMobileValid = RegExp(r'^\d{10}$').hasMatch(value);
    notifyListeners();
  }

  void updateOtp(String value) {
    otp = value;
    isOtpValid = RegExp(r'^\d{6}$').hasMatch(value);
    notifyListeners();
  }

  void updateMpin(String value) {
    mpin = value;
    notifyListeners();
  }

  Future<bool> sendOtp() async {
    final result = await AuthService.requestOtp(mobile);
    return result?.status == 'success';
  }

  Future<bool> verifyOtp() async {
    final result = await AuthService.verifyOtp(mobile, otp);
    return result?.status == 'success';
  }

  Future<bool> setMpin() async {
    return await AuthService.setMpin(mobile, mpin);
  }
}
