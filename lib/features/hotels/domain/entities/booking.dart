class BookingEntity {
  const BookingEntity({
    required this.id,
    required this.hotelId,
    required this.hotelName,
    required this.checkIn,
    required this.checkOut,
    required this.guests,
    required this.createdAt,
  });

  final String id;
  final String hotelId;
  final String hotelName;
  final DateTime checkIn;
  final DateTime checkOut;
  final int guests;
  final DateTime createdAt;
}
