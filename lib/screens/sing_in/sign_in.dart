import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:sm_technology/custom_widgets.dart';

class SignIn extends StatefulWidget {
  const SignIn({super.key});

  @override
  State<SignIn> createState() => _SignInState();
}

class _SignInState extends State<SignIn> {
  final _formKey = GlobalKey<FormState>();

  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();

  bool rememberMe = false;

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  void _submit() {
    if (_formKey.currentState!.validate()) {
      print("Email: ${_emailController.text}");
      print("Password: ${_passwordController.text}");
      print("Remember me: $rememberMe");

      // Navigate to main home
      Get.offAllNamed('/main_home');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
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
                      SvgPicture.asset('assets/images/bulb.svg'),
                      SizedBox(height: 10),
                      TitleText(text: 'Welcome Back!', fontSize: 32),
                      SizedBox(height: 10),
                      DescText(
                        text: 'Please login first to start your Theory Test.',
                      ),
                      SizedBox(height: 20),

                      // Email
                      Align(
                        alignment: Alignment(-0.9, 0),
                        child: TitleText(
                          text: 'Your Email',
                          textAlign: TextAlign.start,
                          fontSize: 14,
                        ),
                      ),
                      SizedBox(height: 5),
                      CustomTextFormField(
                        hintText: 'Email',
                        controller: _emailController,
                        keyboardType: TextInputType.emailAddress,
                        validator: Validators.validateEmail,
                      ),
                      SizedBox(height: 10),

                      // Password
                      Align(
                        alignment: Alignment(-0.9, 0),
                        child: TitleText(
                          text: 'Your Password',
                          textAlign: TextAlign.start,
                          fontSize: 14,
                        ),
                      ),
                      SizedBox(height: 5),
                      CustomTextFormField(
                        hintText: 'Password',
                        controller: _passwordController,
                        obscureText: true,
                        validator: Validators.validatePassword,
                      ),
                      SizedBox(height: 10),

                      // Remember Me + Forgot Password
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Row(
                            children: [
                              Checkbox(
                                value: rememberMe,
                                onChanged: (bool? value) {
                                  setState(() {
                                    rememberMe = value ?? false;
                                  });
                                },
                              ),
                              InkWell(
                                onTap: () {
                                  setState(() {
                                    rememberMe = !rememberMe;
                                  });
                                },
                                child: const Text('Remember Me'),
                              ),
                            ],
                          ),
                          InkWell(
                            onTap: () {
                              Get.toNamed('/forgot_password');
                            },
                            child: Padding(
                              padding: const EdgeInsets.only(right: 8.0),
                              child: Text('Forgot Password?'),
                            ),
                          ),
                        ],
                      ),
                      SizedBox(height: 30),

                      // Sign In Button
                      SizedBox(
                        width: 327,
                        height: 56,
                        child: CustomElevatedButton(
                          text: 'Sign In',
                          onPressed: _submit,
                        ),
                      ),
                      SizedBox(height: 15),

                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          DescText(text: 'New To This App?'),
                          SizedBox(width: 5),
                          InkWell(
                            onTap: () {
                              Get.toNamed('/sign_up');
                            },
                            child: DescText(
                              text: 'Create an Account!',
                              color: Colors.blue.shade600,
                              fontWeight: FontWeight.w800,
                            ),
                          ),
                        ],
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
