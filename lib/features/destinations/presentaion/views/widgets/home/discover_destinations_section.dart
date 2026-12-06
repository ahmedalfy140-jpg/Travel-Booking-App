import 'package:flutter/material.dart';
import 'package:travel_booking_app/features/destinations/domain/entities/destination.dart';
import 'package:travel_booking_app/features/destinations/presentaion/views/widgets/destination_card.dart';

class DiscoverDestinationsSection extends StatelessWidget {
  const DiscoverDestinationsSection({
    super.key,
    required this.destinations,
    required this.favoriteIds,
    required this.onFavoriteTap,
  });

  final List<DestinationEntity> destinations;
  final Set<String> favoriteIds;
  final ValueChanged<DestinationEntity> onFavoriteTap;

  @override
  Widget build(BuildContext context) {
    if (destinations.isEmpty) {
      return Container(
        width: double.infinity,
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(18),
        ),
        child: Text(
          'No destinations found. Try another search.',
          textAlign: TextAlign.center,
          style: TextStyle(color: Colors.grey.shade600),
        ),
      );
    }

    return SizedBox(
      height: 235,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        itemCount: destinations.length,
        separatorBuilder: (_, _) => const SizedBox(width: 14),
        itemBuilder: (context, index) {
          final destination = destinations[index];
          return SizedBox(
            width: 285,
            child: DestinationCard(
              destination: destination,
              height: 235,
              isFavorite: favoriteIds.contains(destination.id),
              onFavoriteTap: () => onFavoriteTap(destination),
              heroTag: 'discover_${destination.id}',
            ),
          );
        },
      ),
    );
  }
}
