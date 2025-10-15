import 'dart:io';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:image_cropper/image_cropper.dart';
import 'package:image_picker/image_picker.dart';
import 'package:lms_app/_legacy/_ideation/clubhouse/models/models.dart';
import 'package:lms_app/_legacy/_ideation/clubhouse/pages/room/select_interests.dart';
import 'package:lms_app/_legacy/_ideation/clubhouse/util/utils.dart';

import '../../controllers/controllers.dart';

//ignore: must_be_immutable
class NewClub extends StatelessWidget {
  UserController authController = Get.find<UserController>();
  ClubController clubController = Get.find<ClubController>();

  _cropImage(filePath) async {
    CroppedFile? croppedImage = await ImageCropper().cropImage(
        sourcePath: filePath,
        aspectRatio: CropAspectRatio(ratioX: 1, ratioY: 1),
        // aspectRatioPresets: [CropAspectRatioPreset.square],
        compressQuality: 70,
        compressFormat: ImageCompressFormat.jpg,
        uiSettings: [
          AndroidUiSettings(
              // aspectRatioPresets: [
              //   CropAspectRatioPreset.square,
              //   CropAspectRatioPreset.ratio3x2,
              //   CropAspectRatioPreset.original,
              //   CropAspectRatioPreset.ratio4x3,
              //   CropAspectRatioPreset.ratio16x9
              // ],
              toolbarTitle: 'Crop Image',
              toolbarColor: Style.AccentGreen,
              toolbarWidgetColor: Colors.white,
              initAspectRatio: CropAspectRatioPreset.original,
              lockAspectRatio: false),
          IOSUiSettings(
              // aspectRatioPresets: [
              //   CropAspectRatioPreset.square,
              //   CropAspectRatioPreset.ratio3x2,
              //   CropAspectRatioPreset.original,
              //   CropAspectRatioPreset.ratio4x3,
              //   CropAspectRatioPreset.ratio16x9
              // ],
              minimumAspectRatio: 1.0,
              showCancelConfirmationDialog: true,
              cancelButtonTitle: "Cancel",
              doneButtonTitle: "Done",
              title: "Crop Image")
        ]);

    if (croppedImage != null) {
      clubController.clubimage.value = croppedImage;
    }
  }

  _getFromGallery(ImageSource imageSource) async {
    XFile? pickedFile = await clubController.picker.value!.pickImage(
      source: imageSource,
    );
    _cropImage(pickedFile!.path);
  }

  selectedItemsCallback(List<String> items) {
    clubController.selectedInterestsList.value = items;
  }

