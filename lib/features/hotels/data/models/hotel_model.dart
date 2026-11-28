import 'package:travel_booking_app/features/hotels/domain/entities/hotel.dart';

class HotelModel extends HotelEntity {
  const HotelModel({
    required super.id,
    required super.name,
    required super.address,
    required super.latitude,
    required super.longitude,
    required super.categories,
    super.distance,
    super.website,
  });

  factory HotelModel.fromGeoJsonFeature(Map<String, dynamic> feature) {
    final properties = _asStringMap(feature['properties']);
    final datasource = _asStringMap(properties['datasource']);
    final raw = _asStringMap(datasource['raw']);
    final categories = properties['categories'];

    return HotelModel(
      id:
          _firstNonEmpty([properties['place_id'], feature['id']]) ??
          '${properties['lat']}_${properties['lon']}',
      name:
          _firstNonEmpty([
            properties['name'],
            raw['name'],
            properties['address_line1'],
          ]) ??
          'Unnamed hotel',
      address:
          _firstNonEmpty([
            properties['formatted'],
            properties['address_line1'],
          ]) ??
          'Address unavailable',
      latitude: _toDouble(properties['lat']),
      longitude: _toDouble(properties['lon']),
      categories: categories is List
          ? categories.map((category) => category.toString()).toList()
          : const [],
      distance: properties['distance'] == null
          ? null
          : _toDouble(properties['distance']),
      website: _firstNonEmpty([properties['website'], raw['website']]),
    );
  }

  static Map<String, dynamic> _asStringMap(dynamic value) {
    if (value is Map<String, dynamic>) return value;
    if (value is Map) return Map<String, dynamic>.from(value);
    return const {};
  }

  static String? _firstNonEmpty(Iterable<dynamic> values) {
    for (final value in values) {
      final text = value?.toString().trim();
      if (text != null && text.isNotEmpty) return text;
    }
    return null;
  }

  static double _toDouble(dynamic value) {
    if (value is num) return value.toDouble();
    return double.tryParse(value?.toString() ?? '') ?? 0;
  }
}
