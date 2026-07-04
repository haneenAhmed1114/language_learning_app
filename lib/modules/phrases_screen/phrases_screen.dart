import 'package:flutter/material.dart';
import 'package:language_learning_app/shared/reusable_components/custom_phrases_category.dart';
import 'package:language_learning_app/shared/styles/app_colors.dart';
import '../../models/phrases_model.dart';

class PhrasesScreen extends StatefulWidget {
  PhrasesScreen({super.key});
  static const String routName='phrases_screen';

  @override
  State<PhrasesScreen> createState() => _PhrasesScreenState();
}

class _PhrasesScreenState extends State<PhrasesScreen> {

  List<PhraseModel> phrases = [
    PhraseModel(
      sound: 'sounds/phrases/dont_forget_to_subscribe.wav',
      jpName: 'Kōdoku suru koto o wasurenaide kudasai',
      enName: "Don't forget to subscribe",
    ),
    PhraseModel(
      sound: 'sounds/phrases/i_love_programming.wav',
      jpName: 'Watashi wa puroguramingu ga daisukidesu',
      enName: 'I love programming',
    ),
    PhraseModel(
      sound: 'sounds/phrases/programming_is_easy.wav',
      jpName: 'Puroguramingu wa kantandesu',
      enName: 'Programming is easy',
    ),
    PhraseModel(
      sound: 'sounds/phrases/where_are_you_going.wav',
      jpName: 'Doko ni iku no',
      enName: 'Where are you going?',
    ),
    PhraseModel(
      sound: 'sounds/phrases/what_is_your_name.wav',
      jpName: 'Namae wa nandesu ka',
      enName: 'What is your name?',
    ),
    PhraseModel(
      sound: 'sounds/phrases/i_love_anime.wav',
      jpName: 'Watashi wa anime ga daisukidesu',
      enName: 'I love anime',
    ),
    PhraseModel(
      sound: 'sounds/phrases/how_are_you_feeling.wav',
      jpName: 'Go kibun wa ikagadesu ka',
      enName: 'How are you feeling?',
    ),
    PhraseModel(
      sound: 'sounds/phrases/are_you_coming.wav',
      jpName: 'Kimasu ka',
      enName: 'Are you coming?',
    ),
    PhraseModel(
      sound: 'sounds/phrases/yes_im_coming.wav',
      jpName: 'Hai, ikimasu',
      enName: "Yes, I'm coming",
    ),
  ];  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading:IconButton(onPressed: () {
          Navigator.of(context).pop();
        }, icon: Icon(Icons.arrow_back)),
        title: Text('Phrases'),
      ),
      body: ListView.builder(itemBuilder: (context, index) {
        return PhraseItem(phrase: phrases[index], color: AppColors.bebeBlueColor);
      },
        itemCount: phrases.length,
      ),
    );
  }


}
