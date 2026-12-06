import 'package:cloud_firestore/cloud_firestore.dart';
import '../firestore_service.dart';

class FirestoreController {
  final FirestoreService _firestoreService = FirestoreService();

  Stream<QuerySnapshot> StreamUsers() {
    return _firestoreService.users.snapshots();
  }

  Future<void> createUsers(String name, String description) async {
    await _firestoreService.users.add({
      'name': name,
      'description': description,
    });
  }
}
