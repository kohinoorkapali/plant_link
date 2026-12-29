import 'package:material_ui/material_ui.dart';
import 'package:plant_link/models/plant_model.dart';
import 'package:plant_link/utils/app_assets.dart';
import 'package:plant_link/widgets/app_colors_widget.dart';
import 'package:plant_link/widgets/search_bar_widget.dart';

const List<PlantModel> myPlants = [
  PlantModel(
    name: 'Syngonium',
    imagePath: AppAssets.syngonium,
    rating: 4.9,
    price: 1700,
    stock: 6,
    categories: {'Indoor'},
  ),
  PlantModel(
    name: 'Red Rose',
    imagePath: AppAssets.redRose,
    rating: 4.2,
    price: 1000,
    stock: 9,
    categories: {'Outdoor', 'Flowering'},
  ),
];

class SellerProductPage extends StatelessWidget {
  const new({super.key});

  static const categories = [
    'All',
    'Indoor',
    'Outdoor',
    'Succulent',
    'Flowering',
    'Cactus',
    'Foliage',
    'Herb',
    'Vegetable',
  ];

  Widget _chip(String label, bool selected, VoidCallback onTap) {
    return Padding(
      padding: const .only(right: 8),
      child: ChoiceChip(
        label: Text(label),
        selected: selected,
        showCheckmark: false,
        selectedColor: AppColorsWidget.primary,
        labelStyle: TextStyle(
          color: selected ? Colors.white : AppColorsWidget.textDark,
        ),
        onSelected: (_) => onTap(),
      ),
    );
  }

  Widget _plantTile(PlantModel plant) {
    return Card(
      color: Colors.white,
      margin: const .only(bottom: 12),
      child: Padding(
        padding: const .all(10),
        child: Row(
          children: [
            ClipRRect(
              borderRadius: .circular(8),
              child: Image.asset(
                plant.imagePath,
                width: 90,
                height: 100,
                fit: BoxFit.cover,
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: .start,
                children: [
                  Text(
                    plant.name,
                    style: const TextStyle(fontSize: 16, fontWeight: .bold),
                  ),
                  Text(
                    plant.categories.join(','),
                    style: const TextStyle(fontSize: 12),
                  ),
                  Text(
                    'Rs${plant.price}',
                    style: const TextStyle(
                      fontWeight: .bold,
                      color: AppColorsWidget.primary,
                    ),
                  ),
                  Row(
                    children: [
                      TextButton.icon(
                        onPressed: () {},
                        icon: const Icon(
                          Icons.edit_outlined,
                          size: 18,
                        ),
                        label: const Text('Edit'),
                      ),
                      TextButton.icon(
                        onPressed: () {},
                        style: TextButton.styleFrom(
                          foregroundColor: AppColorsWidget.error,
                        ),
                        label: const Text('Delete'),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: SizedBox.expand(
        child: Stack(
          children: [
            ListView(
              padding: const .fromLTRB(16, 16, 16, 90),
              children: [
                const Center(
                  child: Text(
                    'My Plants',
                    style: TextStyle(fontSize: 22, fontWeight: .bold),
                  ),
                ),
                const SizedBox(height: 16),
                SearchBarWidget(onChanged: (value) {}),
                const SizedBox(
                  height: 16,
                ),
                const Text('CATEGORY', style: TextStyle(fontWeight: .bold)),
                SingleChildScrollView(
                  scrollDirection: .horizontal,
                  child: Row(
                    children: [
                      for (final name in categories)
                        _chip(name, name == 'All', () {}),
                    ],
                  ),
                ),
                const SizedBox(
                  height: 8,
                ),
                const Text('AVAILABILITY', style: TextStyle(fontWeight: .bold)),
                Wrap(
                  children: [
                    _chip('Active', false, () {}),
                    _chip('Inactive', false, () {}),
                  ],
                ),
                const SizedBox(height: 16),
                for (final plant in myPlants) _plantTile(plant),
              ],
            ),
            Positioned(
              right: 16,
              bottom: 16,
              child: FloatingActionButton.extended(
                heroTag: null,
                onPressed: () {},
                backgroundColor: AppColorsWidget.primary,
                foregroundColor: Colors.white,
                icon: const Icon(Icons.add),
                label: const Text('Add Plants'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
