import 'package:flutter_application_1/data/property_listing_data_source_impl.dart';
import 'package:flutter_application_1/data/user_data_source_impl.dart';
// Import other data sources as needed

class UATSeeder {
  final PropertyListingDataSourceImpl propertyListingDataSource;
  final UserDataSourceImpl userDataSource;
  // Add other data sources as needed

  UATSeeder({
    required this.propertyListingDataSource,
    required this.userDataSource,
    // Add other data sources as needed
  });

  Future<void> seed() async {
    // Seed users
    // Add user seeding here if needed, for example:
    // await userDataSource.createUser({...});

    // Seed property listings
    await propertyListingDataSource.createProperty({
      'id': 'property1',
      'title': 'Sample Property',
      'description': 'A nice place for UAT.',
      'price': 100,
      'ownerId': 'user1',
      // Add other fields as needed
    }, id: 'property1', title: 'Sample Property', description: 'A nice place for UAT.', price: 100, ownerId: 'user1');

    // Seed other entities (bookings, reviews, etc.) as needed
  }
}