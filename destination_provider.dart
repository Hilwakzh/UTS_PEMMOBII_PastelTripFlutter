
import 'package:flutter/material.dart';

import '../data/dummy_destinations.dart';
import '../models/destination.dart';

class DestinationProvider extends ChangeNotifier {
  final List<Destination> _destinations = dummyDestinations;

  String _searchQuery = '';
  String _selectedCategory = 'All';
  bool _showFavorites = false;

  String get selectedCategory => _selectedCategory;
  bool get showFavorites => _showFavorites;

  int get favoriteCount {
    return _destinations.where((item) => item.isFavorite).length;
  }

  List<Destination> get filteredDestinations {
    List<Destination> result = List.from(_destinations);

    if (_showFavorites) {
      result = result.where((item) => item.isFavorite).toList();
    }

    if (_selectedCategory != 'All') {
      result = result
          .where((item) => item.category == _selectedCategory)
          .toList();
    }

    if (_searchQuery.isNotEmpty) {
      result = result.where((item) {
        return item.name.toLowerCase().contains(_searchQuery) ||
            item.location.toLowerCase().contains(_searchQuery);
      }).toList();
    }

    return result;
  }

  void searchDestination(String value) {
    _searchQuery = value.toLowerCase().trim();
    notifyListeners();
  }

  void selectCategory(String category) {
    _selectedCategory = category;
    notifyListeners();
  }

  void toggleFavorite(Destination destination) {
    destination.isFavorite = !destination.isFavorite;
    notifyListeners();
  }

  void toggleFavoritePage() {
    _showFavorites = !_showFavorites;
    notifyListeners();
  }
}
