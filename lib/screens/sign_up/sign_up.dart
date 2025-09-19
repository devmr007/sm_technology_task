import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:sm_technology/custom_widgets.dart';

class SignUp extends StatefulWidget {
  const SignUp({super.key});

  @override
  State<SignUp> createState() => _SignUpState();
}

class _SignUpState extends State<SignUp> {
  final _formKey = GlobalKey<FormState>();
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();

  bool _isPasswordVisible = false;

  Map<String, bool> _validationResults = {
    'hasMinLength': false,
    'hasLowercase': false,
    'hasUppercase': false,
    'hasNumber': false,
    'hasSpecialChar': false,
  };

  @override
  void initState() {
    super.initState();
    _passwordController.addListener(_validatePassword);
  }

  @override
  void dispose() {
    _emailController.dispose();
    _nameController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  void _validatePassword() {
    final password = _passwordController.text;
    setState(() {
      _validationResults = {
        'hasMinLength': password.length >= 8,
        'hasLowercase': password.contains(RegExp(r'[a-z]')),
        'hasUppercase': password.contains(RegExp(r'[A-Z]')),
        'hasNumber': password.contains(RegExp(r'[0-9]')),
        'hasSpecialChar': password.contains(RegExp(r'[!@#$%^&*(),.?":{}|<>]')),
      };
    });
  }

  double _calculateStrength() {
    int fulfilledRules = _validationResults.values
        .where((valid) => valid)
        .length;
    return fulfilledRules / _validationResults.length;
  }

  @override
  Widget build(BuildContext context) {
    final bool showPasswordChecklist = _passwordController.text.isNotEmpty;

    return Scaffold(
      appBar: AppBar(),
      body: LayoutBuilder(
        builder: (context, constraints) {
          return SingleChildScrollView(
            child: ConstrainedBox(
              constraints: BoxConstraints(minHeight: constraints.maxHeight),
              child: IntrinsicHeight(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const SizedBox(height: 20),
                    Align(
                      alignment: Alignment(-0.6, 0),
                      child: const TitleText(
                        text: 'Welcome to SM Technology',
                        fontSize: 24,
                        fontWeight: FontWeight.w900,
                        textAlign: TextAlign.start,
                      ),
                    ),
                    const SizedBox(height: 10),
                    Align(
                      alignment: Alignment(-0.6, 0),
                      child: const DescText(
                        text:
                            'Let’s join to SM learning ecosystem & meet\nour professional mentor. It’s Free!',
                        textAlign: TextAlign.start,
                      ),
                    ),
                    const SizedBox(height: 40),
                    Form(
                      key: _formKey,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Align(
                            alignment: Alignment(-0.9, 0),
                            child: const TitleText(
                              text: 'Email Address',
                              fontSize: 14,
                            ),
                          ),
                          const SizedBox(height: 5),
                          CustomTextFormField(
                            hintText: 'Email',
                            controller: _emailController,
                            keyboardType: TextInputType.emailAddress,
                            validator: Validators.validateEmail,
                          ),
                          const SizedBox(height: 10),
                          Align(
                            alignment: Alignment(-0.9, 0),
                            child: const TitleText(
                              text: 'Your Name',
                              fontSize: 14,
                            ),
                          ),
                          const SizedBox(height: 5),
                          CustomTextFormField(
                            hintText: 'Name',
                            controller: _nameController,
                            validator: (value) {
                              if (value == null || value.isEmpty) {
                                return 'Name is required';
                              }
                              return null;
                            },
                          ),
                          const SizedBox(height: 10),
                          Align(
                            alignment: Alignment(-0.9, 0),
                            child: const TitleText(
                              text: 'Password',
                              fontSize: 14,
                            ),
                          ),
                          const SizedBox(height: 5),
                          CustomTextFormField(
                            hintText: 'Password',
                            controller: _passwordController,
                            obscureText: !_isPasswordVisible,
                            validator: (value) {
                              if (!_validationResults.values.every((v) => v)) {
                                return 'Password does not meet requirements';
                              }
                              return null;
                            },
                            suffixIcon: IconButton(
                              icon: Icon(
                                _isPasswordVisible
                                    ? Icons.visibility
                                    : Icons.visibility_off,
                              ),
                              onPressed: () {
                                setState(() {
                                  _isPasswordVisible = !_isPasswordVisible;
                                });
                              },
                            ),
                          ),
                          const SizedBox(height: 20),
                          Padding(
                            padding: EdgeInsets.only(left: 20, right: 20),
                            child: Column(
                              children: [
                                if (showPasswordChecklist) ...[
                                  PasswordStrengthIndicator(
                                    strength: _calculateStrength(),
                                  ),
                                  const SizedBox(height: 10),
                                  PasswordValidationItem(
                                    text: 'At least 8 characters',
                                    isValid:
                                        _validationResults['hasMinLength']!,
                                  ),
                                  PasswordValidationItem(
                                    text: 'Contains a lowercase letter',
                                    isValid:
                                        _validationResults['hasLowercase']!,
                                  ),
                                  PasswordValidationItem(
                                    text: 'Contains an uppercase letter',
                                    isValid:
                                        _validationResults['hasUppercase']!,
                                  ),
                                  PasswordValidationItem(
                                    text: 'Contains a number',
                                    isValid: _validationResults['hasNumber']!,
                                  ),
                                  PasswordValidationItem(
                                    text: 'Contains a special character',
                                    isValid:
                                        _validationResults['hasSpecialChar']!,
                                  ),
                                  const SizedBox(height: 20),
                                ],
                              ],
                            ),
                          ),

                          Center(
                            child: SizedBox(
                              width: 327,
                              height: 52,
                              child: CustomElevatedButton(
                                text: 'Sign Up',
                                onPressed: () {
                                  if (_formKey.currentState!.validate()) {
                                    Get.offAllNamed('/main_home');
                                  }
                                },
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
