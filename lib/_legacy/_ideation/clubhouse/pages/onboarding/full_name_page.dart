import 'package:firebase_auth/firebase_auth.dart';
import 'package:lms_app/_legacy/_ideation/clubhouse/controllers/controllers.dart';
import 'package:lms_app/_legacy/_ideation/clubhouse/util/configs.dart';
import 'package:lms_app/_legacy/_ideation/clubhouse/util/functions.dart';
import 'package:lms_app/_legacy/_ideation/clubhouse/util/utils.dart';
import 'package:lms_app/_legacy/_ideation/clubhouse/widgets/round_button.dart';
import 'package:lms_app/_legacy/_ideation/clubhouse/util/style.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:url_launcher/url_launcher.dart';

import 'username_page.dart';

class FullNamePage extends StatelessWidget {
  Function? onNextButtonClick;
  OnboardingController onboardingController = Get.find<OnboardingController>();

  @override
  Widget build(BuildContext context) {
    return Container(
      child: Scaffold(
        backgroundColor: Style.themeColor,
        body: SafeArea(
          child: Container(
            padding: const EdgeInsets.only(bottom: 20, left: 20, right: 20),
            child: Obx(
              () => ListView(
                children: [
                  Padding(
                    padding: const EdgeInsets.only(top: 20.0),
                    child: buildTitle(),
                  ),
                  SizedBox(
                    height: 70,
                  ),
                  buildForm(),
                  onboardingController.loading.isTrue
                      ? Center(
                          child: CircularProgressIndicator(),
                        )
                      : buildBottom(context),
                  SizedBox(height: 30),
                  Center(
                    child: InkWell(
                      onTap: () async {
                        await launchURL(privacy_policy);
                      },
                      child: Text.rich(
                        TextSpan(
                          children: [
                            TextSpan(
                                text:
                                    'By creating an account, you\'re agreeing to our\n'),
                            TextSpan(
                              text: 'Terms and Conditions',
                              style: TextStyle(fontWeight: FontWeight.bold),
                            ),
                            TextSpan(text: ' and'),
                            TextSpan(
                                text: ' Privacy Policy!',
                                style: TextStyle(fontWeight: FontWeight.bold)),
                          ],
                        ),
                        textAlign: TextAlign.center,
                      ),
                    ),
                  ),
                  SizedBox(height: 30),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

// top part builder
  Widget buildTitle() {
    return Text(
      'Create an account',
      style: TextStyle(
        fontSize: 25,
        color: Colors.black,
      ),
    );
  }

//  form builder
  Widget buildForm() {
    return Obx(
      () => Form(
        child: Column(
          children: [
            Row(
              children: [
                Expanded(
                  child: Container(
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(8),
                      color: Colors.white,
                    ),
                    padding: EdgeInsets.symmetric(horizontal: 10),
                    child: TextFormField(
                      controller: onboardingController.firstnameController,
                      autocorrect: false,
                      autofocus: false,
                      decoration: InputDecoration(
                        hintText: 'First',
                        hintStyle:
                            TextStyle(fontSize: 20, color: Style.BlackFade),
                        border: InputBorder.none,
                        focusedBorder: InputBorder.none,
                        enabledBorder: InputBorder.none,
                        errorBorder: InputBorder.none,
                        disabledBorder: InputBorder.none,
                      ),
                      keyboardType: TextInputType.text,
                      style: TextStyle(
                        fontSize: 20,
                        color: Colors.black,
                        fontWeight: FontWeight.w400,
                      ),
                    ),
                  ),
                ),
                SizedBox(
                  width: 10,
                ),
                Expanded(
                  child: Container(
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(8),
                      color: Colors.white,
                    ),
                    padding: EdgeInsets.symmetric(horizontal: 10),
                    child: TextFormField(
                      controller: onboardingController.lastnameController,
                      autocorrect: false,
                      autofocus: false,
                      decoration: InputDecoration(
                        hintText: 'Last',
                        hintStyle:
                            TextStyle(fontSize: 20, color: Style.BlackFade),
                        border: InputBorder.none,
                        focusedBorder: InputBorder.none,
                        enabledBorder: InputBorder.none,
                        errorBorder: InputBorder.none,
                        disabledBorder: InputBorder.none,
                      ),
                      keyboardType: TextInputType.text,
                      style: TextStyle(
                        fontSize: 20,
                        color: Colors.black,
                        fontWeight: FontWeight.w400,
                      ),
                    ),
                  ),
                )
              ],
            ),
            SizedBox(height: 15),
            if (FirebaseAuth.instance.currentUser == null)
              Column(
                children: [
                  Container(
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(8),
                      color: Colors.white,
                    ),
                    padding: EdgeInsets.symmetric(horizontal: 10),
                    child: TextFormField(
                      autocorrect: false,
                      autofocus: false,
                      controller: onboardingController.emailFieldController,
                      keyboardType: TextInputType.emailAddress,
                      decoration: InputDecoration(
                        border: InputBorder.none,
                        focusedBorder: InputBorder.none,
                        enabledBorder: InputBorder.none,
                        errorBorder: InputBorder.none,
                        disabledBorder: InputBorder.none,
                        hintText: "Email",
                        hintStyle:
                            TextStyle(fontSize: 20, color: Style.BlackFade),
                      ),
                      autovalidateMode: AutovalidateMode.onUserInteraction,
                      style: TextStyle(
                        fontSize: 20,
                        color: Colors.black,
                        fontWeight: FontWeight.w400,
                      ),
                    ),
                  ),
                  SizedBox(height: 15),
                  buildPasswordFormField(),
                  SizedBox(height: 15),
                  buildConfirmPasswordFormField(),
                ],
              ),
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Text(
                onboardingController.error.value,
                style: TextStyle(color: Colors.red),
              ),
            )
          ],
        ),
      ),
    );
  }

  Widget buildConfirmPasswordFormField() {
    return Obx(
      () => Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(8),
          color: Colors.white,
        ),
        padding: EdgeInsets.symmetric(horizontal: 10),
        child: TextFormField(
          controller: onboardingController.confirmPasswordFieldController,
          obscureText: !onboardingController.passwordVisible.value,
          decoration: InputDecoration(
            border: InputBorder.none,
            focusedBorder: InputBorder.none,
            enabledBorder: InputBorder.none,
            errorBorder: InputBorder.none,
            disabledBorder: InputBorder.none,
            hintText: "Confirm password",
            hintStyle:
                const TextStyle(fontSize: 16, fontWeight: FontWeight.w400),
            floatingLabelBehavior: FloatingLabelBehavior.always,
            suffixIcon: IconButton(
              icon: Icon(
                // Based on passwordVisible state choose the icon
                onboardingController.passwordVisible.isTrue
                    ? Icons.visibility
                    : Icons.visibility_off_outlined,
              ),
              onPressed: () {
                // Update the state i.e. toogle the state of passwordVisible variable
                onboardingController.passwordVisible.value =
                    !onboardingController.passwordVisible.value;
              },
            ),
          ),
          autovalidateMode: AutovalidateMode.onUserInteraction,
        ),
      ),
    );
  }

  Widget buildPasswordFormField() {
    return Obx(() => Container(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(8),
            color: Colors.white,
          ),
          padding: EdgeInsets.symmetric(horizontal: 10),
          child: TextFormField(
            controller: onboardingController.passwordFieldController,
            obscureText: !onboardingController.passwordVisible.value,
            decoration: InputDecoration(
              border: InputBorder.none,
              focusedBorder: InputBorder.none,
              enabledBorder: InputBorder.none,
              errorBorder: InputBorder.none,
              disabledBorder: InputBorder.none,
              hintText: "Password",
              hintStyle:
                  const TextStyle(fontSize: 16, fontWeight: FontWeight.w400),
              floatingLabelBehavior: FloatingLabelBehavior.always,
              suffixIcon: IconButton(
                icon: Icon(
                  // Based on passwordVisible state choose the icon
                  onboardingController.passwordVisible.isTrue
                      ? Icons.visibility
                      : Icons.visibility_off_outlined,
                ),
                onPressed: () {
                  // Update the state i.e. toogle the state of passwordVisible variable
                  onboardingController.passwordVisible.value =
                      !onboardingController.passwordVisible.value;
                },
              ),
            ),
            autovalidateMode: AutovalidateMode.onUserInteraction,
          ),
        ));
  }

// button builder
  Widget buildBottom(BuildContext context) {
    return CustomButton(
      color: Style.Blue,
      minimumWidth: 230,
      disabledColor: Style.Blue.withOpacity(0.3),
      onPressed: () async {
        onboardingController.error.value = "";
        if (onboardingController
                .passwordFieldController.value.text.isNotEmpty &&
            onboardingController.passwordFieldController.value.text !=
                onboardingController
                    .confirmPasswordFieldController.value.text) {
          onboardingController.error.value = "password must match";
          return;
        }
        if (onboardingController.lastnameController.text.isEmpty &&
            onboardingController.firstnameController.text.isEmpty) {
          onboardingController.error.value =
              "firstname and lastname are required";
          return;
        }
        Get.find<OnboardingController>().firstname =
            onboardingController.firstnameController.text;
        Get.find<OnboardingController>().lastname =
            onboardingController.lastnameController.text;

        String snackbarMessage = "";
        try {
          onboardingController.loading.value = true;
          if (FirebaseAuth.instance.currentUser == null)
            await FirebaseAuth.instance.createUserWithEmailAndPassword(
              email: onboardingController.emailFieldController.text,
              password: onboardingController.passwordFieldController.text,
            );
          onboardingController.loading.value = false;
          if (FirebaseAuth.instance.currentUser != null) {
            Get.to(() => UsernamePage());
          }
        } on FirebaseAuthException catch (e) {
          onboardingController.loading.value = false;
          print(e.toString());
          if (e.code == 'invalid-email') {
            Get.snackbar('invalid email address.', "",
                backgroundColor: Colors.red, colorText: Colors.white);
          } else if (e.code == 'email-already-in-use') {
            Get.snackbar(
                'The email address is already in use by another account.', "",
                backgroundColor: Colors.red, colorText: Colors.white);
          }
          snackbarMessage = e.toString();
        }
      },
      child: Container(
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 3.0),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                'Next',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 20,
                ),
              ),
              Icon(
                Icons.arrow_right_alt,
                color: Colors.white,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
