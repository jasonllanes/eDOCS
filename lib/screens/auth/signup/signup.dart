import 'package:eTemplatePad/app/config/colors.config.dart';
import 'package:eTemplatePad/app/config/images.config.dart';
import 'package:eTemplatePad/screens/auth/login/login.dart';
import 'package:eTemplatePad/shared/controllers/auth.controller.dart';
import 'package:eTemplatePad/widgets/form/form_input.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class SignUp extends StatefulWidget {
  const SignUp({Key? key}) : super(key: key);

  @override
  State<SignUp> createState() => _SignUpState();
}

class _SignUpState extends State<SignUp> {
  final formKey = GlobalKey<FormState>();
  final firstNameController = TextEditingController();
  final lastNameController = TextEditingController();
  final designationController = TextEditingController();
  final emailController = TextEditingController();
  final passwordController = TextEditingController();
  final confirmPasswordController = TextEditingController();

  bool isLoading = false;
  bool hidePassword = true;
  bool hideConfirmPassword = true;

  // Get the auth controller
  final AuthController _authController = Get.find<AuthController>();

  @override
  void dispose() {
    firstNameController.dispose();
    lastNameController.dispose();
    designationController.dispose();
    emailController.dispose();
    passwordController.dispose();
    confirmPasswordController.dispose();
    super.dispose();
  }

  void togglePasswordVisibility() {
    setState(() {
      hidePassword = !hidePassword;
    });
  }

  void toggleConfirmPasswordVisibility() {
    setState(() {
      hideConfirmPassword = !hideConfirmPassword;
    });
  }

  void handleSignUp() async {
    // Validate form
    if (!formKey.currentState!.validate()) {
      return;
    }

    // Check if passwords match
    if (passwordController.text != confirmPasswordController.text) {
      Get.snackbar(
        'Error',
        'Passwords do not match',
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.red,
        colorText: Colors.white,
      );
      return;
    }

    setState(() {
      isLoading = true;
    });

    try {
      final success = await _authController.signup(
        emailController.text,
        firstNameController.text,
        lastNameController.text,
        passwordController.text,
        designation: designationController.text,
      );

      if (success) {
        // Show success message
        Get.snackbar(
          'Success',
          'Account created successfully. Please log in.',
          snackPosition: SnackPosition.BOTTOM,
          backgroundColor: Colors.green,
          colorText: Colors.white,
        );

        // Navigate to login page after a short delay
        await Future.delayed(const Duration(seconds: 1));
        Get.off(() => LogIn());
      } else {
        // Show error message
        Get.snackbar(
          'Error',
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

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Sign Up'),
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: ColorsConfig.darkBlue),
          onPressed: () => Get.back(),
        ),
      ),
      body: Stack(
        fit: StackFit.expand,
        children: [
          // Bottom image - positioned at the bottom of the screen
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
                  child: const Center(child: Text('Image not found')),
                );
              },
            ),
          ),

          // Form content in scrollable area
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
                          width: 150,
                          child: Image.asset(
                            'assets/icons/dict-circle-logo.png',
                            errorBuilder: (context, error, stackTrace) {
                              return Container(
                                width: 150,
                                height: 150,
                                color: Colors.grey[300],
                                child: const Center(
                                  child: Text('Logo not found'),
                                ),
                              );
                            },
                          ),
                        ),
                      ),
                      const SizedBox(height: 20),
                      const Text(
                        'Create Account',
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      const SizedBox(height: 10),
                      RichText(
                        text: const TextSpan(
                          style: TextStyle(
                            fontSize: 10,
                            color: Colors.black,
                            fontFamily: 'Raleway',
                            fontWeight: FontWeight.w500,
                          ),
                          children: [
                            TextSpan(text: 'Join '),
                            TextSpan(
                              text: 'eDOCS regional',
                              style: TextStyle(
                                color: Color(0xFF0132A0),
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 20),

                      // First Name field
                      FormInput(
                        controller: firstNameController,
                        style: const TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w400,
                        ),
                        labelText: 'First Name',
                        hintText: 'Enter your first name',
                        paddingTop: 10,
                        paddingBottom: 10,
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return 'First name is required';
                          }
                          return null;
                        },
                      ),

                      // Last Name field
                      FormInput(
                        controller: lastNameController,
                        style: const TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w400,
                        ),
                        labelText: 'Last Name',
                        hintText: 'Enter your last name',
                        paddingBottom: 10,
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return 'Last name is required';
                          }
                          return null;
                        },
                      ),

                      // Designation field
                      FormInput(
                        controller: designationController,
                        style: const TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w400,
                        ),
                        labelText: 'Designation',
                        hintText: 'Enter your designation',
                        paddingBottom: 10,
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return 'Designation is required';
                          }
                          return null;
                        },
                      ),

                      // Email field
                      FormInput(
                        controller: emailController,
                        style: const TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w400,
                        ),
                        labelText: 'Email',
                        hintText: 'Enter your email',
                        paddingBottom: 10,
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

                      // Password field
                      FormInput(
                        controller: passwordController,
                        style: const TextStyle(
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
                          if (value.length < 6) {
                            return 'Password must be at least 6 characters';
                          }
                          return null;
                        },
                      ),

                      // Confirm Password field
                      FormInput(
                        controller: confirmPasswordController,
                        style: const TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w400,
                        ),
                        obscureText: hideConfirmPassword,
                        labelText: 'Confirm Password',
                        hintText: 'Re-enter your password',
                        paddingBottom: 20,
                        suffixIcon: GestureDetector(
                          onTap: toggleConfirmPasswordVisibility,
                          child: Icon(
                            hideConfirmPassword
                                ? Icons.visibility_off
                                : Icons.visibility,
                          ),
                        ),
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return 'Please confirm your password';
                          }
                          if (value != passwordController.text) {
                            return 'Passwords do not match';
                          }
                          return null;
                        },
                      ),

                      // Sign Up button and login link
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          // Already have an account link
                          GestureDetector(
                            onTap: () => Get.off(() => LogIn()),
                            child: const Text(
                              'Already have an account? Login',
                              style: TextStyle(
                                fontSize: 10,
                                color: ColorsConfig.darkBlue,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ),

                          // Sign Up button
                          SizedBox(
                            width: 120,
                            height: 40,
                            child: FilledButton(
                              onPressed: isLoading ? null : handleSignUp,
                              style: FilledButton.styleFrom(
                                backgroundColor: ColorsConfig.darkBlue,
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(8),
                                ),
                              ),
                              child: isLoading
                                  ? const SizedBox(
                                      width: 20,
                                      height: 20,
                                      child: CircularProgressIndicator(
                                        strokeWidth: 2,
                                        color: Colors.white,
                                      ),
                                    )
                                  : const Text(
                                      'Create Account',
                                      style: TextStyle(
                                        fontSize: 10,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                            ),
                          ),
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
