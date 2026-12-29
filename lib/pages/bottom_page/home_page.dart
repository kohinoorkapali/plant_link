import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';
import 'package:plant_link/cubit/home_cubit.dart';
import 'package:plant_link/cubit/home_state.dart';
import 'package:plant_link/utils/plant_repository.dart';
import 'package:plant_link/widgets/home_page_header_widget.dart';
import 'package:plant_link/widgets/plant_section_widget.dart';
import 'package:plant_link/widgets/search_bar_widget.dart';

class HomePage extends StatelessWidget {
  const new({super.key});

  // Widget _headerbutton(IconData icon, String tooltip){
  //   return IconButton(
  //     onPressed: (){},
  //     icon: Icon(icon, color: Colors.black,),
  //     style: IconButton.styleFrom(backgroundColor: Colors.white),
  //   );
  // }

  // Widget _header(){
  //   return Container(
  //     color: AppColorsWidget.headerBackground,
  //     child: SafeArea(
  //       child: Padding(
  //         padding: .symmetric(horizontal: 16, vertical: 10),
  //         child: Row(
  //           children: [
  //             Image.asset(AppAssets.logo, height: 30,),
  //             const Spacer(),
  //             HomePageHeaderWidget(Icons.favorite_border, 'Favourites'),
  //             const SizedBox(width: 4,),
  //             HomePageHeaderWidget(Icons.shopping_bag_outlined, 'Cart')
  //           ],
  //         ),
  //       )
  //     ),
  //   );
  // }

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => HomeCubit(DummyPantRepository())..loadPlants(),
      child: Column(
        children: [
          TopBarHomePage(
            Icons.favorite_border,
            'Favourites',
            Icons.shopping_bag_outlined,
            'Cart',
          ),
          Expanded(
            child: ListView(
              padding: const .fromLTRB(16, 28, 16, 20),
              children: [
                Builder(
                  builder: (context) => SearchBarWidget(
                    onChanged: context.read<HomeCubit>().search,
                  ),
                ),
                const SizedBox(
                  height: 24,
                ),
                BlocBuilder<HomeCubit, HomeState>(
                  builder: (context, state) {
                    if (state.isLoading) {
                      return const Center(
                        child: CircularProgressIndicator(),
                      );
                    }
                    if (state.error != null) {
                      return Center(
                        child: TextButton(
                          onPressed: context.read<HomeCubit>().loadPlants,
                          child: Text('${state.error} Tap to retry'),
                        ),
                      );
                    }
                    if (state.recentlyViewd.isEmpty && state.popular.isEmpty) {
                      return const Center(
                        child: Text('No plants found'),
                      );
                    }
                    return Column(
                      children: [
                        if (state.recentlyViewd.isNotEmpty)
                          PlantSectionWidget(
                            title: 'Recently Viewed',
                            plants: state.recentlyViewd,
                          ),
                        const SizedBox(
                          height: 20,
                        ),
                        if (state.popular.isNotEmpty)
                          PlantSectionWidget(
                            title: 'Popular Plants',
                            plants: state.popular,
                          ),
                      ],
                    );
                  },
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
