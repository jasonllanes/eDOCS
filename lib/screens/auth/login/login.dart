import 'package:eTemplatePad/app/config/images.config.dart';
import 'package:eTemplatePad/shared/controllers/auth.controller.dart';
import 'package:eTemplatePad/widgets/form/form_input.dart';
import 'package:flutter/material.dart';
import 'package:eTemplatePad/app/config/colors.config.dart';
import 'package:get/get.dart';

class LogIn extends StatefulWidget {
  LogIn({super.key});

  @override
  State<LogIn> createState() => _LogInState();
}

class _LogInState extends State<LogIn> {
  final formKey = GlobalKey<FormState>();
  final emailController = TextEditingController();
  final passwordController = TextEditingController();

  bool isLoading = false;
  bool hidePassword = true;

  // Get the auth controller
  final AuthController _authController = Get.find<AuthController>();

  @override
  void dispose() {
    emailController.dispose();
    passwordController.dispose();
    super.dispose();
  }

  void togglePasswordVisibility() {
    setState(() {
      hidePassword = !hidePassword;
    });
  }

  void navigateToHome() async {
    // Validate form
    if (!formKey.currentState!.validate()) {
      return;
    }

    setState(() {
      isLoading = true;
    });

    try {
      final success = await _authController.login(
        emailController.text,
        passwordController.text,
      );

      if (success) {
        // Navigate to Home screen
        Get.offAllNamed('/home');
      } else {
        // Show error message
        Get.snackbar(
          'Login Failed',
          _authController.error.value,
          snackPosition: SnackPosition.BOTTOM,
          backgroundColor: Colors.red,
          colorText: Colors.white,
        );
      }
    } catch (e) {
      Get.snackbar(
        'Error',
        e.toString(),
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.red,
        colorText: Colors.white,
      );
    } finally {
      setState(() {
        isLoading = false;
      });
    }
  }

  void showForgotPasswordMessage() {
    Get.snackbar(
      'Password Reset',
      'Password reset feature will be implemented soon',
      snackPosition: SnackPosition.BOTTOM,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        fit: StackFit.expand,
        children: [
          // Bottom image - positioned at the bottom of the screen (BEHIND other elements)
          Positioned(
            left: 0,
            right: 0,
            bottom: 0,
            child: Image.asset(
              ImagesConfig.element_one,
              width: double.infinity,
              height: 200,
              fit: BoxFit.fill,
              errorBuilder: (context, error, stackTrace) {
                return Container(
                  width: double.infinity,
                  height: 200,
                  color: Colors.grey[300],
                  child: Center(child: Text('Image not found')),
                );
              },
            ),
          ),

          // Form content in scrollable area (ABOVE the image)
          SafeArea(
            child: SingleChildScrollView(
              child: Padding(
                padding: const EdgeInsets.all(28.0),
                child: Form(
                  key: formKey,
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.start,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Center(
                        child: SizedBox(
                          width: 200,
                          child: Image.asset(
                            'assets/icons/dict-circle-logo.png',
                          ),
                        ),
                      ),
                      SizedBox(height: 30),
                      Text(
                        'Hello, Welcome!',
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      SizedBox(height: 10),
                      RichText(
                        text: TextSpan(
                          style: TextStyle(
                            fontSize: 10,
                            color: Colors.black,
                            fontFamily: 'Raleway',
                            fontWeight: FontWeight.w500, // Medium
                          ),
                          children: [
                            TextSpan(text: 'Login to '),
                            TextSpan(
                              text: 'eDOCS regional',
                              style: TextStyle(
                                color: Color(0xFF0132A0),
                                fontWeight: FontWeight.bold, // Bold
                              ),
                            ),
                          ],
                        ),
                      ),
                      SizedBox(height: 20),
                      FormInput(
                        controller: emailController,
                        style: TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w400,
                        ),
                        labelText: 'Email',
                        hintText: 'Enter your email',
                        paddingTop: 10,
                        inputType: TextInputType.emailAddress,
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return 'Email is required';
                          }
                          if (!GetUtils.isEmail(value)) {
                            return 'Please enter a valid email';
                          }
                          return null;
                        },
                      ),
                      SizedBox(height: 10),
                      FormInput(
                        controller: passwordController,
                        style: TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w400,
                        ),
                        obscureText: hidePassword,
                        labelText: 'Password',
                        hintText: 'Enter your password',
                        paddingBottom: 10,
                        suffixIcon: GestureDetector(
                          onTap: togglePasswordVisibility,
                          child: Icon(
                            hidePassword
                                ? Icons.visibility_off
                                : Icons.visibility,
                          ),
                        ),
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return 'Password is required';
                          }
                          return null;
                        },
                      ),
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                GestureDetector(
                                  onTap: showForgotPasswordMessage,
                                  child: Text(
                                    'Forgot Password?',
                                    style: TextStyle(
                                      fontSize: 12,
                                      color: ColorsConfig.darkBlue,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                ),
                                SizedBox(height: 10),
                                // GestureDetector(
                                //   onTap: () => Get.toNamed('/signup'),
                                //   child: Text(
                                //     'Don\'t have an account? Sign Up',
                                //     style: TextStyle(
                                //       fontSize: 10,
                                //       color: ColorsConfig.darkBlue,
                                //       fontWeight: FontWeight.bold,
                                //     ),
                                //   ),
                                // ),
                              ],
                            ),
                          ),
                          SizedBox(
                            width: 100,
                            height: 40,
                            child: FilledButton(
                              onPressed: isLoading ? null : navigateToHome,
                              style: FilledButton.styleFrom(
                                backgroundColor: ColorsConfig.darkBlue,
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(8),
                                ),
                              ),
                              child: isLoading
                                  ? SizedBox(
                                      width: 20,
                                      height: 20,
                                      child: CircularProgressIndicator(
                                        strokeWidth: 2,
                                        color: Colors.white,
                                      ),
                                    )
                                  : Text(
                                      'Log In',
                                      style: TextStyle(
                                        fontSize: 12,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                            ),
                          ),
                          SizedBox(width: 10),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
