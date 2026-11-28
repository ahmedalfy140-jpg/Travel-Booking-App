class HotelEntity {
  const HotelEntity({
    required this.id,
    required this.name,
    required this.address,
    required this.latitude,
    required this.longitude,
    required this.categories,
    this.distance,
    this.website,
  });

  final String id;
  final String name;
  final String address;
  final double latitude;
  final double longitude;
  final List<String> categories;
  final double? distance;
  final String? website;
}
