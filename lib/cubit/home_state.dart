import 'package:plant_link/models/plant_model.dart';

class HomeState {
  final bool isLoading;
  final String? error;
  final List<PlantModel> recentlyViewd;
  final List<PlantModel> popular;

  const HomeState({
    this.isLoading=false,
    this.error,
    this.recentlyViewd= const [],
    this.popular = const[]
  });
}