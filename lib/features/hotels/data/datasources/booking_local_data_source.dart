import 'package:flutter/material.dart';
import 'package:hive_ce/hive.dart';
import 'package:travel_booking_app/features/hotels/data/models/booking_model.dart';

class BookingLocalDataSource {
  const BookingLocalDataSource({required this.bookingsBox});

  final Box<Map> bookingsBox;

  Future<BookingModel> saveBooking(BookingModel booking) async {
    await bookingsBox.put(booking.id, booking.toMap());

  debugPrint('HIVE BOX LENGTH: ${bookingsBox.length}');
  debugPrint('HIVE SAVED KEYS: ${bookingsBox.keys.toList()}');
    return booking;
  }

  List<BookingModel> getBookings() {
    return bookingsBox.values
        .whereType<Map>()
        .map(BookingModel.fromMap)
        .toList(growable: false);
  }
  Future<void> deleteBooking(String bookingId) async {
  await bookingsBox.delete(bookingId);
}

Future<void> clearBookings() async {
  await bookingsBox.clear();
}
}
