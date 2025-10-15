import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:get/get.dart';

import '../models/models.dart';
import '../services/api_calls/api_calls.dart';
import 'controllers.dart';

class ActivityController extends GetxController {
  RxList<ActivityItem> allActivities = RxList([]);
  RxnBool loading = RxnBool(false);
  Rxn<QuerySnapshot> last = Rxn(null);

  @override
  void onInit() {
    super.onInit();
  }

  addActivity(Map<String, dynamic> data) {
    data["from"] = Get.find<UserController>().usermodel.value!.uid;
    data["actioned"] = false;
    ActivityApi().saveActivity(data);
  }

  activityUpdate(String id, data) async {
    ActivityApi().updateActivity(id, data);
  }

  getActivities() async {
    loading.value = true;
    allActivities.clear();
    QuerySnapshot activities = await ActivityApi()
        .getActivitiesForUser(Get.find<UserController>().usermodel.value!.uid!);
    allActivities.addAll(
        activities.docs.map((e) => ActivityItem.fromJson(e, e.id)).toList());
    loading.value = false;
  }
}
