
import 'package:material_ui/material_ui.dart';
import 'package:plant_link/utils/app_assets.dart';
import 'package:plant_link/widgets/app_colors_widget.dart';

Widget HomePageHeaderWidget(IconData icon, String tooltip){
    return IconButton(
      onPressed: (){}, 
      icon: Icon(icon, color: Colors.black,),
      style: IconButton.styleFrom(backgroundColor: Colors.white),
    );
  }

   Widget TopBarHomePage(IconData firstIcon, String firstTip, IconData secondIcon, String secondTip){
    return Container(
      color: AppColorsWidget.headerBackground,
      child: SafeArea(
        child: Padding(
          padding: .symmetric(horizontal: 16, vertical: 10),
          child: Row(
            children: [
              Image.asset(AppAssets.logo, height: 30,),
              const Spacer(),
              HomePageHeaderWidget(firstIcon, firstTip),
              const SizedBox(width: 4,),
              HomePageHeaderWidget(secondIcon, secondTip)
            ],
          ),
        )
      ),
    );
  }