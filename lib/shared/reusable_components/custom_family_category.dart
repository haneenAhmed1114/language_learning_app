import 'package:audioplayers/audioplayers.dart';
import 'package:flutter/material.dart';
import 'package:language_learning_app/models/family_member_model.dart';
import 'package:language_learning_app/shared/styles/app_colors.dart';

class CustomFamilyCategory extends StatelessWidget {
   CustomFamilyCategory({super.key,required this.color,required this.familyMemberModel});

  final Color color;
  FamilyMemberModel familyMemberModel;
   final AudioPlayer player = AudioPlayer();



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
            color: AppColors.greenColor,
            child: Image(image: AssetImage(familyMemberModel.image),
            ),
          ),
          Padding(
            padding: const EdgeInsets.only(left: 16.0),
            child: Column(
              children: [
                Text(familyMemberModel.jpName,style: Theme.of(context).textTheme.bodyMedium,),
                Text(familyMemberModel.enName,style: Theme.of(context).textTheme.bodyMedium,),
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
     await player.play(AssetSource(familyMemberModel.sound));
   }
}
