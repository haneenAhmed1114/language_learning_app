import 'package:flutter/material.dart';
import 'package:language_learning_app/modules/family_members_screen/family_members_screen.dart';
import 'package:language_learning_app/modules/numbers_screen/numbers_screen.dart';
import 'package:language_learning_app/modules/phrases_screen/phrases_screen.dart';
import 'package:language_learning_app/shared/styles/app_theme.dart';

import 'modules/colors_screen/colors_screen.dart';
import 'modules/home_screen/home_screen.dart';

void main()
{
  runApp(MyApp());
}

class MyApp extends StatelessWidget
{
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      initialRoute: HomeScreen.routeName,
      routes: {
        HomeScreen.routeName:(context)=>HomeScreen(),
        NumbersScreen.routName:(context)=>NumbersScreen(),
        FamilyMembersScreen.routName:(context)=>FamilyMembersScreen(),
        PhrasesScreen.routName:(context)=>PhrasesScreen(),
        ColorsPage.routeName:(context)=>ColorsPage(),
      },
      theme: AppTheme.lightTheme,
      themeMode: ThemeMode.light,
    );
  }
}