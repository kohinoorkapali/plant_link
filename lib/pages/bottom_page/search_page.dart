import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';
import 'package:plant_link/cubit/search_cubit.dart';
import 'package:plant_link/models/plant_model.dart';
import 'package:plant_link/utils/plant_repository.dart';
import 'package:plant_link/widgets/plant_card_widget.dart';
import 'package:plant_link/widgets/search_bar_widget.dart';

class SearchPage extends StatelessWidget {
  const new({super.key});


  @override
  Widget build(BuildContext context) {
    // final cubit = SearchCubit(DummyPantRepository());

    // @override
    // void initState(){
    //   super.initState();
    //   cubit.loadPlants();
    // }

    // @override
    // void dispose(){
    //   cubit.close();
    //   super.dispose();
    // }
    return BlocProvider(
      create: (_) => SearchCubit(DummyPantRepository())..loadPlants(),
      child: SafeArea(
        child: BlocBuilder<SearchCubit, List<PlantModel>?>(
          builder: (context, plants) {
            final cubit = context.read<SearchCubit>();
            return Column(
              children: [
                Padding(
                  padding: .all(16),
                  child: SearchBarWidget(
                    onChanged: (value){
                      cubit.query = value;
                      cubit.applyFilters();
                    }
                  ),
                ),
                Expanded(child: _plantList(cubit, plants)),
              ],
            );
          },
        ),
      ),
    );
  }

  Widget _plantList(SearchCubit cubit, List<PlantModel>? plants) {
    if (plants ==null) return const Center(child : CircularProgressIndicator());
    if(plants.isEmpty) return const Center(child: Text('No plants found'),);

    return NotificationListener<ScrollNotification>(
      onNotification: (notification) {
        if (notification.metrics.extentAfter< 300) cubit.loadMore();
        return false;
      },
      child: ListView.builder(
        padding:  .fromLTRB(16, 8, 16, 20),
        itemCount: (plants.length +1) ~/2,
        itemBuilder: (context, row) {
          final first = row *2;
          return Padding(
            padding: .only(bottom: 18),
            child: Row(
              crossAxisAlignment: .start,
              children: [
                Expanded(child: PlantCardWidget(plant: plants[first])),
                const SizedBox(width:18),
                Expanded(
                  child: first +1 < plants.length
                  ? PlantCardWidget(plant: plants[first +1])
                  :SizedBox(),
                ),
              ],
            ),
          );
        },
      )
    );
  }
}