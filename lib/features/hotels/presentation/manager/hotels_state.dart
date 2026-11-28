import 'package:equatable/equatable.dart';
import 'package:travel_booking_app/features/hotels/domain/entities/hotel.dart';

sealed class HotelsState extends Equatable {
  const HotelsState();

  @override
  List<Object?> get props => const [];
}

final class HotelsInitial extends HotelsState {
  const HotelsInitial();
}

final class HotelsLoading extends HotelsState {
  const HotelsLoading();
}

final class HotelsSuccess extends HotelsState {
  const HotelsSuccess(this.hotels);

  final List<HotelEntity> hotels;

  @override
  List<Object?> get props => [hotels];
}

final class HotelsFailure extends HotelsState {
  const HotelsFailure(this.message);

  final String message;

  @override
  List<Object?> get props => [message];
}
