import 'package:travel_booking_app/features/hotels/domain/entities/booking.dart';
import 'package:travel_booking_app/features/hotels/domain/repositories/hotel_repository.dart';

class CreateBookingUseCase {
  const CreateBookingUseCase(this.repository);

  final HotelRepository repository;

  Future<BookingEntity> call(BookingEntity booking) {
    return repository.createBooking(booking);
  }
}
