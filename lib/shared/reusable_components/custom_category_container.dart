import 'package:flutter/material.dart';

class CustomCategoryContainer extends StatelessWidget {
   CustomCategoryContainer({super.key,required this.containerColor,required this.text,required this.onTap});

  Color containerColor ;
  String text ;
   void Function()? onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: EdgeInsets.only(left: 24),
        alignment: Alignment.centerLeft,
        width: double.infinity,
        height: 65,
        color: containerColor,
        child: Text(text,style: TextStyle(
          fontSize: 18,
          color: Colors.white,
        ),),
      ),
    );
  }
}
