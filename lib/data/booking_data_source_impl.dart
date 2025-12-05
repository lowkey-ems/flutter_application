// ignore_for_file: prefer_typing_uninitialized_variables

class BookingDataSourceImpl {
  final _bookings = FirebaseFirestore.instance.collection('bookings');

  Future<void> createBooking(Map<String, dynamic> booking) async {
    final id = booking['id'] as String?;
    if (id == null) throw ArgumentError('Booking id is required');
    await _bookings.doc(id).set(booking);
  }
}

class FirebaseFirestore {
  static var instance;
}
