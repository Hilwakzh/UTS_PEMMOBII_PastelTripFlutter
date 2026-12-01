
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../models/destination.dart';
import '../providers/destination_provider.dart';

class DestinationCard extends StatelessWidget {
  final Destination destination;

  const DestinationCard({
    super.key,
    required this.destination,
  });

  IconData get destinationIcon {
    switch (destination.category) {
      case 'Beach':
        return Icons.beach_access;
      case 'Mountain':
        return Icons.landscape;
      case 'City':
        return Icons.location_city;
      default:
        return Icons.forest;
    }
  }

  Color get destinationColor {
    switch (destination.category) {
      case 'Beach':
        return const Color(0xFFAEDDE5);
      case 'Mountain':
        return const Color(0xFFC7D9C2);
      case 'City':
        return const Color(0xFFD8C8E8);
      default:
        return const Color(0xFFE9D4C2);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 0,
      margin: const EdgeInsets.only(bottom: 18),
      color: Colors.white,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(22),
      ),
      clipBehavior: Clip.antiAlias,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Stack(
            children: [
              Container(
                height: 175,
                width: double.infinity,
                color: destinationColor,
                child: Center(
                  child: Icon(
                    destinationIcon,
                    size: 85,
                    color: Colors.white.withValues(alpha: 0.9),
                  ),
                ),
              ),
              Positioned(
                top: 12,
                right: 12,
                child: GestureDetector(
                  onTap: () {
                    context
                        .read<DestinationProvider>()
                        .toggleFavorite(destination);
                  },
                  child: Container(
                    padding: const EdgeInsets.all(9),
                    decoration: const BoxDecoration(
                      color: Colors.white,
                      shape: BoxShape.circle,
                    ),
                    child: Icon(
                      destination.isFavorite
                          ? Icons.favorite
                          : Icons.favorite_border,
                      color: const Color(0xFFE88BAA),
                      size: 20,
                    ),
                  ),
                ),
              ),
              Positioned(
                top: 12,
                left: 12,
                child: Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 7,
                  ),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Text(
                    destination.category,
                    style: const TextStyle(
                      fontSize: 11,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF9C7894),
                    ),
                  ),
                ),
              ),
            ],
          ),
          Padding(
            padding: const EdgeInsets.all(15),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Expanded(
                      child: Text(
                        destination.name,
                        style: const TextStyle(
                          fontSize: 17,
                          fontWeight: FontWeight.bold,
                          color: Color(0xFF554B60),
                        ),
                      ),
                    ),
                    const Icon(
                      Icons.star,
                      color: Color(0xFFF2BD71),
                      size: 18,
                    ),
                    const SizedBox(width: 4),
                    Text(
                      destination.rating.toString(),
                      style: const TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 12,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 7),
                Row(
                  children: [
                    const Icon(
                      Icons.location_on_outlined,
                      size: 15,
                      color: Color(0xFFB58CA8),
                    ),
                    const SizedBox(width: 4),
                    Expanded(
                      child: Text(
                        destination.location,
                        style: const TextStyle(
                          color: Colors.grey,
                          fontSize: 12,
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                Text(
                  destination.description,
                  style: const TextStyle(
                    color: Color(0xFF918A98),
                    fontSize: 12,
                  ),
                ),
                const SizedBox(height: 12),
                Text(
                  'From ${destination.price}',
                  style: const TextStyle(
                    color: Color(0xFFB17F9F),
                    fontWeight: FontWeight.bold,
                    fontSize: 14,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
