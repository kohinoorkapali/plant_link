
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';
import 'package:plant_link/cubit/search_cubit.dart';
import 'package:plant_link/models/plant_model.dart';
import 'package:plant_link/utils/plant_repository.dart';
import 'package:plant_link/widgets/app_colors_widget.dart';
import 'package:plant_link/widgets/plant_card_widget.dart';
import 'package:plant_link/widgets/search_bar_widget.dart';

class SearchPage extends StatelessWidget {
  const new({super.key});

  static const categories =[
    'All', 'Indoor', 'Outdoor', 'Succulent', 'Flowering',
    'Cactus', 'Foliage', 'Herb', 'Vegetable',
  ];

  Widget _dropdown(String label, String selected, List<String> options, ValueChanged<String> onSelected){
    return PopupMenuButton<String>(
      onSelected: onSelected,
      itemBuilder: (_)=> [
        for(final option in ['All', ...options])
        PopupMenuItem(value: option, child: Text(option))
      ],
      child: Chip(
        label: Row(
          mainAxisSize: .min,
          children: [
            Text(selected =='All'? label :selected),
            const Icon(Icons.keyboard_arrow_down, size: 18,)
          ],
        )),
      );
  }

  Widget _priceField(String label, TextEditingController controller){
    return Expanded(child: TextField(
      controller: controller,
      keyboardType: .number,
      decoration: InputDecoration(labelText: label, prefixText: 'Rs.', border: OutlineInputBorder()),
    ));
  }

  void  _openPrice(BuildContext context){
    const top = SearchCubit.highestPrice;
    final cubit = context.read<SearchCubit>();
    cubit.minController.text='${cubit.minPrice}';
    cubit.maxController.text='${cubit.maxPrice}';

    showModalBottomSheet(
      context: context, 
      isScrollControlled: true,
      builder: (sheetContext) => Padding(
        padding: .fromLTRB(20, 20, 20, MediaQuery.viewInsetsOf(sheetContext).bottom +20),
      child: ListenableBuilder(
        listenable: .merge([cubit.minController, cubit.maxController]), 
        builder: (_,_){
          final min = (int.tryParse(cubit.minController.text)??0).clamp(0, top);
          final max = (int.tryParse(cubit.maxController.text)?? top).clamp(min, top);

          return Column(
            mainAxisSize: .min,
            children: [
              Row(
                children: [
                  _priceField('Min', cubit.minController),
              SizedBox(width: 12),
              _priceField('max', cubit.maxController),
                ],
              ),
              RangeSlider(
                values: RangeValues(min.toDouble(), max.toDouble()),
                max: top.toDouble(),
                divisions: top ~/10,
                onChanged: (value){
                  cubit.minController.text ='${value.start.round()}';
                  cubit.maxController.text ='${value.end.round()}';
                },
              ),
              FilledButton(
                onPressed: (){
                  cubit.minPrice = min;
                  cubit.maxPrice = max;
                  cubit.applyFilters();
                  Navigator.pop(sheetContext);
                }, 
                child: Text('Apply'))
            ],
          );
          
        }
      ),
      )
    );
  }


  @override
  Widget build(BuildContext context) {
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
                SingleChildScrollView(
                  scrollDirection: .horizontal,
                  padding: .symmetric(horizontal: 16),
                  child: Row(
                    children: [
                      for(final name in categories)
                      Padding(
                        padding: .only(right: 8),
                        child: ChoiceChip(
                          label: Text(name), 
                          selected: cubit.category ==name,
                          showCheckmark: false,
                          selectedColor: AppColorsWidget.primary,
                          labelStyle: TextStyle(
                            color: cubit.category ==name 
                            ? Colors.white 
                            : AppColorsWidget.textDark
                          ),
                          onSelected: (_){
                            cubit.category =name;
                            cubit.applyFilters();
                          },
                        ),
                      )
                    ],
                  ),
                ),
                SingleChildScrollView(
                  scrollDirection: .horizontal,
                  padding: .fromLTRB(16, 4, 16, 8),
                  child: Row(
                    children: [
                      ActionChip(label: Text(cubit.minPrice>0 || cubit.maxPrice <SearchCubit.highestPrice
                      ? 'Rs. ${cubit.minPrice} -${cubit.maxPrice}'
                      :'Price'),
                      onPressed: () => _openPrice(context),
                      ),
                      const SizedBox(width:8),
                      _dropdown('Watering', cubit.watering, ['Low', 'Medium', 'High'], (value){
                        cubit.watering = value;
                        cubit.applyFilters();
                      }),
                      _dropdown('Sunlight', cubit.sunlight, ['Low', 'Partial', 'High'], (value){
                        cubit.sunlight = value;
                        cubit.applyFilters();
                      })
                    ],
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