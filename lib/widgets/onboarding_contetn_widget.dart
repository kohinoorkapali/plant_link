import 'package:flutter/material.dart';
import 'package:plant_link/models/onboarding_model.dart';
import 'package:plant_link/widgets/app_colors_widget.dart';

class OnboardingContetnWidget extends StatelessWidget {
  final OnboardingModel item;
  
  const OnboardingContetnWidget({
    super.key,
    required this.item,
    });

    Widget _imagePlaceholder(){
      return Container(
        decoration: BoxDecoration(
          color: AppColorsWidget.primary,
          borderRadius: BorderRadius.circular(20)
        ),
        child: Center(
          child: Column(
            mainAxisSize: .min,
            children: [
              Icon(
                Icons.image_outlined,
                size: 48,
                color: AppColorsWidget.primary,
              ),
              SizedBox(height: 9,),
              Text(
                'Couldnotload: \n ${item.imagePath}'
              )
            ],
          ),
        ),
      );
    }

  @override
  Widget build(BuildContext context) {
    final screenSize = MediaQuery.of(context).size;
    final double side = (screenSize.width -48)< (screenSize.height*0.4)
      ?(screenSize.width-48)
      :(screenSize.height *0.4);

    return SingleChildScrollView(
      padding: .symmetric(horizontal: 24),
      child: Column(
        children: [
          ClipRRect(
            borderRadius: .circular(20),
            child: SizedBox(
              height: side,
              width: side,
              child: Image.asset(
                item.imagePath,
                fit: BoxFit.cover,
                errorBuilder: (context, error, stackTrace) => _imagePlaceholder(),
              ),
            ),
          ),
          SizedBox(height: 32,),
          Text(
            item.title,
            textAlign: .center,
            style: TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.w700,
              color: AppColorsWidget.textDark,
            ),
          ),
          SizedBox(height: 12,),
          Text(
            item.description,
            textAlign: .center,
            style: TextStyle(
              fontSize: 15,
              height:1.5,
              color: AppColorsWidget.textMuted
            ),
          )
        ],
      ),
    );
  }
}