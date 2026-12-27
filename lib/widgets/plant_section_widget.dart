import 'package:flutter/widgets.dart';
import 'package:material_ui/material_ui.dart';
import 'package:plant_link/models/plant_model.dart';
import 'package:plant_link/widgets/app_colors_widget.dart';
import 'package:plant_link/widgets/plant_card_widget.dart';

class PlantSectionWidget extends StatelessWidget {
  final String title;
  final List<PlantModel> plants;

  const PlantSectionWidget({
    super.key,
    required this.title,
    required this.plants,
    });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Row(
          children: [Expanded(child: Text(
            title,
            style: TextStyle(fontSize:19 , fontWeight: .w800, color: AppColorsWidget.textDark),
          ),
          ),
          TextButton(
            onPressed: (){}, 
            child: Text('See All'),
          )
          ],
        ),
        SizedBox(height:8),
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            for (int i=0; i<2; i++)...[
              if(i==1) const SizedBox(
                width: 18,
              ),
              Expanded(child: i<plants.length? PlantCardWidget(plant: plants[i]): SizedBox())
            ]
          ],
        )
      ],
    );
  }
}