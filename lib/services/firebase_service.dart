import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

class FirebaseService {

  static String get userId {
    final uid = FirebaseAuth.instance.currentUser?.uid;

    if (uid == null) {
      throw StateError('User must be signed in');
    }

    return uid;
  }

  static CollectionReference get contacts =>
      FirebaseFirestore.instance
          .collection('users')
          .doc(userId)
          .collection('contacts');

  static Future<void> addContact(
      String name, String phone) async {
    await contacts.add({
      'name': name,
      'phone': phone,
    });
  }

  static Future<void> deleteContact(String id) async {
    await contacts.doc(id).delete();
  }
}
