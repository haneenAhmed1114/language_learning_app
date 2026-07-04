import 'package:audioplayers/audioplayers.dart';
import 'package:flutter/material.dart';
import 'package:language_learning_app/models/number_model.dart';
import 'package:language_learning_app/shared/styles/app_colors.dart';

class CustomNumberCategory extends StatelessWidget {
   CustomNumberCategory({super.key,required this.number,required this.color});

  Number number ;
   final AudioPlayer player = AudioPlayer();

  final Color color;
   @override
  Widget build(BuildContext context) {
    return Container(
      height: 60,
      decoration: BoxDecoration(
        color: color,
      ),
      child: Row(
        children: [
       Container(
         color: AppColors.numberImageColor,
           child: Image(image: AssetImage(number.image),
           ),
       ),
          Padding(
            padding: const EdgeInsets.only(left: 16.0),
            child: Column(
              children: [
                Text(number.jpName,style: Theme.of(context).textTheme.bodyMedium,),
                Text(number.enName,style: Theme.of(context).textTheme.bodyMedium,),
              ],
            ),
          ),
          Spacer(flex: 1,),
          Padding(
            padding: const EdgeInsets.only(right: 15.0),
            child: IconButton(
              onPressed: ()async {
                playSound();
              },
                icon:Icon(Icons.play_arrow_rounded,color: Colors.white,)),
          ),
        ],
      ),
    );
  }

   Future<void> playSound()async
   {
     await player.play(AssetSource(number.sound));
   }
}
