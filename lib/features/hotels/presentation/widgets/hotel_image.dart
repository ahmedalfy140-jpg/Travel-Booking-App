import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';

class HotelImage extends StatelessWidget {
  const HotelImage({
    super.key,
    required this.width,
    required this.height,
    required this.borderRadius,
  });

  static const imageUrl =
      'https://images.unsplash.com/photo-1660676693968-5b2f500e56ad'
      '?auto=format&fit=crop&w=1000&q=80';

  final double width;
  final double height;
  final BorderRadius borderRadius;

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: borderRadius,
      child: SizedBox(
        width: width,
        height: height,
        child: CachedNetworkImage(
          imageUrl: imageUrl,
          fit: BoxFit.cover,
          placeholder: (_, _) => Container(
            color: const Color(0xFFE5EBDD),
            alignment: Alignment.center,
            child: const CircularProgressIndicator(
              color: Color(0xFF426B50),
              strokeWidth: 2,
            ),
          ),
          errorWidget: (_, _, _) => Container(
            color: const Color(0xFFE5EBDD),
            alignment: Alignment.center,
            child: const Icon(
              Icons.hotel_rounded,
              color: Color(0xFF426B50),
              size: 34,
            ),
          ),
        ),
      ),
    );
  }
}
