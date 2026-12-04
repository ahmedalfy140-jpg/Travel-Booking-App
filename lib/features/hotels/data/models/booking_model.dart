import 'package:travel_booking_app/features/hotels/domain/entities/booking.dart';

class BookingModel extends BookingEntity {
  const BookingModel({
    required super.id,
    required super.hotelId,
    required super.hotelName,
    required super.checkIn,
    required super.checkOut,
    required super.guests,
    required super.createdAt,
  });

  factory BookingModel.fromEntity(BookingEntity booking) {
    return BookingModel(
      id: booking.id,
      hotelId: booking.hotelId,
      hotelName: booking.hotelName,
      checkIn: booking.checkIn,
      checkOut: booking.checkOut,
      guests: booking.guests,
      createdAt: booking.createdAt,
    );
  }

  factory BookingModel.fromMap(Map<dynamic, dynamic> map) {
    return BookingModel(
      id: map['id'].toString(),
      hotelId: map['hotelId'] as String,
      hotelName: map['hotelName'] as String,
      checkIn: DateTime.parse(map['checkIn'] as String),
      checkOut: DateTime.parse(map['checkOut'] as String),
      guests: (map['guests'] as num).toInt(),
      createdAt: DateTime.parse(map['createdAt'] as String),
    );
  }

  Map<String, Object> toMap() => {
    'id': id,
    'hotelId': hotelId,
    'hotelName': hotelName,
    'checkIn': checkIn.toIso8601String(),
    'checkOut': checkOut.toIso8601String(),
    'guests': guests,
    'createdAt': createdAt.toIso8601String(),
  };
}
