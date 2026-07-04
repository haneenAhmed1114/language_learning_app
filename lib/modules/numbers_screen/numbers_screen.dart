import 'package:flutter/material.dart';
import 'package:language_learning_app/models/number_model.dart';
import 'package:language_learning_app/shared/reusable_components/custom_number_category.dart';
import 'package:language_learning_app/shared/styles/app_colors.dart';
import 'package:language_learning_app/shared/styles/app_images.dart';

class NumbersScreen extends StatefulWidget {
   NumbersScreen({super.key});
 static const String routName='numbers_screen';

  @override
  State<NumbersScreen> createState() => _NumbersScreenState();
}

class _NumbersScreenState extends State<NumbersScreen> {
 final List<Number> numbers=[
   Number(image: AppImages.numberOne, jpName: 'ichi', enName: 'one',sound:'sounds/numbers/number_one_sound.mp3'),
   Number(image: AppImages.numberTwo, jpName: 'Ni', enName: 'two',sound: 'sounds/numbers/number_two_sound.mp3'),
   Number(image: AppImages.numberThree, jpName: 'San', enName: 'three',sound: 'sounds/numbers/number_three_sound.mp3'),
   Number(image: AppImages.numberFour, jpName: 'Shi', enName: 'four',sound: 'sounds/numbers/number_four_sound.mp3'),
   Number(image: AppImages.numberFive, jpName: 'Go', enName: 'five',sound: 'sounds/numbers/number_five_sound.mp3'),
   Number(image: AppImages.numberSix, jpName: 'Roku', enName: 'six',sound: 'sounds/numbers/number_six_sound.mp3'),
   Number(image: AppImages.numberSeven, jpName: 'Sebun', enName: 'seven',sound: 'sounds/numbers/number_seven_sound.mp3'),
   Number(image: AppImages.numberEight, jpName: 'hachi', enName: 'eight',sound: 'sounds/numbers/number_eight_sound.mp3'),
   Number(image: AppImages.numberNine, jpName: 'Kyu', enName: 'nine',sound: 'sounds/numbers/number_nine_sound.mp3'),
   Number(image: AppImages.numberTen, jpName: 'Ju', enName: 'ten',sound: 'sounds/numbers/number_ten_sound.mp3'),
 ];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading:IconButton(onPressed: () {
          Navigator.of(context).pop();
        }, icon: Icon(Icons.arrow_back)),
        title: Text('Numbers'),
      ),
      body: ListView.builder(itemBuilder: (context, index) {
        return CustomNumberCategory(number: numbers[index],color: AppColors.orangeColor,);
      },
      itemCount: numbers.length,
      ),
    );
  }


}
