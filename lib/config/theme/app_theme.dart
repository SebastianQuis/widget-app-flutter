import 'package:flutter/material.dart';

const colorList = <Color>[
  Colors.yellow,
  Colors.red,
  Colors.green,
  Colors.blue,
  Colors.purple,
  Colors.brown,
];

class AppTheme {
  final int selectedColor;

  AppTheme({this.selectedColor = 0})
    : assert(
        selectedColor >= 0 && selectedColor <= (colorList.length - 1),
        'selectedColor must be between 0 and ${colorList.length - 1} inclusive',
      );

  ThemeData getTheme() {
    return ThemeData(
      useMaterial3: true,
      colorSchemeSeed: colorList[selectedColor],
      appBarTheme: AppBarTheme(
        centerTitle: true,
        backgroundColor: Colors.white,
      ),
      scaffoldBackgroundColor: Colors.white,
    );
  }
}
