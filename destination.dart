
class Destination {
  final String name;
  final String location;
  final String category;
  final String description;
  final String price;
  final double rating;
  bool isFavorite;

  Destination({
    required this.name,
    required this.location,
    required this.category,
    required this.description,
    required this.price,
    required this.rating,
    this.isFavorite = false,
  });
}
