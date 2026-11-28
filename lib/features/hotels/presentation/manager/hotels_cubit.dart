import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:travel_booking_app/features/hotels/domain/usecases/get_hotels_usecase.dart';
import 'package:travel_booking_app/features/hotels/presentation/manager/hotels_state.dart';

class HotelsCubit extends Cubit<HotelsState> {
  HotelsCubit({required this.getHotelsUseCase}) : super(const HotelsInitial());

  final GetHotelsUseCase getHotelsUseCase;

  Future<void> loadHotels({
    required double latitude,
    required double longitude,
    required int radiusInMeters,
  }) async {
    emit(const HotelsLoading());
    try {
      final hotels = await getHotelsUseCase(
        latitude: latitude,
        longitude: longitude,
        radiusInMeters: radiusInMeters,
      );
      emit(HotelsSuccess(hotels));
    } catch (error) {
      emit(HotelsFailure(error.toString()));
    }
  }
}
