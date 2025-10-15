import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:lms_app/_legacy/_ideation/clubhouse/models/models.dart';

import '../services/api_calls/api_calls.dart';

class SearchingController extends GetxController {
  // Rxn<FocusNode> focus = Rxn(FocusNode());
  Rxn<TextEditingController> searchTextController =
      Rxn(TextEditingController());
  RxBool loading = RxBool(false);
  RxList<Club> clubs = RxList([]);
  Rxn<TabController> tabController = Rxn(null);

  @override
  void onInit() {
    // TODO: implement onInit
    super.onInit();
  }

  Future<List<Club>> searchClub(String txt) async {
    if (txt.isNotEmpty) {
      QuerySnapshot clubs = await ClubApi().searchClubsByTitle(txt);
      return clubs.docs.map((e) => Club.fromJson(e)).toList();
    }

    return [];
  }

  Future<List<UserModel>> searchUser(String txt) async {
    if (txt.isNotEmpty) {
      List user = await UserApi().searchUserByFirstname(txt);
      return user
          .map((e) => UserModel.fromJson(e.data() as Map<String, dynamic>))
          .toList();
    }

    return [];
  }
}
