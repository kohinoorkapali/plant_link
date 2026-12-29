class PlantModel {
  final String name;
  final String imagePath;
  final double rating;
  final int price;
  final int stock;
  final Set<String> categories;
  final String watering;
  final String sunlight;
  final bool isActive;

  const PlantModel({
    required this.name,
    required this.imagePath,
    required this.rating,
    required this.price,
    required this.stock,
    this.categories = const {},
    this.watering = '',
    this.sunlight = '',
    this.isActive=true,
  });
}
