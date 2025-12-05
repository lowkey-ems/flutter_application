import 'package:cloud_firestore/cloud_firestore.dart';

class PropertyListingDataSourceImpl {
  final _properties = FirebaseFirestore.instance.collection('properties');

  Future<void> createProperty(Map<String, dynamic> property, {required String id, required String title, required String description, required int price, required String ownerId}) async {
    final id = property['id'] as String?;
    if (id == null) throw ArgumentError('Property id is required');
    await _properties.doc(id).set(property);
  }
}
