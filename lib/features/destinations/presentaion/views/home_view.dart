import 'package:flutter/material.dart';
import 'package:travel_booking_app/features/destinations/domain/entities/destination.dart';
import 'package:travel_booking_app/features/destinations/presentaion/views/widgets/home/home_header.dart';
import 'package:travel_booking_app/features/destinations/presentaion/views/widgets/home/home_search_field.dart';
import 'package:travel_booking_app/features/destinations/presentaion/views/widgets/home/home_section_title.dart';
import 'package:travel_booking_app/features/destinations/presentaion/views/widgets/home/discover_destinations_section.dart';
import 'package:travel_booking_app/features/destinations/presentaion/views/widgets/home/popular_destinations_section.dart';
import 'package:travel_booking_app/features/destinations/presentaion/views/widgets/home/explore_categories_section.dart';
import 'package:travel_booking_app/features/destinations/presentaion/views/widgets/home/hotels_quick_access_section.dart';

class HomeView extends StatefulWidget {
  const HomeView({
    super.key,
    required this.destinations,
    required this.favoriteIds,
    required this.onFavoriteTap,
    required this.onExploreTap,
    required this.onProfileTap,
  });

  final List<DestinationEntity> destinations;
  final Set<String> favoriteIds;
  final ValueChanged<DestinationEntity> onFavoriteTap;
  final VoidCallback onExploreTap;
  final VoidCallback onProfileTap;

  @override
  State<HomeView> createState() => _HomeViewState();
}

class _HomeViewState extends State<HomeView> {
  static const _categories = [
    'All',
    'Nature',
    'Mountains',
    'Beaches',
    'Cities',
  ];

  final _searchController = TextEditingController();
  String _query = '';
  String _selectedCategory = 'All';

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  List<DestinationEntity> get _searchResults {
    final query = _query.trim().toLowerCase();
    return widget.destinations.where((destination) {
      return destination.name.toLowerCase().contains(query) ||
          destination.country.toLowerCase().contains(query);
    }).toList();
  }

  List<DestinationEntity> get _discoveredDestinations {
    if (_selectedCategory == 'All') return _searchResults;

    return _searchResults.where((destination) {
      return switch (_selectedCategory) {
        'Nature' => const {'bali', 'switzerland'}.contains(destination.id),
        'Mountains' => destination.id == 'switzerland',
        'Beaches' => destination.id == 'bali',
        'Cities' => destination.id == 'paris',
        _ => true,
      };
    }).toList();
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: CustomScrollView(
        slivers: [
          SliverPadding(
            padding: const EdgeInsets.fromLTRB(20, 18, 20, 28),
            sliver: SliverList.list(
              children: [
                HomeHeader(onProfileTap: widget.onProfileTap),
                const SizedBox(height: 22),
                HomeSearchField(
                  controller: _searchController,
                  query: _query,
                  onChanged: (value) => setState(() => _query = value),
                  onClear: () {
                    _searchController.clear();
                    setState(() => _query = '');
                  },
                ),
                const SizedBox(height: 28),
                HotelsQuickAccessSection(destinations: widget.destinations),
                const SizedBox(height: 28),
                const HomeSectionTitle(
                  title: 'Discover Destinations',
                  subtitle: 'Find a place that feels like you.',
                ),
                const SizedBox(height: 14),
                DiscoverDestinationsSection(
                  destinations: _discoveredDestinations,
                  favoriteIds: widget.favoriteIds,
                  onFavoriteTap: widget.onFavoriteTap,
                ),
                const SizedBox(height: 28),
                HomeSectionTitle(
                  title: 'Popular Destinations',
                  subtitle: 'Places travelers love.',
                  action: TextButton(
                    onPressed: widget.onExploreTap,
                    child: const Text('See all'),
                  ),
                ),
                const SizedBox(height: 10),
                PopularDestinationsSection(
                  destinations: _searchResults,
                  favoriteIds: widget.favoriteIds,
                  onFavoriteTap: widget.onFavoriteTap,
                ),
                const SizedBox(height: 28),
                const HomeSectionTitle(
                  title: 'Explore Categories',
                  subtitle: 'Choose your kind of escape.',
                ),
                const SizedBox(height: 14),
                ExploreCategoriesSection(
                  categories: _categories,
                  selectedCategory: _selectedCategory,
                  onSelected: (category) =>
                      setState(() => _selectedCategory = category),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
