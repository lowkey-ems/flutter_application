import 'package:firebase_core/firebase_core.dart';
import 'package:flutter_application_1/firebase_options.dart';
import 'package:flutter_application_1/data/property_listing_data_source_impl.dart';

Future<void> main() async {
  try {
    await Firebase.initializeApp(
      options: DefaultFirebaseOptions.currentPlatform,
    );

    final propertyDataSource = PropertyListingDataSourceImpl();

    final properties = [
      {
        'id': 'property1',
        'title': 'Cozy Apartment',
        'description': 'A cozy place for UAT testers.',
        'price': 80,
        'ownerId': 'user1',
      },
      {
        'id': 'property2',
        'title': 'Beach House',
        'description': 'Sunny beach house.',
        'price': 200,
        'ownerId': 'user2',
      },
    ];

    for (final p in properties) {
      try {
        await propertyDataSource.createProperty(
          p,
          id: p['id'] as String,
          title: p['title'] as String,
          description: p['description'] as String,
          price: p['price'] as int,
          ownerId: p['ownerId'] as String,
        );
      // ignore: empty_catches
      } catch (e) {
      }
    }

  // ignore: empty_catches
  } catch (e) {
  }
}
