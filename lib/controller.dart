import 'firestore_service.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class Controller {
  final FirestoreService _service = FirestoreService();

  Stream<QuerySnapshot> streamUsers() {
    return _service.streamUsers();
  }

  Future<void> createUsers(String name, String description) {
    return _service.createUser(name, description);
  }

  // Tambahkan fungsi delete
  Future<void> deleteUser(String docId) {
    return _service.deleteUser(docId);
  }

  // Tambahkan fungsi update
  Future<void> updateUsers(
    String docId,
    String newName,
    String newDescription,
  ) {
    return _service.updateUser(docId, newName, newDescription);
  }
}