  Future<void> _showMyDialog(BuildContext context) async {
    return showDialog<void>(
      context: context,
      barrierDismissible: false, // user must tap button!
      builder: (BuildContext context) {
        return AlertDialog(
          scrollable: false,
          title: const Text('Add a profile photo'),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(
                height: 10,
              ),
              InkWell(
                onTap: () {
                  Navigator.pop(context);
                  _getFromGallery(ImageSource.gallery);
                },
                child: Padding(
                  padding: const EdgeInsets.all(10.0),
                  child: Text("Choose from galley"),
                ),
              ),
              SizedBox(
                height: 20,
              ),
              InkWell(
                onTap: () {
                  Navigator.pop(context);
                  _getFromGallery(ImageSource.camera);
                },
                child: Padding(
                  padding: const EdgeInsets.all(10.0),
                  child: Text("Take photo"),
                ),
              )
            ],
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Obx(
      () => Scaffold(
        backgroundColor: Style.themeColor,
        body: clubController.saveclubloading.isTrue
            ? Center(
                child: Container(
                  height: MediaQuery.of(context).size.height,
                  color: Colors.white60,
                  child: CircularProgressIndicator(),
                ),
              )
            : SafeArea(
                child: Container(
                  margin: EdgeInsets.symmetric(horizontal: 20),
                  child: SingleChildScrollView(
                    child: Column(
                      children: [
                        Container(
                            padding: EdgeInsets.symmetric(
                              vertical: 20,
                            ),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
//cancel text button
                                GestureDetector(
                                  onTap: () {
                                    Get.back();
                                  },
                                  child: Text(
                                    "Cancel",
                                    style: TextStyle(
                                        color: Colors.green, fontSize: 23),
                                  ),
                                ),
//new club text
                                Text(
                                  "NEW CLUB",
                                  style: TextStyle(
                                      fontSize: 19, color: Colors.black),
                                ),
                                CupertinoButton(
                                  padding: EdgeInsets.zero,
                                  child: Text(
                                    "Create",
                                    style: TextStyle(
                                        color: clubController.publish.isFalse
                                            ? Colors.grey
                                            : Colors.green,
                                        fontSize: 23),
                                  ),
                                  onPressed: clubController.publish.isFalse
                                      ? null
                                      : () async {
                                          clubController.saveClub();
                                        },
                                )
                              ],
                            )),
                        buildContents(context),
                        SizedBox(
                          height: 20,
                        ),
//club name textfield
                        Container(
                          decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(10),
                              color: Colors.white),
                          padding: const EdgeInsets.symmetric(horizontal: 8),
                          child: TextFormField(
                            controller:
                                clubController.clubtitlecontroller.value,
                            maxLength: 30,
                            onChanged: (val) {
                              if (val.isEmpty) {
                                clubController.publish.value = false;
                              } else {
                                clubController.publish.value = true;
                              }
                            },
                            decoration: InputDecoration(
                                hintStyle: TextStyle(
                                    fontSize: 16, color: Colors.black54),
                                hintText: "Club Name",
                                border: InputBorder.none,
                                focusedBorder: InputBorder.none,
                                enabledBorder: InputBorder.none,
                                errorBorder: InputBorder.none,
                                disabledBorder: InputBorder.none,
                                fillColor: Colors.white),
                            keyboardType: TextInputType.text,
                            style: TextStyle(fontSize: 16, color: Colors.black),
                          ),
                        ),
                        SizedBox(
                          height: 3,
                        ),
                        Padding(
                          padding: const EdgeInsets.all(3.0),
                          child: Align(
                              alignment: Alignment.topLeft,
                              child: Text(
                                "Required can't be changed later",
                                style: TextStyle(
                                    fontFamily: "InterRegular",
                                    color: Colors.black54),
                              )),
                        ),
                        SizedBox(
                          height: 20,
                        ),
                        Card(
                          color: Colors.white,
                          elevation: 2,
                          shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(15)),
                          child: Padding(
                            padding: const EdgeInsets.all(8.0),
                            child: Column(
                              children: [
                                Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    Flexible(
                                      child: Text(
                                        "Allow Followers",
                                        style: (TextStyle(
                                            fontSize: 18, color: Colors.black)),
                                      ),
                                    ),
                                    CupertinoSwitch(
                                      value:
                                          clubController.allowfollowers.value,
                                      onChanged: (value) {
                                        clubController.allowfollowers.value =
                                            value;
                                      },
                                    )
                                  ],
                                ),
                                Divider(),
                                Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    Flexible(
                                      child: Text(
                                        "Let Members Start Rooms",
                                        style: (TextStyle(
                                            fontSize: 18, color: Colors.black)),
                                      ),
                                    ),
                                    CupertinoSwitch(
                                      value: clubController
                                          .membercanstartrooms.value,
                                      onChanged: (value) {
                                        clubController
                                            .membercanstartrooms.value = value;
                                      },
                                    )
                                  ],
                                ),
                                Divider(),
                                Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    Flexible(
                                      child: Text(
                                        "Make Member List Private",
                                        style: (TextStyle(
                                            fontSize: 18, color: Colors.black)),
                                      ),
                                    ),
                                    CupertinoSwitch(
                                      value:
                                          clubController.membersprivate.value,
                                      onChanged: (value) {
                                        clubController.membersprivate.value =
                                            value;
                                      },
                                    )
                                  ],
                                ),
                              ],
                            ),
                          ),
                        ),
                        SizedBox(
                          height: 20,
                        ),
                        Card(
                          shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(10)),
                          color: Colors.white,
                          elevation: 2,
                          child: InkWell(
                            onTap: () {
                              Get.to(() => InterestsPick(
                                    title: "Choose Topics",
                                    subtitle:
                                        "Choose up to 3 topics to help others find and understand your club",
                                    selectedItemsCallback:
                                        selectedItemsCallback,
                                    club: new Club(
                                        topics: clubController
                                            .selectedInterestsList),
                                  ));
                            },
                            child: Container(
                              padding: EdgeInsets.symmetric(
                                  horizontal: 20, vertical: 10),
                              width: double.infinity,
                              child: Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  Text(
                                    "Topics : ",
                                    style: (TextStyle(
                                        fontSize: 18, color: Colors.black)),
                                  ),
                                  if (clubController
                                          .selectedInterestsList.length ==
                                      0)
                                    Row(
                                      children: [
                                        Text(
                                          "Add",
                                          style: (TextStyle(
                                            fontSize: 16,
                                            color: Colors.black54,
                                          )),
                                        ),
                                        Icon(
                                          Icons.keyboard_arrow_right_rounded,
                                          size: 30,
                                          color: Colors.grey,
                                        ),
                                      ],
                                    ),
                                  if (clubController
                                          .selectedInterestsList.length >
                                      0)
                                    Expanded(
                                      child: SizedBox(
                                        height: 30,
                                        child: ListView(
                                          scrollDirection: Axis.horizontal,
                                          children: clubController
                                              .selectedInterestsList
                                              .map((element) => Wrap(
                                                    alignment:
                                                        WrapAlignment.center,
                                                    crossAxisAlignment:
                                                        WrapCrossAlignment
                                                            .center,
                                                    children: [
                                                      Text(element,
                                                          style: TextStyle(
                                                              color: Colors
                                                                  .black)),
                                                    ],
                                                  ))
                                              .toList(),
                                        ),
                                      ),
                                    )
                                ],
                              ),
                            ),
                          ),
                        ),
                        SizedBox(
                          height: 20,
                        ),
