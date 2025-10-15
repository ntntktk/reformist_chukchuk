import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:lms_app/_legacy/_ideation/clubhouse/controllers/controllers.dart';
import 'package:lms_app/_legacy/_ideation/clubhouse/util/strings.dart';
import 'package:lms_app/_legacy/_ideation/clubhouse/widgets/round_button.dart';

import '../../util/utils.dart';
import 'login.dart';

class ForgotPasswordScreen extends StatelessWidget {
  final UserController authController = Get.find<UserController>();
  final _formForgotPasswordKey = GlobalKey<FormState>();
  final TextEditingController emailFieldController = TextEditingController();
  OnboardingController onboardingController = Get.find<OnboardingController>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        leading: Padding(
          padding: const EdgeInsets.all(8.0),
          child: InkWell(
              onTap: () {
                Get.offAll(() => Login());
              },
              child: Icon(Icons.arrow_back_ios, color: Style.Blue)),
        ),
        title: Text(
          "Forgot Password",
          style: TextStyle(
              fontWeight: FontWeight.w600, fontSize: 20.0, color: Style.Blue),
        ),
      ),
      body: Container(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20.0),
          child: Obx(
            () => Column(
              children: [
                Expanded(
                  child: SingleChildScrollView(
                    physics: BouncingScrollPhysics(),
                    child: SizedBox(
                      width: double.infinity,
                      child: Column(
                        children: [
                          const SizedBox(
                            height: 64.0,
                          ),
                          Text(
                            "Enter the email address associated with this account",
                            style: TextStyle(
                                fontSize: 14.0, fontWeight: FontWeight.w400),
                          ),
                          SizedBox(
                            height: 15.0,
                          ),
                          Form(
                            key: _formForgotPasswordKey,
                            child: Column(
                              children: [
                                buildEmailFormField(),
                                SizedBox(
                                  height: 50,
                                )
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
                if (onboardingController.loading.isTrue)
                  Center(
                    child: CircularProgressIndicator(),
                  ),
                if (onboardingController.loading.isFalse)
                  Expanded(
                    flex: 0,
                    child: CustomButton(
                      color: Style.Blue,
                      minimumWidth: 230,
                      disabledColor: Style.Blue.withOpacity(0.3),
                      text: "Reset password",
                      onPressed: () async {
                        if (_formForgotPasswordKey.currentState!.validate()) {
                          try {
                            await FirebaseAuth.instance.sendPasswordResetEmail(
                                email:
                                    authController.emailFieldController.text);
                            Get.snackbar(
                                'Check your mail inbox or spam for a reset password link',
                                "",
                                backgroundColor: Colors.green,
                                colorText: Colors.white);
                            Get.to(() => Login());
                          } catch (e) {
                            Get.snackbar('Error occured, check again later', "",
                                backgroundColor: Colors.red,
                                colorText: Colors.white);
                          }
                        }
                      },
                    ),
                  ),
                SizedBox(
                  height: 20,
                )
              ],
            ),
          ),
        ),
      ),
    );
  }

  buildEmailFormField() {
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(8),
        color: Colors.white,
      ),
      padding: EdgeInsets.symmetric(horizontal: 5),
      child: TextFormField(
        cursorColor: Colors.white,
        controller: authController.emailFieldController,
        keyboardType: TextInputType.emailAddress,
        decoration: InputDecoration(
            border: InputBorder.none,
            focusedBorder: InputBorder.none,
            enabledBorder: InputBorder.none,
            errorBorder: InputBorder.none,
            disabledBorder: InputBorder.none,
            hintText: "Email",
            hintStyle: TextStyle(fontSize: 16, fontWeight: FontWeight.w400)),
        autovalidateMode: AutovalidateMode.onUserInteraction,
      ),
    );
  }
}
