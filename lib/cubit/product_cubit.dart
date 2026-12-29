import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:plant_link/models/plant_model.dart';

class ProductCubit extends Cubit<List<PlantModel>> {
  ProductCubit(List<PlantModel> plants)
    : _all = [...plants],
      super([...plants]);

  final List<PlantModel> _all;

  String query = '';
  String category = 'All';
  bool? active; // null =show both
  String sort = 'Recently added';

  //Call adter changing any filter
  void apply() {
    final list = _all
        .where(
          (p) =>
              p.name.toLowerCase().contains(query.toLowerCase()) &&
              (category == 'All' || p.categories.contains(category)) &&
              (active == null || p.isActive == active),
        )
        .toList();
    if (sort == 'Price:low') list.sort((a, b) => a.price.compareTo(b.price));
    if (sort == 'Price:high') list.sort((a, b) => b.price.compareTo(a.price));

    emit(list);
  }

  void delete(PlantModel plant) {
    _all.remove(plant);
    apply();
  }
}
