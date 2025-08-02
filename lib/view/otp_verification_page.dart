import 'package:datarock_app/view/set_mpin_page.dart';
import 'package:flutter/material.dart';
import 'package:pin_code_fields/pin_code_fields.dart';

class OtpVerificationPage extends StatelessWidget {
  const OtpVerificationPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Enter OTP")),
      body: Padding(
        padding: const EdgeInsets.all(10),
        child: Column(
          children: [
            SizedBox(height: 10),
            Text(
              "Enter your 6 digit OTP here",
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 10),
            PinCodeTextField(
                appContext: context,
                length: 6,
            obscureText: true,
            keyboardType: TextInputType.number,
            animationType: AnimationType.fade,
              onChanged: (value) {},
            ),
            SizedBox(height: 10),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: Color(0xFF1DAC92),
              ),
              onPressed: () {
                Navigator.push(context, MaterialPageRoute(builder: (context) => SetMpinPage()));
              },
              child: Text("Verify", style: TextStyle(color: Colors.white)),
            ),
            SizedBox(height: 10),
            TextButton(
              onPressed: () {},
              child: Text(
                "Resend OTP",
                style: TextStyle(color: Color(0xFFE12A56)),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
