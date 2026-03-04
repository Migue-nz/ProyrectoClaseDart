import 'package:flutter/material.dart';

const colorList = <Color>[
  Colors.red,
  Colors.green,
  Colors.blue,
  Colors.orange,
  Colors.purple,
  Colors.yellow,
];

class AppTheme {
  // generar el contructor
  final int selectedColor;
  AppTheme({this.selectedColor = 0})
    : assert(
        selectedColor >= 0,
        'The color must be greater than or equal to 0',
      ),
      assert(
        selectedColor < colorList.length,
        'The color must be less than ${colorList.length}',
      );

  ThemeData themeData() => ThemeData(
    useMaterial3: true,
    colorSchemeSeed: colorList[selectedColor],
    appBarTheme: AppBarTheme(centerTitle: false),
  );
}
