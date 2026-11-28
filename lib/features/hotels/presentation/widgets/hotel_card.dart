import 'package:flutter/material.dart';
import 'package:travel_booking_app/features/hotels/domain/entities/hotel.dart';
import 'package:travel_booking_app/features/hotels/presentation/views/hotel_details_view.dart';
import 'package:travel_booking_app/features/hotels/presentation/widgets/hotel_image.dart';

class HotelCard extends StatelessWidget {
  const HotelCard({super.key, required this.hotel});

  final HotelEntity hotel;

  @override
  Widget build(BuildContext context) {
    final category = hotel.categories.isEmpty
        ? 'Hotel'
        : hotel.categories.last.split('.').last.replaceAll('_', ' ');

    return Card(
      margin: const EdgeInsets.only(bottom: 14),
      elevation: 0,
      color: Colors.white,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(18),
        side: BorderSide(color: Colors.grey.shade200),
      ),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: () => Navigator.of(context).push(
          MaterialPageRoute<void>(
            builder: (_) => HotelDetailsView(hotel: hotel),
          ),
        ),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Row(
            children: [
              HotelImage(
                width: 58,
                height: 58,
                borderRadius: BorderRadius.circular(15),
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      hotel.name,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w700,
                        color: Color(0xFF20251F),
                      ),
                    ),
                    const SizedBox(height: 5),
                    Text(
                      hotel.address,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        fontSize: 12,
                        color: Colors.grey.shade600,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Row(
                      children: [
                        const Icon(
                          Icons.category_outlined,
                          size: 14,
                          color: Color(0xFF426B50),
                        ),
                        const SizedBox(width: 5),
                        Text(
                          category,
                          style: const TextStyle(
                            color: Color(0xFF426B50),
                            fontSize: 12,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        if (hotel.distance case final distance?) ...[
                          const SizedBox(width: 12),
                          const Icon(
                            Icons.near_me_outlined,
                            size: 14,
                            color: Color(0xFF426B50),
                          ),
                          const SizedBox(width: 4),
                          Text(
                            _formatDistance(distance),
                            style: const TextStyle(
                              color: Color(0xFF426B50),
                              fontSize: 12,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ],
                      ],
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 8),
              const Icon(Icons.chevron_right, color: Color(0xFF426B50)),
            ],
          ),
        ),
      ),
    );
  }

  String _formatDistance(double distance) {
    if (distance >= 1000) return '${(distance / 1000).toStringAsFixed(1)} km';
    return '${distance.toStringAsFixed(0)} m';
  }
}
