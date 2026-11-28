import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:travel_booking_app/core/di/injection_container.dart';
import 'package:travel_booking_app/features/destinations/domain/entities/destination.dart';
import 'package:travel_booking_app/features/hotels/presentation/manager/hotels_cubit.dart';
import 'package:travel_booking_app/features/hotels/presentation/manager/hotels_state.dart';
import 'package:travel_booking_app/features/hotels/presentation/widgets/hotel_card.dart';

class HotelsView extends StatelessWidget {
  const HotelsView({super.key, required this.destination});

  final DestinationEntity destination;

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => sl<HotelsCubit>()
        ..loadHotels(
          latitude: destination.latitude,
          longitude: destination.longitude,
          radiusInMeters: destination.radiusInMeters,
        ),
      child: Scaffold(
        backgroundColor: const Color(0xFFF8F6F0),
        appBar: AppBar(
          backgroundColor: const Color(0xFFF8F6F0),
          title: Text('Hotels in ${destination.name}'),
        ),
        body: BlocBuilder<HotelsCubit, HotelsState>(
          builder: (context, state) {
            return switch (state) {
              HotelsLoading() => const Center(
                child: CircularProgressIndicator(color: Color(0xFF426B50)),
              ),
              HotelsFailure(:final message) => _MessageState(
                icon: Icons.wifi_off_rounded,
                title: 'Could not load hotels',
                message: message,
                action: TextButton.icon(
                  onPressed: () => context.read<HotelsCubit>().loadHotels(
                    latitude: destination.latitude,
                    longitude: destination.longitude,
                    radiusInMeters: destination.radiusInMeters,
                  ),
                  icon: const Icon(Icons.refresh),
                  label: const Text('Try again'),
                ),
              ),
              HotelsSuccess(:final hotels) when hotels.isEmpty =>
                const _MessageState(
                  icon: Icons.hotel_outlined,
                  title: 'No hotels found nearby',
                  message: 'Try a different destination or search radius.',
                ),
              HotelsSuccess(:final hotels) => ListView.separated(
                padding: const EdgeInsets.all(20),
                itemCount: hotels.length,
                separatorBuilder: (_, _) => const SizedBox(height: 2),
                itemBuilder: (context, index) =>
                    HotelCard(hotel: hotels[index]),
              ),
              _ => const SizedBox.shrink(),
            };
          },
        ),
      ),
    );
  }
}

class _MessageState extends StatelessWidget {
  const _MessageState({
    required this.icon,
    required this.title,
    required this.message,
    this.action,
  });

  final IconData icon;
  final String title;
  final String message;
  final Widget? action;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(28),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon, size: 52, color: const Color(0xFF426B50)),
            const SizedBox(height: 14),
            Text(
              title,
              textAlign: TextAlign.center,
              style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w700),
            ),
            const SizedBox(height: 8),
            Text(message, textAlign: TextAlign.center),
            ?action,
          ],
        ),
      ),
    );
  }
}
