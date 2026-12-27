import 'package:plant_link/models/plant_model.dart';
import 'package:plant_link/utils/app_assets.dart';

abstract class PlantRepository {
  Future<List<PlantModel>> getRecentlyViewd();
  Future<List<PlantModel>> getPopular();
}

class DummyPantRepository implements PlantRepository{
  @override
  Future<List<PlantModel>> getRecentlyViewd() async=> const[
    PlantModel(name: 'Syngonium', imagePath: AppAssets.syngonium, rating: 4.9, price: 460, stock: 9),
    PlantModel(name: 'Syngonium', imagePath: AppAssets.begambeli, rating: 4.9, price: 460, stock: 9)
  ];

  @override
  Future<List<PlantModel>> getPopular() async=> const[
    PlantModel(name: 'Syngonium', imagePath: AppAssets.syngonium, rating: 4.9, price: 460, stock: 9),
    PlantModel(name: 'Syngonium', imagePath: AppAssets.begambeli, rating: 4.9, price: 460, stock: 9)
  ];
} 