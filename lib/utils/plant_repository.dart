import 'package:plant_link/models/plant_model.dart';
import 'package:plant_link/utils/app_assets.dart';

abstract class PlantRepository {
  Future<List<PlantModel>> getRecentlyViewd();
  Future<List<PlantModel>> getPopular();
  Future<List<PlantModel>> getAllPlants();
}

class DummyPantRepository implements PlantRepository{
  @override
  Future<List<PlantModel>> getRecentlyViewd() async=> (await getAllPlants()).sublist(0,2);

  @override
  Future<List<PlantModel>> getPopular() async=> (await getAllPlants()).sublist(2, 4);

  @override
  Future<List<PlantModel>> getAllPlants() async=> const[
    PlantModel(name: 'Syngonium', imagePath: AppAssets.syngonium, rating: 4.9, price: 460, stock: 9, categories: {'Indoor', 'Foliage'}, watering: 'Medium', sunlight: 'Partial'),
    PlantModel(name: 'Begambeli', imagePath: AppAssets.begambeli, rating: 4.9, price: 460, stock: 9, categories: {'Outdoor', 'Flowering'}, watering: 'Medium', sunlight: 'Full'),
    PlantModel(name: 'Kalanchoe', imagePath: AppAssets.kalanchoe, rating: 4.9, price: 460, stock: 9, categories: {'Indoor', 'Flowering', 'Succelent'}, watering: 'High', sunlight: 'Low'),
    PlantModel(name: 'Red Rose', imagePath: AppAssets.redRose, rating: 4.9, price: 460, stock: 9, categories: {'Outdoor', 'Flowering'}, watering: 'Medium', sunlight: 'Full'),   
    PlantModel(name: 'Syngonium', imagePath: AppAssets.syngonium, rating: 4.9, price: 460, stock: 9, categories: {'Indoor', 'Foliage'}, watering: 'Medium', sunlight: 'Partial'),
    PlantModel(name: 'Begambeli', imagePath: AppAssets.begambeli, rating: 4.9, price: 460, stock: 9, categories: {'Outdoor', 'Flowering'}, watering: 'Medium', sunlight: 'Full'),
    PlantModel(name: 'Kalanchoe', imagePath: AppAssets.kalanchoe, rating: 4.9, price: 460, stock: 9, categories: {'Indoor', 'Flowering', 'Succelent'}, watering: 'High', sunlight: 'Low'),
    PlantModel(name: 'Red Rose', imagePath: AppAssets.redRose, rating: 4.9, price: 460, stock: 9, categories: {'Outdoor', 'Flowering'}, watering: 'Medium', sunlight: 'Full'),
  ];
} 