import 'package:flutter/material.dart';
import 'package:travel_booking_app/features/destinations/domain/entities/destination.dart';
import 'package:travel_booking_app/features/hotels/presentation/views/hotels_view.dart';

class HotelsQuickAccessSection extends StatelessWidget {
  const HotelsQuickAccessSection({super.key, required this.destinations});

  final List<DestinationEntity> destinations;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Find a hotel',
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.w800,
            color: Color(0xFF20251F),
          ),
        ),
        const SizedBox(height: 4),
        Text(
          'Choose a destination to see nearby stays.',
          style: TextStyle(fontSize: 12, color: Colors.grey.shade600),
        ),
        const SizedBox(height: 12),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: destinations
              .map((destination) {
                return OutlinedButton.icon(
                  style: OutlinedButton.styleFrom(
                    foregroundColor: const Color(0xFF426B50),
                    backgroundColor: Colors.white,
                    side: const BorderSide(color: Color(0xFFD7E1D4)),
                  ),
                  onPressed: () => Navigator.of(context).push(
                    MaterialPageRoute<void>(
                      builder: (_) => HotelsView(destination: destination),
                    ),
                  ),
                  icon: const Icon(Icons.hotel_outlined, size: 18),
                  label: Text(destination.name),
                );
              })
              .toList(growable: false),
        ),
      ],
    );
  }
}
