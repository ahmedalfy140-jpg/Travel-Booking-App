import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:travel_booking_app/core/di/injection_container.dart';
import 'package:travel_booking_app/features/destinations/domain/entities/destination.dart';
import 'package:travel_booking_app/features/destinations/presentaion/manager/cubit/cubit/destinations_list_cubit.dart';
import 'package:travel_booking_app/features/destinations/presentaion/views/widgets/destination_card.dart';
import 'package:travel_booking_app/features/destinations/presentaion/views/home_view.dart';
import 'package:travel_booking_app/features/hotels/presentation/views/bookings_view.dart';

const _forestGreen = Color(0xFF426B50);
const _pageBackground = Color(0xFFF7F7F2);

class DestinationsView extends StatelessWidget {
  const DestinationsView({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => sl<DestinationsListCubit>(),
      child: const _DestinationsShell(),
    );
  }
}

class _DestinationsShell extends StatefulWidget {
  const _DestinationsShell();

  @override
  State<_DestinationsShell> createState() => _DestinationsShellState();
}

class _DestinationsShellState extends State<_DestinationsShell> {
  int _selectedIndex = 0;
  final Set<String> _favoriteIds = {};
  final _bookingsPageKey = GlobalKey<BookingsViewState>();

  void _selectTab(int index) {
    setState(() => _selectedIndex = index);
    if (index == 3) _bookingsPageKey.currentState?.reload();
  }

  void _toggleFavorite(DestinationEntity destination) {
    setState(() {
      if (!_favoriteIds.add(destination.id)) {
        _favoriteIds.remove(destination.id);
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<DestinationsListCubit, List<DestinationEntity>>(
      builder: (context, destinations) {
        return Scaffold(
          backgroundColor: _pageBackground,
          body: IndexedStack(
            index: _selectedIndex,
            children: [
              HomeView(
                destinations: destinations,
                favoriteIds: _favoriteIds,
                onFavoriteTap: _toggleFavorite,
                onExploreTap: () => setState(() => _selectedIndex = 1),
                onProfileTap: () => _selectTab(4),
              ),
              _DestinationCollectionPage(
                title: 'Explore',
                subtitle: 'Find a place for your next trip.',
                destinations: destinations,
                favoriteIds: _favoriteIds,
                onFavoriteTap: _toggleFavorite,
              ),
              _DestinationCollectionPage(
                title: 'Your favorites',
                subtitle: 'The places you have saved for later.',
                destinations: destinations
                    .where(
                      (destination) => _favoriteIds.contains(destination.id),
                    )
                    .toList(),
                favoriteIds: _favoriteIds,
                onFavoriteTap: _toggleFavorite,
                emptyMessage: 'Save a destination and it will show up here.',
              ),
              BookingsView(
                key: _bookingsPageKey,
                onExploreTap: () => _selectTab(1),
              ),
              const _ProfilePage(),
            ],
          ),
          bottomNavigationBar: NavigationBar(
            selectedIndex: _selectedIndex,
            onDestinationSelected: _selectTab,
            backgroundColor: Colors.white,
            indicatorColor: const Color(0xFFE5EBDD),
            destinations: const [
              NavigationDestination(
                icon: Icon(Icons.home_outlined),
                selectedIcon: Icon(Icons.home_rounded),
                label: 'Home',
              ),
              NavigationDestination(
                icon: Icon(Icons.explore_outlined),
                selectedIcon: Icon(Icons.explore_rounded),
                label: 'Explore',
              ),
              NavigationDestination(
                icon: Icon(Icons.favorite_border),
                selectedIcon: Icon(Icons.favorite),
                label: 'Favorites',
              ),
              NavigationDestination(
                icon: Icon(Icons.luggage_outlined),
                selectedIcon: Icon(Icons.luggage),
                label: 'My trips',
              ),
              NavigationDestination(
                icon: Icon(Icons.person_outline),
                selectedIcon: Icon(Icons.person),
                label: 'Profile',
              ),
            ],
          ),
        );
      },
    );
  }
}

class _DestinationCollectionPage extends StatefulWidget {
  const _DestinationCollectionPage({
    required this.title,
    required this.subtitle,
    required this.destinations,
    required this.favoriteIds,
    required this.onFavoriteTap,
    this.emptyMessage = 'No destinations match your search.',
  });

  final String title;
  final String subtitle;
  final List<DestinationEntity> destinations;
  final Set<String> favoriteIds;
  final ValueChanged<DestinationEntity> onFavoriteTap;
  final String emptyMessage;

  @override
  State<_DestinationCollectionPage> createState() =>
      _DestinationCollectionPageState();
}

class _DestinationCollectionPageState
    extends State<_DestinationCollectionPage> {
  String _query = '';

  @override
  Widget build(BuildContext context) {
    final results = widget.destinations.where((destination) {
      final query = _query.trim().toLowerCase();
      return destination.name.toLowerCase().contains(query) ||
          destination.country.toLowerCase().contains(query);
    }).toList();

    return SafeArea(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(20, 24, 20, 16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  widget.title,
                  style: const TextStyle(
                    fontSize: 30,
                    fontWeight: FontWeight.w800,
                    color: Color(0xFF20251F),
                  ),
                ),
                const SizedBox(height: 6),
                Text(
                  widget.subtitle,
                  style: TextStyle(color: Colors.grey.shade600),
                ),
                const SizedBox(height: 18),
                TextField(
                  onChanged: (value) => setState(() => _query = value),
                  decoration: InputDecoration(
                    hintText: 'Search destinations',
                    prefixIcon: const Icon(Icons.search),
                    filled: true,
                    fillColor: Colors.white,
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(16),
                      borderSide: BorderSide.none,
                    ),
                  ),
                ),
              ],
            ),
          ),
          Expanded(
            child: results.isEmpty
                ? Center(
                    child: Padding(
                      padding: const EdgeInsets.all(24),
                      child: Text(
                        widget.emptyMessage,
                        textAlign: TextAlign.center,
                        style: TextStyle(color: Colors.grey.shade600),
                      ),
                    ),
                  )
                : ListView.separated(
                    padding: const EdgeInsets.fromLTRB(20, 4, 20, 24),
                    itemCount: results.length,
                    separatorBuilder: (_, _) => const SizedBox(height: 16),
                    itemBuilder: (context, index) {
                      final destination = results[index];
                      return DestinationCard(
                        destination: destination,
                        isFavorite: widget.favoriteIds.contains(destination.id),
                        onFavoriteTap: () => widget.onFavoriteTap(destination),
                        heroTag: '${widget.title}_${destination.id}',
                      );
                    },
                  ),
          ),
        ],
      ),
    );
  }
}

class _ProfilePage extends StatelessWidget {
  const _ProfilePage();

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Center(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const CircleAvatar(
                radius: 42,
                backgroundColor: Color(0xFFE5EBDD),
                child: Icon(Icons.person, size: 42, color: _forestGreen),
              ),
              const SizedBox(height: 16),
              const Text(
                'Your traveler profile',
                style: TextStyle(fontSize: 22, fontWeight: FontWeight.w700),
              ),
              const SizedBox(height: 8),
              Text(
                'Profile details and trip preferences can be added here.',
                textAlign: TextAlign.center,
                style: TextStyle(color: Colors.grey.shade600),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
