// lib/screens/student/database_service.dart

import 'package:cloud_firestore/cloud_firestore.dart';

class DatabaseService {
  final FirebaseFirestore _db = FirebaseFirestore.instance;

  // Function for a student to join an event
  Future<void> joinEvent(String eventId, String studentEmail, String eventTitle) async {
    try {
      await _db.collection('registrations').add({
        'eventId': eventId,
        'studentEmail': studentEmail,
        'eventTitle': eventTitle,
        'registrationDate': FieldValue.serverTimestamp(),
      });
    } catch (e) {
      print("Error joining event: $e");
      rethrow;
    }
  }

  // Stream to get events the student has already joined
  Stream<QuerySnapshot> getStudentRegistrations(String email) {
    return _db
        .collection('registrations')
        .where('studentEmail', isEqualTo: email)
        .snapshots();
  }
}