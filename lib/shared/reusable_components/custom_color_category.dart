import 'package:audioplayers/audioplayers.dart';
import 'package:flutter/material.dart';
import 'package:language_learning_app/models/color_model.dart';
import 'package:language_learning_app/shared/styles/app_colors.dart';


class CustomColorCategory extends StatelessWidget {

  CustomColorCategory({required this.colorModel,required this.color});

   ColorModel colorModel;
   Color color;

  final AudioPlayer player = AudioPlayer();

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: color,
      ),
      child: Row(
        children: [
          Container(
            color: AppColors.purpleColor,
            child: Image(image: AssetImage(colorModel.image),
            ),
          ),
          Padding(
            padding: const EdgeInsets.only(left: 16.0),
            child: Column(
              children: [
                Text(colorModel.jpName,style: Theme.of(context).textTheme.bodyMedium,),
                Text(colorModel.enName,style: Theme.of(context).textTheme.bodyMedium,),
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
    await player.play(AssetSource(colorModel.sound));
  }
}