//description
                        Padding(
                          padding: const EdgeInsets.only(bottom: 40.0),
                          child: Card(
                            shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(10)),
                            elevation: 2,
                            child: Container(
                              decoration: new BoxDecoration(
                                  shape: BoxShape.rectangle,
                                  color: Colors.white,
                                  borderRadius: BorderRadius.circular(10)),
                              height: 200,
                              padding: EdgeInsets.symmetric(horizontal: 10),
                              child: TextFormField(
                                controller:
                                    clubController.descriptioncontroller.value,
                                maxLines: null,
                                decoration: InputDecoration(
                                    hintStyle: TextStyle(
                                        fontSize: 20, color: Colors.black54),
                                    hintText: 'Description',
                                    border: InputBorder.none,
                                    focusedBorder: InputBorder.none,
                                    enabledBorder: InputBorder.none,
                                    errorBorder: InputBorder.none,
                                    disabledBorder: InputBorder.none,
                                    fillColor: Colors.white),
                                keyboardType: TextInputType.multiline,
                                style: TextStyle(
                                  fontSize: 20,
                                  color: Colors.black,
                                  fontWeight: FontWeight.w400,
                                ),
                              ),
                            ),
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

//photo place holder
  Widget buildContents(BuildContext context) {
    return Obx(
      () => InkWell(
        onTap: () {
          _showMyDialog(context);
        },
        child: Container(
          width: 110,
          height: 110,
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(35),
          ),
          child: clubController.clubimage.value != null
              ? Container(
                  child: ClipOval(
                    child: Image.file(
                      File(clubController.clubimage.value!.path),
                      height: 90,
                      width: 90,
                      fit: BoxFit.cover,
                    ),
                  ),
                )
              : Icon(
                  Icons.add_photo_alternate_outlined,
                  size: 80,
                  color: Style.AccentGreen,
                ),
        ),
      ),
    );
  }
}
