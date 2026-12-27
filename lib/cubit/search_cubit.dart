import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:plant_link/models/plant_model.dart';
import 'package:plant_link/utils/plant_repository.dart';

class SearchCubit extends Cubit<List<PlantModel>?>{
  static const int pageSize=8;
  static const int highestPrice = 2000;

  final PlantRepository repository;
  List<PlantModel> _all =[];
  bool _loaded = false;
  int _limit = pageSize;

  String query ='';
  String category ='All';
  String watering ='All';
  String sunlight='All';
  int minPrice =0;
  int maxPrice = highestPrice;
  final minController =TextEditingController();
  final maxController =TextEditingController();

  SearchCubit(this.repository) :super(null);

  @override
  Future <void> close(){
    minController.dispose();
    maxController.dispose();
    return super.close();
  }

  Future<void>loadPlants() async{
    _all = await repository.getAllPlants();
    if(isClosed) return;
    _loaded = true;
    applyFilters();
  }

  void applyFilters(){
    _limit = pageSize;
    _show();
  }

  void loadMore(){
    if(state == null || state!.length < _limit) return;
    _limit += pageSize;
    _show();
  }

  void _show(){
    if(!_loaded) return;
    final text = query.trim().toLowerCase();
    emit(_all
    .where((p) =>
    p.name.toLowerCase().contains(text) &&
    (category =='All' || p.categories.contains(category)) &&
    (watering =='All' || p.watering==watering) &&
    (sunlight =='All' || p.sunlight==sunlight) &&
    p.price >= minPrice &&
    (maxPrice == highestPrice || p.price <= maxPrice)
    )
    .take(_limit)
    .toList()
    );
  }
}