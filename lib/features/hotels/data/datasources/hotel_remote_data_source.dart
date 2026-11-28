import 'package:travel_booking_app/core/network/api/api_consumer.dart';
import 'package:travel_booking_app/core/network/network_config.dart';
import 'package:travel_booking_app/features/hotels/data/models/hotel_model.dart';

class HotelRemoteDataSource {
  const HotelRemoteDataSource({required this.apiConsumer});

  final ApiConsumer apiConsumer;

  Future<List<HotelModel>> getHotels({
    required double latitude,
    required double longitude,
    required int radiusInMeters,
    int limit = 20,
  }) async {
    final apiKey = NetworkConfig.geoapifyApiKey.trim();
    if (apiKey.isEmpty || apiKey == 'YOUR_KEY') {
      throw StateError(
        'Geoapify API key is missing. Run with '
        '--dart-define=GEOAPIFY_API_KEY=YOUR_KEY.',
      );
    }

    final response = await apiConsumer.get(
      'places',
      queryParameters: {
        'categories': 'accommodation.hotel',
        'filter': 'circle:$longitude,$latitude,$radiusInMeters',
        'limit': limit,
        'apiKey': apiKey,
      },
    );

    final responseMap = _asStringMap(response);
    final features = responseMap['features'];
    if (features is! List) {
      throw const FormatException(
        'Geoapify response does not contain hotel features.',
      );
    }

    return features
        .whereType<Map>()
        .map(
          (feature) =>
              HotelModel.fromGeoJsonFeature(Map<String, dynamic>.from(feature)),
        )
        .toList(growable: false);
  }

  Map<String, dynamic> _asStringMap(dynamic value) {
    if (value is Map<String, dynamic>) return value;
    if (value is Map) return Map<String, dynamic>.from(value);
    return const {};
  }
}
