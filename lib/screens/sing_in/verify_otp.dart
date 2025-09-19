import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:sm_technology/custom_widgets.dart';

class VerifyOtp extends StatefulWidget {
  const VerifyOtp({super.key});

  @override
  State<VerifyOtp> createState() => _VerifyOtpState();
}

class _VerifyOtpState extends State<VerifyOtp> {
  // OTP controllers & focus nodes
  final List<TextEditingController> _controllers = List.generate(
    6,
    (_) => TextEditingController(),
  );
  final List<FocusNode> _focusNodes = List.generate(6, (_) => FocusNode());

  // Timer variables
  int _seconds = 30;
  Timer? _timer;

  @override
  void initState() {
    super.initState();
    _startTimer(); // start when screen opens
  }

  void _startTimer() {
    setState(() {
      _seconds = 30;
    });
    _timer?.cancel();
    _timer = Timer.periodic(Duration(seconds: 1), (timer) {
      if (_seconds > 0) {
        setState(() {
          _seconds--;
        });
      } else {
        timer.cancel();
      }
    });
  }

  @override
  void dispose() {
    _controllers.forEach((c) => c.dispose());
    _focusNodes.forEach((f) => f.dispose());
    _timer?.cancel();
    super.dispose();
  }

  void _resendCode() {
    print("Resend OTP triggered"); // Call your API here
    _startTimer(); // restart countdown
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(),
      body: Center(
        child: Padding(
          padding: EdgeInsets.all(8),
          child: Column(
            children: [
              TitleText(text: 'Verify Code'),
              SizedBox(height: 10),
              DescText(
                text:
                    'Please enter the code we just sent to\nemail pristia@gmail.com',
              ),
              SizedBox(height: 30),

              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: List.generate(6, (index) {
                  return Container(
                    width: 45,
                    height: 45,
                    margin: EdgeInsets.symmetric(horizontal: 5),
                    child: TextField(
                      controller: _controllers[index],
                      focusNode: _focusNodes[index],
                      keyboardType: TextInputType.number,
                      textAlign: TextAlign.center,
                      maxLength: 1,
                      inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                      decoration: InputDecoration(
                        counterText: '',
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(10),
                        ),
                      ),
                      buildCounter:
                          (
                            BuildContext context, {
                            required int currentLength,
                            required int? maxLength,
                            required bool isFocused,
                          }) {
                            return null;
                          },
                      onChanged: (value) {
                        if (value.length == 1 && index < 5) {
                          _focusNodes[index + 1].requestFocus();
                        } else if (value.isEmpty && index > 0) {
                          _focusNodes[index - 1].requestFocus();
                        }

                        String otp = _controllers.map((c) => c.text).join();
                        if (otp.length == 6) {
                          print("Entered OTP: $otp");
                          Get.toNamed('/new_password');
                        }
                      },
                    ),
                  );
                }),
              ),

              SizedBox(height: 20),

              // Verify Button
              CustomElevatedButton(
                text: 'Verify Otp',
                onPressed: () {
                  String otp = _controllers.map((c) => c.text).join();

                  if (otp.length == 6) {
                    print("Entered OTP: $otp");
                    Get.toNamed('/new_password');
                  } else {
                    Get.snackbar(
                      "Invalid OTP",
                      "Please enter all 6 digits",
                      snackPosition: SnackPosition.BOTTOM,
                    );
                  }
                },
              ),

              SizedBox(height: 20),

              // Resend Code Section
              _seconds > 0
                  ? Text("Resend code in $_seconds s")
                  : TextButton(
                      onPressed: _resendCode,
                      child: Text("Resend Code"),
                    ),
            ],
          ),
        ),
      ),
    );
  }
}
