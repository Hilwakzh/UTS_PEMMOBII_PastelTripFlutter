
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../providers/destination_provider.dart';
import '../widgets/search_field.dart';
import '../widgets/category_item.dart';
import '../widgets/destination_card.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  static const Color primary = Color(0xFFB58CA8);
  static const Color background = Color(0xFFFFF8FB);

  @override
  Widget build(BuildContext context) {
    return Consumer<DestinationProvider>(
      builder: (context, provider, child) {
        final destinations = provider.filteredDestinations;

        return Scaffold(
          backgroundColor: background,
          body: SafeArea(
            child: SingleChildScrollView(
              padding: const EdgeInsets.symmetric(
                horizontal: 22,
                vertical: 15,
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      const Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Hello, Traveler! ✨',
                              style: TextStyle(
                                fontSize: 14,
                                color: Color(0xFF998D9E),
                              ),
                            ),
                            SizedBox(height: 5),
                            Text(
                              'Where to today?',
                              style: TextStyle(
                                fontSize: 23,
                                fontWeight: FontWeight.bold,
                                color: Color(0xFF554B60),
                              ),
                            ),
                          ],
                        ),
                      ),
                      Container(
                        padding: const EdgeInsets.all(12),
                        decoration: BoxDecoration(
                          color: const Color(0xFFF3E5ED),
                          borderRadius: BorderRadius.circular(16),
                        ),
                        child: const Icon(
                          Icons.flight_takeoff,
                          color: primary,
                          size: 26,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 25),

                  SearchField(
                    onChanged: provider.searchDestination,
                  ),
                  const SizedBox(height: 25),

                  if (!provider.showFavorites) ...[
                    Container(
                      height: 165,
                      width: double.infinity,
                      padding: const EdgeInsets.all(20),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(23),
                        gradient: const LinearGradient(
                          colors: [
                            Color(0xFFB58CA8),
                            Color(0xFFE8BFD2),
                            Color(0xFFF3DDE8),
                          ],
                          begin: Alignment.topLeft,
                          end: Alignment.bottomRight,
                        ),
                      ),
                      child: Stack(
                        children: [
                          const Positioned(
                            right: 0,
                            bottom: 0,
                            child: Icon(
                              Icons.flight_takeoff_rounded,
                              size: 95,
                              color: Color(0x66FFFFFF),
                            ),
                          ),
                          const Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Text(
                                'EXPLORE THE WORLD',
                                style: TextStyle(
                                  color: Colors.white70,
                                  fontSize: 10,
                                  letterSpacing: 2,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              SizedBox(height: 10),
                              Text(
                                'Your next adventure\nstarts here!',
                                style: TextStyle(
                                  color: Colors.white,
                                  fontSize: 21,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 27),

                    const Text(
                      'Explore Categories',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: Color(0xFF554B60),
                      ),
                    ),
                    const SizedBox(height: 15),

                    SizedBox(
                      height: 48,
                      child: ListView(
                        scrollDirection: Axis.horizontal,
                        children: [
                          CategoryItem(
                            title: 'All',
                            icon: Icons.explore,
                            isSelected:
                                provider.selectedCategory == 'All',
                            onTap: () => provider.selectCategory('All'),
                          ),
                          CategoryItem(
                            title: 'Beach',
                            icon: Icons.beach_access,
                            isSelected:
                                provider.selectedCategory == 'Beach',
                            onTap: () => provider.selectCategory('Beach'),
                          ),
                          CategoryItem(
                            title: 'Mountain',
                            icon: Icons.landscape,
                            isSelected:
                                provider.selectedCategory == 'Mountain',
                            onTap: () => provider.selectCategory('Mountain'),
                          ),
                          CategoryItem(
                            title: 'City',
                            icon: Icons.location_city,
                            isSelected:
                                provider.selectedCategory == 'City',
                            onTap: () => provider.selectCategory('City'),
                          ),
                          CategoryItem(
                            title: 'Nature',
                            icon: Icons.forest,
                            isSelected:
                                provider.selectedCategory == 'Nature',
                            onTap: () => provider.selectCategory('Nature'),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 27),
                  ],

                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        provider.showFavorites
                            ? 'My Favorites ❤️'
                            : 'Popular Destinations',
                        style: const TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                          color: Color(0xFF554B60),
                        ),
                      ),
                      Text(
                        '${destinations.length} places',
                        style: const TextStyle(
                          color: Color(0xFFB58CA8),
                          fontSize: 12,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 17),

                  if (destinations.isEmpty)
                    const Padding(
                      padding: EdgeInsets.symmetric(vertical: 45),
                      child: Center(
                        child: Column(
                          children: [
                            Icon(
                              Icons.travel_explore,
                              size: 55,
                              color: Color(0xFFD7B9CC),
                            ),
                            SizedBox(height: 12),
                            Text(
                              'No destinations found',
                              style: TextStyle(
                                color: Color(0xFF998D9E),
                              ),
                            ),
                          ],
                        ),
                      ),
                    )
                  else
                    ListView.builder(
                      itemCount: destinations.length,
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      itemBuilder: (context, index) {
                        return DestinationCard(
                          destination: destinations[index],
                        );
                      },
                    ),

                  const SizedBox(height: 20),
                  const Center(
                    child: Text(
                      'Made with love for travelers ♡',
                      style: TextStyle(
                        fontSize: 11,
                        color: Color(0xFFB5A5B3),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
          bottomNavigationBar: BottomNavigationBar(
            currentIndex: provider.showFavorites ? 1 : 0,
            onTap: (index) {
              if ((index == 1) != provider.showFavorites) {
                provider.toggleFavoritePage();
              }
            },
            backgroundColor: Colors.white,
            selectedItemColor: primary,
            unselectedItemColor: const Color(0xFFB9AFBC),
            selectedLabelStyle: const TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: 11,
            ),
            unselectedLabelStyle: const TextStyle(fontSize: 11),
            items: [
              const BottomNavigationBarItem(
                icon: Icon(Icons.home_rounded),
                label: 'Home',
              ),
              BottomNavigationBarItem(
                icon: const Icon(Icons.favorite_rounded),
                label: 'Favorites (${provider.favoriteCount})',
              ),
            ],
          ),
        );
      },
    );
  }
}
