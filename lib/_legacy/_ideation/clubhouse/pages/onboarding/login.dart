import 'dart:io';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:lms_app/_legacy/_ideation/clubhouse/controllers/controllers.dart';
import 'package:lms_app/_legacy/_ideation/clubhouse/pages/onboarding/forgot_password.dart';
import 'package:lms_app/_legacy/_ideation/clubhouse/util/strings.dart';
import 'package:lms_app/_legacy/_ideation/clubhouse/util/style.dart';
import 'package:lms_app/_legacy/_ideation/clubhouse/widgets/async_progress_dialog.dart';
import 'package:lms_app/_legacy/_ideation/clubhouse/widgets/no_account_text.dart';

import '../../widgets/widgets.dart';

class Login extends StatelessWidget {
  final OnboardingController onboardingController =
      Get.find<OnboardingController>();
  final UserController userController = Get.find<UserController>();
  static final _formLoginkey = GlobalKey<FormState>();

  Login({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    _tryConnection();
    return Scaffold(
        body: Container(
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: 16),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            SingleChildScrollView(
              physics: BouncingScrollPhysics(),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Form(
                    key: _formLoginkey,
                    child: Obx(
                      () => Column(
                        children: [
                          Text(
                            "Login",
                            style: TextStyle(fontSize: 25),
                          ),
                          SizedBox(
                            height: 20,
                          ),
                          buildEmailFormField(),
                          SizedBox(
                            height: 30,
                          ),
                          buildPasswordFormField(),
                          SizedBox(
                            height: 37.0,
                          ),
                          onboardingController.loading.isTrue
                              ? Center(
                                  child: CircularProgressIndicator(),
                                )
                              : CustomButton(
                                  color: Style.AccentBlue,
                                  minimumWidth: 230,
                                  disabledColor:
                                      Style.AccentBlue.withOpacity(0.3),
                                  onPressed: () =>
                                      signInButtonCallback(context),
                                  text: "Login",
                                ),
                          const SizedBox(
                            height: 24.0,
                          ),
                          buildForgotPasswordWidget(context),
                        ],
                      ),
                    ),
                  ),
                  SizedBox(height: 20),
                ],
              ),
            ),
            Expanded(flex: 0, child: NoAccountText()),
          ],
        ),
      ),
    ));
  }

  Future<void> _tryConnection() async {
    try {
      final response = await InternetAddress.lookup('google.com');
      if (response.isEmpty) {
        Get.snackbar('', "Check your connection", colorText: Colors.white)
            .show();
      }
    } on SocketException catch (e) {
      Get.snackbar('', "Check your connection", colorText: Colors.white).show();
    } catch (e, s) {
      print("error accessing internet $e $s");
    }
  }

  GestureDetector buildForgotPasswordWidget(BuildContext context) {
    return GestureDetector(
      onTap: () {
        Get.to(() => ForgotPasswordScreen());
      },
      child: const Text("Forgot Password?",
          style: TextStyle(fontWeight: FontWeight.w500, fontSize: 16)),
    );
  }

  Widget buildPasswordFormField() {
    return Obx(
      () => Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(8),
          color: Colors.white,
        ),
        padding: EdgeInsets.symmetric(horizontal: 10, vertical: 6),
        child: TextFormField(
          cursorColor: Style.AccentBlue,
          style: TextStyle(color: Style.AccentBlue),
          controller: onboardingController.passwordFieldController,
          obscureText: !onboardingController.passwordVisible.value,
          decoration: InputDecoration(
            hintText: "Password",
            hintStyle: TextStyle(fontSize: 16, fontWeight: FontWeight.w400),
            border: InputBorder.none,
            focusedBorder: InputBorder.none,
            enabledBorder: InputBorder.none,
            errorBorder: InputBorder.none,
            disabledBorder: InputBorder.none,
            floatingLabelBehavior: FloatingLabelBehavior.always,
            suffixIcon: IconButton(
              icon: Icon(onboardingController.passwordVisible.isTrue
                  ? Icons.visibility
                  : Icons.visibility_off_outlined),
              onPressed: () {
                onboardingController.passwordVisible.value =
                    !onboardingController.passwordVisible.value;
              },
            ),
          ),
          validator: (value) {
            if (onboardingController.passwordFieldController.text.isEmpty) {
              return kPassNullError;
            }
            return null;
          },
          autovalidateMode: AutovalidateMode.onUserInteraction,
        ),
      ),
    );
  }

  Widget buildEmailFormField() {
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(8),
        color: Colors.white,
      ),
      padding: EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      child: TextFormField(
        cursorColor: Style.AccentBlue,
        style: TextStyle(color: Style.AccentBlue),
        controller: onboardingController.emailFieldController,
        keyboardType: TextInputType.emailAddress,
        decoration: InputDecoration(
          border: InputBorder.none,
          focusedBorder: InputBorder.none,
          enabledBorder: InputBorder.none,
          errorBorder: InputBorder.none,
          disabledBorder: InputBorder.none,
          hintText: "Email",
          hintStyle: const TextStyle(fontSize: 16, fontWeight: FontWeight.w400),
        ),
        validator: (value) {
          if (onboardingController.emailFieldController.text.isEmpty) {
            return kEmailNullError;
          } else if (!emailValidatorRegExp
              .hasMatch(onboardingController.emailFieldController.text)) {
            return kInvalidEmailError;
          }
          return null;
        },
        autovalidateMode: AutovalidateMode.onUserInteraction,
      ),
    );
  }

  Future<void> signInButtonCallback(BuildContext context) async {
    try {
      onboardingController.loading.value = true;
      if (_formLoginkey.currentState!.validate()) {
        UserCredential credential = await FirebaseAuth.instance
            .signInWithEmailAndPassword(
                email: onboardingController.emailFieldController.text,
                password: onboardingController.passwordFieldController.text);
        if (credential.user != null) {
          await Get.find<UserController>()
              .loginRedirect(FirebaseAuth.instance.currentUser!, "email");
          onboardingController.loading.value = false;
        } else {
          Get.snackbar("An error occurred", "",
              backgroundColor: Colors.red, colorText: Colors.white);
          onboardingController.loading.value = false;
        }
      } else {}
    } on FirebaseAuthException catch (e) {
      onboardingController.loading.value = false;
      if (e.code == 'user-not-found') {
        Get.snackbar('No user found for that email.', "",
            backgroundColor: Colors.red, colorText: Colors.white);
      } else if (e.code == 'wrong-password') {
        Get.snackbar('Wrong email or password ', "",
            backgroundColor: Colors.red, colorText: Colors.white);
      }
    }
  }
}

Widget dividerBuilder() {
  return Padding(
    padding: const EdgeInsets.only(top: 15.0),
    child: Row(children: const <Widget>[
      Expanded(child: Divider(thickness: 1.0)),
      Padding(
        padding: EdgeInsets.symmetric(horizontal: 15),
        child: Text(
          "or",
          style: TextStyle(fontSize: 16.0),
        ),
      ),
      Expanded(
          child: Divider(
        thickness: 1.0,
      )),
    ]),
  );
}
