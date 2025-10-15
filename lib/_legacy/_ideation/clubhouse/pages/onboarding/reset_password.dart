import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:lms_app/_legacy/_ideation/clubhouse/controllers/controllers.dart';
import 'package:lms_app/_legacy/_ideation/clubhouse/util/strings.dart';
import 'package:lms_app/_legacy/_ideation/clubhouse/widgets/round_button.dart';

class ResetPasswordScreen extends StatelessWidget {
  final UserController authController = Get.find<UserController>();
  final OnboardingController onboardingController =
      Get.find<OnboardingController>();
  final _formForgotPasswordKey = GlobalKey<FormState>();

  ResetPasswordScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(),
      body: Container(
        height: double.infinity,
        child: SingleChildScrollView(
          physics: const BouncingScrollPhysics(),
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: 20),
            child: SizedBox(
              width: double.infinity,
              child: Column(
                children: [
                  SizedBox(height: 20),
                  Text(
                    "Reset Password",
                  ),
                  const Text(
                    "Enter your new password",
                    textAlign: TextAlign.center,
                  ),
                  SizedBox(height: 30),
                  Form(
                    key: _formForgotPasswordKey,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text("Password"),
                        buildPasswordFormField(),
                        SizedBox(height: 30),
                        Text("Confirm password"),
                        buildConfirmPasswordFormField(),
                        SizedBox(height: 20),
                        CustomButton(
                          text: "Reset password",
                          onPressed: () {
                            if (_formForgotPasswordKey.currentState!
                                .validate()) {
                              Get.defaultDialog(
                                  title: "Resetting password...",
                                  contentPadding: const EdgeInsets.all(10),
                                  content: const CircularProgressIndicator(),
                                  barrierDismissible: false);
                              authController.resetPassword();
                            }
                          },
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget buildConfirmPasswordFormField() {
    return Obx(
      () => TextFormField(
        cursorColor: Colors.white,
        style: TextStyle(color: Colors.white),
        controller: authController.confirmPasswordFieldController,
        obscureText: !onboardingController.passwordVisible.value,
        decoration: InputDecoration(
          filled: true,
          hintText: "Re-enter your password",
          border: OutlineInputBorder(
              borderSide: const BorderSide(color: Colors.transparent),
              borderRadius: BorderRadius.circular(6.0)),
          hintStyle: const TextStyle(fontSize: 16, fontWeight: FontWeight.w400),
          floatingLabelBehavior: FloatingLabelBehavior.always,
          suffixIcon: IconButton(
            icon: Icon(
              // Based on passwordVisible state choose the icon
              onboardingController.passwordVisible.isTrue
                  ? Icons.visibility
                  : Icons.visibility_off,
              color: Colors.white,
            ),
            onPressed: () {
              // Update the state i.e. toogle the state of passwordVisible variable
              onboardingController.passwordVisible.value =
                  !onboardingController.passwordVisible.value;
            },
          ),
        ),
        validator: (value) {
          if (authController.confirmPasswordFieldController.text.isEmpty) {
            return kPassNullError;
          } else if (authController.confirmPasswordFieldController.text !=
              authController.passwordFieldController.text) {
            return kMatchPassError;
          } else if (authController.confirmPasswordFieldController.text.length <
              8) {
            return kShortPassError;
          }
          return null;
        },
        autovalidateMode: AutovalidateMode.onUserInteraction,
      ),
    );
  }

  Widget buildPasswordFormField() {
    return Obx(() => TextFormField(
          cursorColor: Colors.white,
          style: TextStyle(color: Colors.white),
          controller: authController.passwordFieldController,
          obscureText: !onboardingController.passwordVisible.value,
          decoration: InputDecoration(
            filled: true,
            hintText: "Enter your password",
            hintStyle:
                const TextStyle(fontSize: 16, fontWeight: FontWeight.w400),
            floatingLabelBehavior: FloatingLabelBehavior.always,
            border: OutlineInputBorder(
                borderSide: const BorderSide(color: Colors.transparent),
                borderRadius: BorderRadius.circular(6.0)),
            suffixIcon: IconButton(
              icon: Icon(
                // Based on passwordVisible state choose the icon
                onboardingController.passwordVisible.isTrue
                    ? Icons.visibility
                    : Icons.visibility_off,
                color: Colors.white,
              ),
              onPressed: () {
                onboardingController.passwordVisible.value =
                    !onboardingController.passwordVisible.value;
              },
            ),
          ),
          validator: (value) {
            if (authController.passwordFieldController.text.isEmpty) {
              return kPassNullError;
            }
            return null;
          },
          autovalidateMode: AutovalidateMode.onUserInteraction,
        ));
  }
}
