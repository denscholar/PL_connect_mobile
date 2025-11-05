import 'package:flutter/material.dart';
import 'package:pl_connect_mobile/core/theme/color_pallete.dart';

class AppTheme {
  static _focusBorder([Color color = AppColorPallet.formfieldBackCol]) =>
      OutlineInputBorder(
        borderRadius: BorderRadius.circular(10.0),
        borderSide: BorderSide(color: color, width: 1.0),
      );
  static final darkTheme = ThemeData.dark().copyWith(
    scaffoldBackgroundColor: AppColorPallet.backgrounColor,
    textTheme: ThemeData.dark().textTheme.apply(fontFamily: 'Work Sans'),
    inputDecorationTheme: InputDecorationTheme(
      filled: true,
      fillColor: AppColorPallet.formfieldBackCol,
      // contentPadding: EdgeInsets.all(25.0),
      hintStyle: TextStyle(
        color: AppColorPallet.hintTextColor,
        fontFamily: "Work Sans",
        fontSize: 15.0,
      ),
      border: OutlineInputBorder(borderRadius: BorderRadius.circular(8.0)),
      prefixIconColor: AppColorPallet.greyWhiteTextColor,
      contentPadding: EdgeInsets.symmetric(horizontal: 16.0, vertical: 15.0),
      enabledBorder: _focusBorder(),
      focusedBorder: _focusBorder(),
    ),
    appBarTheme: AppBarTheme(backgroundColor: AppColorPallet.backgrounColor),
  );
}
