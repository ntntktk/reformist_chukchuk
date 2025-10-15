import 'dart:io';

import 'package:flutter/material.dart';
import 'package:lms_app/_legacy/_ideation/clubhouse/models/models.dart';
import 'package:get/get.dart';

/*
  type : Class
  packages used: Getx
  function: this is the controller class that listens to user object changes when user is registering
 */
class OnboardingController extends GetxController {
  Rx<UserModel> _user = UserModel().obs;
  Rxn<UserModel> user = Rxn(null);
  Rxn<Function> onSignUpButtonClick = Rxn(null);
  UserModel get onboardingUser => _user.value;
  set onboardata(UserModel value) => this._user.value = value;
  RxBool loading = false.obs;
  var error = "".obs;
  var smserror = "".obs;

  RxList<UserModel> usersToFollowList = RxList([]);
  TextEditingController phoneNumberController = TextEditingController();
  final TextEditingController firstnameController = TextEditingController();
  final TextEditingController lastnameController = TextEditingController();
  final TextEditingController emailFieldController = TextEditingController();
  final TextEditingController passwordFieldController = TextEditingController();
  final TextEditingController fnameFieldController = TextEditingController();
  final TextEditingController lnameFieldController = TextEditingController();
  final TextEditingController usernameFieldController = TextEditingController();
  final TextEditingController confirmPasswordFieldController =
      TextEditingController();
  var passwordVisible = false.obs;
  TextEditingController smsController = TextEditingController();
  var verificationId = "".obs;
  var countrycode = "".obs;
  var countryname = "".obs;

  set imageurl(String value) => this._user.value.profileImage = value;
  set imageFile(File? value) => this._user.value.imagefile = value;
  set firstname(String value) => this._user.value.firstname = value;
  set lastname(String value) => this._user.value.lastname = value;
  set username(String value) => this._user.value.username = value;
  set referrerid(String value) => this._user.value.referrerid = value;
}
