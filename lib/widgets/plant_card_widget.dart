import 'package:flutter/widgets.dart';
import 'package:material_ui/material_ui.dart';
import 'package:plant_link/models/plant_model.dart';
import 'package:plant_link/widgets/app_colors_widget.dart';

class PlantCardWidget extends StatelessWidget {
  final PlantModel plant;
  const PlantCardWidget({
    super.key,
    required this.plant
    });

  Widget _plantImage(){
    Widget fallback(BuildContext context, Object error, StackTrace? stack) =>
    const Center(child: Icon(Icons.local_florist_outlined));

    if (plant.imagePath.startsWith('http')){
      return Image.network(
        plant.imagePath, 
        width: double.infinity, 
        fit: BoxFit.cover, 
        errorBuilder: fallback,);
    }
    return Image.asset(
        plant.imagePath, 
        width: double.infinity, 
        fit: BoxFit.cover, 
        errorBuilder: fallback,);
    
  }

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: .zero,
      color: Colors.white,
      elevation: 3,
      clipBehavior: .antiAlias,
      shape: RoundedRectangleBorder(
        borderRadius: .circular(16)
      ),
      child: Column(
        crossAxisAlignment: .start,
        children: [
          AspectRatio(
            aspectRatio: 1.16,
            child: _plantImage(),
          ),
          Padding(
            padding: .fromLTRB(10, 6, 10, 12),
            child: Column(
              crossAxisAlignment: .start,
              children: [
                Row(
                  children: [
                    const Icon(Icons.star, size: 14, color: AppColorsWidget.star,),
                    SizedBox(width: 4,),
                    Text('${plant.rating}',
                    style:const TextStyle(
                      fontSize: 12, fontWeight: .w700, color: AppColorsWidget.star
                    )
                    ),
                  ],
                ),
                SizedBox(height: 4,),
                Text(
                  plant.name,
                  maxLines: 1,
                  overflow: .ellipsis,
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: .w700
                  ),
                ),
                SizedBox(height: 4,),
                Row(
                  children: [
                    Expanded(
                      child: Text(
                        'Rs. ${plant.price}',
                        style: TextStyle(fontSize: 14, fontWeight: .w700, color: AppColorsWidget.primary),
                      )
                    ),
                    Text(
                      '${plant.stock} left',
                      style: TextStyle(fontSize: 12, color: AppColorsWidget.textMuted),
                    )
                  ],
                )
              ],
            ),
          )
        ],
      ),
    );
  }
}