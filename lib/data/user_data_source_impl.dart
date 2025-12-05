import 'package:cloud_firestore/cloud_firestore.dart';

class UserDataSourceImpl {
  final _users = FirebaseFirestore.instance.collection('users');

  Future<void> createUser(Map<String, dynamic> user, {required String id, required String name, required String email}) async {
    final id = user['id'] as String?;
    if (id == null) throw ArgumentError('User id is required');
    await _users.doc(id).set(user);
  }
}
