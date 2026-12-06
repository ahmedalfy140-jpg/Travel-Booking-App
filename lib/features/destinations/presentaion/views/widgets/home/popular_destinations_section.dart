import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:travel_booking_app/features/destinations/domain/entities/destination.dart';
import 'package:travel_booking_app/features/destinations/presentaion/views/widgets/destination_details_view.dart';

class PopularDestinationsSection extends StatelessWidget {
  const PopularDestinationsSection({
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
      return Padding(
        padding: const EdgeInsets.symmetric(vertical: 18),
        child: Center(
          child: Text(
            'No destinations match your search.',
            style: TextStyle(color: Colors.grey.shade600),
          ),
        ),
      );
    }

    return Column(
      children: destinations
          .map(
            (destination) => _PopularDestinationTile(
              destination: destination,
              isFavorite: favoriteIds.contains(destination.id),
              onFavoriteTap: () => onFavoriteTap(destination),
            ),
          )
          .toList(growable: false),
    );
  }
}

class _PopularDestinationTile extends StatelessWidget {
  const _PopularDestinationTile({
    required this.destination,
    required this.isFavorite,
    required this.onFavoriteTap,
  });

  final DestinationEntity destination;
  final bool isFavorite;
  final VoidCallback onFavoriteTap;

  @override
  Widget build(BuildContext context) {
    final heroTag = 'popular_${destination.id}';
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Material(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
        child: InkWell(
          borderRadius: BorderRadius.circular(18),
          onTap: () => Navigator.of(context).push(
            MaterialPageRoute<void>(
              builder: (_) => DestinationDetailsView(
                destinationEntity: destination,
                heroTag: heroTag,
              ),
            ),
          ),
          child: Padding(
            padding: const EdgeInsets.all(10),
            child: Row(
              children: [
                Hero(
                  tag: heroTag,
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(13),
                    child: CachedNetworkImage(
                      imageUrl: destination.imageUrl,
                      width: 76,
                      height: 76,
                      fit: BoxFit.cover,
                      errorWidget: (_, _, _) => Container(
                        width: 76,
                        height: 76,
                        color: const Color(0xFFE5EBDD),
                        child: const Icon(Icons.image_not_supported_outlined),
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 13),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        destination.name,
                        style: const TextStyle(
                          fontSize: 15,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      const SizedBox(height: 5),
                      Text(
                        destination.country,
                        style: TextStyle(
                          fontSize: 12,
                          color: Colors.grey.shade600,
                        ),
                      ),
                    ],
                  ),
                ),
                IconButton(
                  tooltip: isFavorite
                      ? 'Remove from favorites'
                      : 'Add to favorites',
                  onPressed: onFavoriteTap,
                  icon: Icon(
                    isFavorite ? Icons.favorite : Icons.favorite_border,
                    color: isFavorite
                        ? Colors.redAccent
                        : const Color(0xFF426B50),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
