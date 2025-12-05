import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_application_1/firebase_options.dart';
import 'package:flutter_application_1/data/booking_data_source_impl.dart';

Future<void> main() async {
  try {
    await Firebase.initializeApp(
      options: DefaultFirebaseOptions.currentPlatform,
    );
    if (kDebugMode) {
      print('Firebase initialized for seed_bookings');
    }

    final bookingDataSource = BookingDataSourceImpl();

    final bookings = [
      {
        'id': 'booking1',
        'propertyId': 'property1',
        'userId': 'user1',
        'startDate': '2025-01-01',
        'endDate': '2025-01-05',
      },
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
