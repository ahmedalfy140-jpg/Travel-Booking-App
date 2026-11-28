import 'package:travel_booking_app/features/hotels/domain/entities/hotel.dart';
import 'package:travel_booking_app/features/hotels/domain/repositories/hotel_repository.dart';

class GetHotelsUseCase {
  const GetHotelsUseCase(this.repository);

  final HotelRepository repository;

  Future<List<HotelEntity>> call({
    required double latitude,
    required double longitude,
    required int radiusInMeters,
    int limit = 20,
  }) {
    return repository.getHotels(
      latitude: latitude,
      longitude: longitude,
      radiusInMeters: radiusInMeters,
      limit: limit,
    );
  }
}
