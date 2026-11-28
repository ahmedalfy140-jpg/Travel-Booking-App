import 'package:hive_ce/hive.dart';
import 'package:travel_booking_app/features/hotels/data/models/booking_model.dart';

class BookingLocalDataSource {
  const BookingLocalDataSource({required this.bookingsBox});

  final Box<Map> bookingsBox;

  Future<BookingModel> saveBooking(BookingModel booking) async {
    await bookingsBox.put(booking.id, booking.toMap());
    return booking;
  }

  List<BookingModel> getBookings() {
    return bookingsBox.values
        .whereType<Map>()
        .map(BookingModel.fromMap)
        .toList(growable: false);
  }
}
