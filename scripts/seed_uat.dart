import 'package:firebase_core/firebase_core.dart';
import 'package:flutter_application_1/firebase_options.dart';
import 'package:flutter_application_1/data/user_data_source_impl.dart';
import 'package:flutter_application_1/data/property_listing_data_source_impl.dart';
import 'package:flutter_application_1/data/booking_data_source_impl.dart';

Future<void> main() async {
  try {
    await Firebase.initializeApp(
      options: DefaultFirebaseOptions.currentPlatform,
    );

    final userDataSource = UserDataSourceImpl();
    final propertyDataSource = PropertyListingDataSourceImpl();
    final bookingDataSource = BookingDataSourceImpl();

    // Seed users
    final users = [
      {'id': 'user1', 'name': 'Test User One', 'email': 'test1@example.com'},
      {'id': 'user2', 'name': 'Test User Two', 'email': 'test2@example.com'},
    ];

    for (final u in users) {
      try {
        await userDataSource.createUser(u, id: '', name: '', email: '');
      // ignore: empty_catches
      } catch (e) {
      }
    }

    // Seed properties
    final properties = [
      {'id': 'property1', 'title': 'Cozy Apartment', 'description': 'A cozy place for UAT testers.', 'price': 80, 'ownerId': 'user1'},
      {'id': 'property2', 'title': 'Beach House', 'description': 'Sunny beach house.', 'price': 200, 'ownerId': 'user2'},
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

    // Seed bookings
    final bookings = [
      {'id': 'booking1', 'propertyId': 'property1', 'userId': 'user1', 'startDate': '2025-01-01', 'endDate': '2025-01-05'},
    ];

    for (final b in bookings) {
      try {
        await bookingDataSource.createBooking(b);
      // ignore: empty_catches
      } catch (e) {
      }
    }

  // ignore: empty_catches
  } catch (e) {
  }
}
