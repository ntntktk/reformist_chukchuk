import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_storage/firebase_storage.dart';

final _firestore = FirebaseFirestore.instance;
final chatsRef = _firestore.collection('chats');
final messagenotificationsRef = _firestore.collection('messagenotifications');
final eventsRef = _firestore.collection('upcoming');
final clubsRef = _firestore.collection('clubs');
final activitiesRef = _firestore.collection('activities');
final upcomingroomsRef = _firestore.collection('upcoming');
final roomsRef = _firestore.collection('rooms');
final interestsRef = _firestore.collection('interests');
final settingsRef = _firestore.collection('settings');
final usersRef = _firestore.collection('users');
final storageRef = FirebaseStorage.instance.ref();
