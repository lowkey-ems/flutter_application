import 'package:firebase_core/firebase_core.dart';
import 'package:flutter_application_1/firebase_options.dart';
import 'package:flutter_application_1/data/user_data_source_impl.dart';

Future<void> main() async {
  try {
    await Firebase.initializeApp(
      options: DefaultFirebaseOptions.currentPlatform,
    );

    final userDataSource = UserDataSourceImpl();

    // Sample users to seed
    final users = [
      {
        'id': 'user1',
        'name': 'Test User One',
        'email': 'test1@example.com',
      },
      {
        'id': 'user2',
        'name': 'Test User Two',
        'email': 'test2@example.com',
      },
    ];

    for (final user in users) {
      try {
        // Adjust to your data source method signature if needed
        await userDataSource.createUser(user, id: '', name: '', email: '');
      // ignore: empty_catches
      } catch (e) {
      }
    }

  // ignore: empty_catches
  } catch (e) {
  }
}
