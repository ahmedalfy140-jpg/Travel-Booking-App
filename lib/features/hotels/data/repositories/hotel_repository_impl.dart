import 'package:travel_booking_app/features/hotels/data/datasources/booking_local_data_source.dart';
import 'package:travel_booking_app/features/hotels/data/datasources/hotel_remote_data_source.dart';
import 'package:travel_booking_app/features/hotels/data/models/booking_model.dart';
import 'package:travel_booking_app/features/hotels/domain/entities/booking.dart';
import 'package:travel_booking_app/features/hotels/domain/entities/hotel.dart';
import 'package:travel_booking_app/features/hotels/domain/repositories/hotel_repository.dart';

class HotelRepositoryImpl implements HotelRepository {
  const HotelRepositoryImpl({
    required this.remoteDataSource,
    required this.bookingLocalDataSource,
  });

  final HotelRemoteDataSource remoteDataSource;
  final BookingLocalDataSource bookingLocalDataSource;

  @override
  Future<List<HotelEntity>> getHotels({
    required double latitude,
    required double longitude,
    required int radiusInMeters,
    int limit = 20,
  }) {
    return remoteDataSource.getHotels(
      latitude: latitude,
      longitude: longitude,
      radiusInMeters: radiusInMeters,
      limit: limit,
    );
  }

  @override
  Future<BookingEntity> createBooking(BookingEntity booking) {
    return bookingLocalDataSource.saveBooking(BookingModel.fromEntity(booking));
  }

 @override
Future<void> deleteBooking(String bookingId) {
  return bookingLocalDataSource.deleteBooking(bookingId);
}

@override
Future<void> clearBookings() {
  return bookingLocalDataSource.clearBookings();
}
}
