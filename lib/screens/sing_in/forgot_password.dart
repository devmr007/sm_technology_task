import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:sm_technology/custom_widgets.dart';

class ForgotPassword extends StatefulWidget {
  const ForgotPassword({super.key});

  @override
  State<ForgotPassword> createState() => _ForgotPasswordState();
}

class _ForgotPasswordState extends State<ForgotPassword> {
  final _formKey = GlobalKey<FormState>();
  final TextEditingController _emailController = TextEditingController();

  @override
  void dispose() {
    _emailController.dispose();
    super.dispose();
  }

  void _submit() {
    if (_formKey.currentState!.validate()) {
      print("Email entered: ${_emailController.text}");
      Get.toNamed('/verify_otp');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.only(top: 70.0),
          child: Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Center(child: TitleText(text: 'Forgot Password?')),
                SizedBox(height: 10),
                Center(
                  child: DescText(
                    text:
                        'Enter your email, we will send a\nverification code to email',
                  ),
                ),
                SizedBox(height: 30),
                Align(
                  alignment: Alignment(-0.9, 0),
                  child: TitleText(text: 'Your Email', fontSize: 14),
                ),
                SizedBox(height: 5),
                CustomTextFormField(
                  hintText: 'Email',
                  controller: _emailController,
                  validator: Validators.validateEmail,
                  keyboardType: TextInputType.emailAddress,
                ),
                SizedBox(height: 35),
                Center(
                  child: SizedBox(
                    width: 327,
                    height: 56,
                    child: CustomElevatedButton(
                      text: 'Send Code',
                      onPressed: _submit,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
