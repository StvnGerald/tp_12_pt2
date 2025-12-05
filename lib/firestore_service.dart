import 'package:cloud_firestore/cloud_firestore.dart';

class FirestoreService {
  final CollectionReference users = FirebaseFirestore.instance.collection(
    'users',
  );

  // Fungsi untuk menambah data user baru
  Future<void> createUser(String name, String description) {
    return users.add({
      'name': name,
      'description': description,
      'createdAt': DateTime.now(),
    });
  }

  // Fungsi untuk menghapus data user berdasarkan docId
  Future<void> deleteUser(String docId) {
    return users.doc(docId).delete();
  }

  // Fungsi untuk mengupdate data user berdasarkan docId
  Future<void> updateUser(String docId, String newName, String newDescription) {
    return users.doc(docId).update({
      'name': newName,
      'description': newDescription,
      'updatedAt': DateTime.now(), // Opsional: tambahkan timestamp update
    });
  }

  // Fungsi untuk mendapatkan stream data user
  Stream<QuerySnapshot> streamUsers() {
    return users.snapshots();
  }
}
