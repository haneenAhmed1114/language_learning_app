import 'package:flutter/material.dart';
import 'package:language_learning_app/modules/colors_screen/colors_screen.dart';
import 'package:language_learning_app/modules/family_members_screen/family_members_screen.dart';
import 'package:language_learning_app/modules/numbers_screen/numbers_screen.dart';
import 'package:language_learning_app/modules/phrases_screen/phrases_screen.dart';
import 'package:language_learning_app/shared/styles/app_colors.dart';
import '../../shared/reusable_components/custom_category_container.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});
 static const String routeName='home_screen';
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          'Toku',
        ),
      ),
      body: Column(
        children: [
         CustomCategoryContainer(containerColor: AppColors.orangeColor, text: 'Numbers',onTap: () {
            Navigator.of(context).pushNamed(NumbersScreen.routName);
         },),
          CustomCategoryContainer(containerColor: AppColors.greenColor, text: 'Family Members',onTap: () {
            Navigator.of(context).pushNamed(FamilyMembersScreen.routName);
          },),
          CustomCategoryContainer(containerColor: AppColors.purpleColor, text: 'Colors',onTap: () {
             Navigator.of(context).pushNamed(ColorsPage.routeName);
          },),
          CustomCategoryContainer(containerColor: AppColors.bebeBlueColor, text: 'Phrases',onTap: () {
        Navigator.of(context).pushNamed(PhrasesScreen.routName);
          },),
        ],
      ),
    );
  }
}
