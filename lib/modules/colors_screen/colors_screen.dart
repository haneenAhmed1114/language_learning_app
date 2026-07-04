import 'package:flutter/material.dart';
import 'package:language_learning_app/models/color_model.dart';
import 'package:language_learning_app/shared/reusable_components/custom_color_category.dart';
import 'package:language_learning_app/shared/styles/app_colors.dart';
import 'package:language_learning_app/shared/styles/app_images.dart';

class ColorsPage extends StatelessWidget {
   ColorsPage({Key? key}) : super(key: key);

   static const String routeName='color_screen';
  final List<ColorModel> colors =  [
    ColorModel(
      sound: 'sounds/colors/black.wav',
      jpName: 'Burakku',
      enName: 'black',
      image: AppImages.blackImage,
    ),
    ColorModel(
      sound: 'sounds/colors/brown.wav',
      jpName: 'Chairo',
      enName: 'brown',
      image: AppImages.brownImage,
    ),
    ColorModel(
      sound: 'sounds/colors/dusty yellow.wav',
      jpName: 'Hokori ppoi kiiro',
      enName: 'dusty yellow',
      image: AppImages.yellowImage,
    ),
    ColorModel(
      sound: 'sounds/colors/gray.wav',
      jpName: 'Gurē',
      enName: 'gray',
      image: AppImages.grayImage,
    ),
    ColorModel(
      sound: 'sounds/colors/green.wav',
      jpName: 'Midori',
      enName: 'green',
      image: AppImages.greenImage,
    ),
    ColorModel(
      sound: 'sounds/colors/red.wav',
      jpName: 'Aka',
      enName: 'red',
      image: AppImages.redImage,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Colors'),
      ),
      body: Expanded(
        child: ListView.builder(
          itemCount: colors.length,
          itemBuilder: (context, index) {
            return CustomColorCategory(
             color: AppColors.purpleColor,
              colorModel: colors[index],
            );
          },
        ),
      ),
    );
  }
}