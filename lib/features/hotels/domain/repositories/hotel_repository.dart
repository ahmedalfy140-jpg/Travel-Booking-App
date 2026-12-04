import 'package:travel_booking_app/features/hotels/domain/entities/booking.dart';
import 'package:travel_booking_app/features/hotels/domain/entities/hotel.dart';

abstract interface class HotelRepository {
  Future<void> deleteBooking(String bookingId);

Future<void> clearBookings();
  Future<List<HotelEntity>> getHotels({
    required double latitude,
    required double longitude,
    required int radiusInMeters,
    int limit = 20,
  });

  Future<BookingEntity> createBooking(BookingEntity booking);
}
