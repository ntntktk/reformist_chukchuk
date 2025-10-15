import 'package:cloud_firestore/cloud_firestore.dart';

import '../../util/utils.dart';

class ActivityApi {
  Future<QuerySnapshot> getActivitiesForUser(String id) async {
    return await activitiesRef.where("to", isEqualTo: id).get();
  }

  saveActivity(Map<String, dynamic> data) async {
    try {
      await activitiesRef.add(data);
    } catch (e) {}
  }

  updateActivity(String id, Map<String, dynamic> data) async {
    try {
      await activitiesRef.doc(id).update(data);
    } catch (e) {}
  }
}
