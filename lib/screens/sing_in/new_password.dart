import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:sm_technology/custom_widgets.dart';

class NewPassword extends StatefulWidget {
  const NewPassword({super.key});

  @override
  State<NewPassword> createState() => _NewPasswordState();
}

class _NewPasswordState extends State<NewPassword> {
  final _formKey = GlobalKey<FormState>();
  final TextEditingController _passwordController = TextEditingController();
  final TextEditingController _confirmPasswordController =
      TextEditingController();

  @override
  void dispose() {
    _passwordController.dispose();
    _confirmPasswordController.dispose();
    super.dispose();
  }

  void _submit() {
    if (_formKey.currentState!.validate()) {
      print("Password: ${_passwordController.text}");

      // Navigate to main home
      Get.offAllNamed('/sing_in');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(),
      body: LayoutBuilder(
        builder: (context, constraints) {
          return SingleChildScrollView(
            child: ConstrainedBox(
              constraints: BoxConstraints(minHeight: constraints.maxHeight),
              child: IntrinsicHeight(
                child: Form(
                  key: _formKey,
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      TitleText(text: 'Reset Password', fontSize: 32),
                      SizedBox(height: 10),
                      DescText(
                        text:
                            'Your password must be at least 8 characters\nlong and include a combination of letters,\nnumbers',
                      ),
                      SizedBox(height: 20),

                      // New Password
                      Align(
                        alignment: Alignment(-0.9, 0),
                        child: TitleText(
                          text: 'New Password',
                          textAlign: TextAlign.start,
                          fontSize: 14,
                        ),
                      ),
                      SizedBox(height: 5),
                      CustomTextFormField(
                        hintText: 'Password',
                        controller: _passwordController,
                        keyboardType: TextInputType.visiblePassword,
                        obscureText: true,
                        validator: Validators.validatePassword,
                      ),

                      SizedBox(height: 10),

                      // Confirm Password
                      Align(
                        alignment: Alignment(-0.9, 0),
                        child: TitleText(
                          text: 'Confirm Password',
                          textAlign: TextAlign.start,
                          fontSize: 14,
                        ),
                      ),
                      SizedBox(height: 5),
                      CustomTextFormField(
                        hintText: 'Confirm Password',
                        controller: _confirmPasswordController,
                        obscureText: true,
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return "Please confirm your password";
                          }
                          if (value != _passwordController.text) {
                            return "Passwords do not match";
                          }
                          return null;
                        },
                      ),

                      SizedBox(height: 30),

                      // Submit Button
                      SizedBox(
                        width: 327,
                        height: 56,
                        child: CustomElevatedButton(
                          text: 'Password Reset',
                          onPressed: _submit,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
