import 'package:cloud_firestore/cloud_firestore.dart';

import '../models/disease_detection_result.dart';
import '../models/gallery_item.dart';
import '../models/rover_log.dart';
import '../models/spray_log.dart';
import '../models/user_profile.dart';
import '../utils/constants.dart';

class FirestoreService {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  Future<void> saveProfile(UserProfile profile) {
    return _firestore
        .collection(AppConstants.firebaseUsersCollection)
        .doc(profile.uid)
        .set(profile.toMap(), SetOptions(merge: true));
  }

  Future<UserProfile?> fetchProfile(String uid) async {
    final snapshot = await _firestore
        .collection(AppConstants.firebaseUsersCollection)
        .doc(uid)
        .get();
    if (!snapshot.exists || snapshot.data() == null) return null;
    return UserProfile.fromMap(snapshot.data()!);
  }

  Future<void> addDetection(DiseaseDetectionResult result) {
    return _firestore
        .collection(AppConstants.firebaseDetectionCollection)
        .add(result.toMap());
  }

  Future<void> addSprayLog(SprayLog log) {
    return _firestore
        .collection(AppConstants.firebaseSprayCollection)
        .add(log.toMap());
  }

  Future<void> addRoverLog(RoverLog log) {
    return _firestore
        .collection(AppConstants.firebaseRoverCollection)
        .add(log.toMap());
  }

  Future<void> addGalleryItem(GalleryItem item) {
    return _firestore
        .collection(AppConstants.firebaseGalleryCollection)
        .add(item.toMap());
  }

  Stream<QuerySnapshot<Map<String, dynamic>>> detectionStream() {
    return _firestore
        .collection(AppConstants.firebaseDetectionCollection)
        .orderBy('timestamp', descending: true)
        .snapshots();
  }

  Stream<QuerySnapshot<Map<String, dynamic>>> sprayStream() {
    return _firestore
        .collection(AppConstants.firebaseSprayCollection)
        .orderBy('timestamp', descending: true)
        .snapshots();
  }

  Stream<QuerySnapshot<Map<String, dynamic>>> roverStream() {
    return _firestore
        .collection(AppConstants.firebaseRoverCollection)
        .orderBy('timestamp', descending: true)
        .snapshots();
  }

  Stream<QuerySnapshot<Map<String, dynamic>>> galleryStream() {
    return _firestore
        .collection(AppConstants.firebaseGalleryCollection)
        .orderBy('timestamp', descending: true)
        .snapshots();
  }
}
