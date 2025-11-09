
import 'package:e_commerce/utils/constants/colors.dart';
import 'package:flutter/material.dart';

class Mytheme{

  Mytheme._(); //make it private

    static ThemeData lightTheme = ThemeData(
      useMaterial3: true,
      fontFamily: '',
      brightness: Brightness.light,
      primaryColor: MyColors.primary,
      disabledColor: MyColors.grey,
      textTheme: TextTheme(

      )
    );
    static ThemeData darkTheme = ThemeData();

}