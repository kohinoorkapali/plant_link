import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:plant_link/cubit/home_state.dart';
import 'package:plant_link/models/plant_model.dart';
import 'package:plant_link/utils/plant_repository.dart';

class HomeCubit extends Cubit<HomeState>{
  final PlantRepository repository;
  List<PlantModel> _recentlyViewed =[];
  List<PlantModel> _popular =[];
  String _query ='';
  HomeCubit(this.repository) : super (const HomeState(isLoading: true));

  Future<void> loadPlants() async{
    emit(const HomeState(isLoading: true));
    try{
      _recentlyViewed= await repository.getRecentlyViewd();
      _popular= await repository.getPopular();
      if(isClosed) return;
      _showResults();
    }catch(_){
      if(isClosed)return;
      emit(const HomeState(error: 'Could not load'));
    }
  }

  void search(String query){
    _query = query.trim().toLowerCase();
    if(!state.isLoading && state.error ==null) _showResults();
  }

  void _showResults(){
    List<PlantModel> filter(List<PlantModel> plants) => plants
    .where((plant) => plant.name.toLowerCase().contains(_query))
    .toList();

    emit(HomeState(
      recentlyViewd: filter(_recentlyViewed),
      popular: filter(_popular),
    )
    );
  }
}