import 'package:flutter/material.dart';
import 'package:travel_booking_app/features/hotels/domain/entities/hotel.dart';
import 'package:travel_booking_app/features/hotels/presentation/views/booking_view.dart';
import 'package:travel_booking_app/features/hotels/presentation/widgets/hotel_image.dart';

class HotelDetailsView extends StatelessWidget {
  const HotelDetailsView({super.key, required this.hotel});

  final HotelEntity hotel;

  @override
  Widget build(BuildContext context) {
    final category = hotel.categories.isEmpty
        ? 'Hotel'
        : hotel.categories.last.split('.').last.replaceAll('_', ' ');

    return Scaffold(
      backgroundColor: const Color(0xFFF8F6F0),
      appBar: AppBar(
        backgroundColor: const Color(0xFFF8F6F0),
        title: const Text('Hotel details'),
      ),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(20),
          children: [
            const HotelImage(
              width: double.infinity,
              height: 190,
              borderRadius: BorderRadius.all(Radius.circular(24)),
            ),
            const SizedBox(height: 22),
            Text(
              hotel.name,
              style: const TextStyle(fontSize: 26, fontWeight: FontWeight.w800),
            ),
            const SizedBox(height: 8),
            _DetailRow(icon: Icons.category_outlined, text: category),
            const SizedBox(height: 8),
            _DetailRow(icon: Icons.location_on_outlined, text: hotel.address),
            const SizedBox(height: 8),
            _DetailRow(
              icon: Icons.map_outlined,
              text:
                  '${hotel.latitude.toStringAsFixed(5)}, '
                  '${hotel.longitude.toStringAsFixed(5)}',
            ),
            if (hotel.distance case final distance?) ...[
              const SizedBox(height: 8),
              _DetailRow(
                icon: Icons.near_me_outlined,
                text: distance >= 1000
                    ? '${(distance / 1000).toStringAsFixed(1)} km away'
                    : '${distance.toStringAsFixed(0)} m away',
              ),
            ],
            if (hotel.website case final website?) ...[
              const SizedBox(height: 8),
              _DetailRow(icon: Icons.language, text: website),
            ],
            const SizedBox(height: 24),
            const Text(
              'Booking details and prices are not provided by the places data source. '
              'This demo saves your booking locally.',
              style: TextStyle(color: Colors.black54, height: 1.5),
            ),
            const SizedBox(height: 24),
            FilledButton.icon(
              style: FilledButton.styleFrom(
                backgroundColor: const Color(0xFF426B50),
                padding: const EdgeInsets.symmetric(vertical: 16),
              ),
              onPressed: () => Navigator.of(context).push(
                MaterialPageRoute<void>(
                  builder: (_) => BookingView(hotel: hotel),
                ),
              ),
              icon: const Icon(Icons.calendar_month_outlined),
              label: const Text('Book this hotel'),
            ),
          ],
        ),
      ),
    );
  }
}

class _DetailRow extends StatelessWidget {
  const _DetailRow({required this.icon, required this.text});

  final IconData icon;
  final String text;

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Icon(icon, size: 18, color: const Color(0xFF426B50)),
        const SizedBox(width: 9),
        Expanded(child: Text(text, style: const TextStyle(height: 1.4))),
      ],
    );
  }
}
