import 'package:flutter/material.dart';
import 'package:language_learning_app/models/family_member_model.dart';
import 'package:language_learning_app/shared/reusable_components/custom_family_category.dart';
import 'package:language_learning_app/shared/styles/app_colors.dart';
import 'package:language_learning_app/shared/styles/app_images.dart';

class FamilyMembersScreen extends StatefulWidget {
  FamilyMembersScreen({super.key});
  static const String routName='family_memebrs_screen';

  @override
  State<FamilyMembersScreen> createState() => _FamilyMembersScreenState();
}

class _FamilyMembersScreenState extends State<FamilyMembersScreen> {
  List<FamilyMemberModel> familyMembers = [
    FamilyMemberModel(
      sound: 'sounds/family_members/father.wav',
      jpName: 'Chichi',
      enName: 'Father',
      image: AppImages.familyFather,
    ),
    FamilyMemberModel(
      sound: 'sounds/family_members/mother.wav',
      jpName: 'Haha',
      enName: 'Mother',
      image: AppImages.familyMother,
    ),
    FamilyMemberModel(
      sound: 'sounds/family_members/son.wav',
      jpName: 'Musuko',
      enName: 'Son',
      image: AppImages.familySon,
    ),
    FamilyMemberModel(
      sound: 'sounds/family_members/daughter.wav',
      jpName: 'Musume',
      enName: 'Daughter',
      image: AppImages.familyDaughter,
    ),
    FamilyMemberModel(
      sound: 'sounds/family_members/grand father.wav',
      jpName: 'Ojisan',
      enName: 'Grandfather',
      image: AppImages.familyGrandfather,
    ),
    FamilyMemberModel(
      sound: 'sounds/family_members/grand mother.wav',
      jpName: 'Sobo',
      enName: 'Grandmother',
      image: AppImages.familyGrandmother,
    ),
    FamilyMemberModel(
      sound: 'sounds/family_members/older bother.wav',
      jpName: 'Ani',
      enName: 'Older Brother',
      image: AppImages.familyOlderBrother,
    ),
    FamilyMemberModel(
      sound: 'sounds/family_members/older sister.wav',
      jpName: 'Ane',
      enName: 'Older Sister',
      image: AppImages.familyOlderSister,
    ),
    FamilyMemberModel(
      sound: 'sounds/family_members/younger brohter.wav',
      jpName: 'Otōto',
      enName: 'Younger Brother',
      image: AppImages.familyYoungerBrother,
    ),
    FamilyMemberModel(
      sound: 'sounds/family_members/younger sister.wav',
      jpName: 'Imōto',
      enName: 'Younger Sister',
      image: AppImages.familyYoungerSister,
    ),
  ];  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading:IconButton(onPressed: () {
          Navigator.of(context).pop();
        }, icon: Icon(Icons.arrow_back)),
        title: Text('Family Members'),
      ),
      body: Expanded(
        child: ListView.builder(itemBuilder: (context, index) {
          return CustomFamilyCategory(color: AppColors.greenColor, familyMemberModel: familyMembers[index]);
        },
          itemCount: familyMembers.length,
        ),
      ),
    );
  }


}
