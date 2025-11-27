import 'package:flutter/material.dart';

const colorList = <Color>[
  Color(0xFFFFEAF4), // very pale pink
  Color(0xFFFFD6EA),
  Color(0xFFFFC1E3),
  Color(0xFFF8BBD0), // Material Pink 100
  Color(0xFFFFB7C5),
  Color(0xFFFFAEDB),
  Color(0xFFFF98CC),
  Color(0xFFFF7EB6),
  Color(0xFFFF5CA8),
  Color(0xFFFF2D95),
  Color(0xFFD81B60), // raspberry / deep pink
  Color(0xFFC2185B),
];

class AppTheme {
  final int selectedColorIndex;
  AppTheme({this.selectedColorIndex = 0})
    : assert(
        selectedColorIndex >= 0,
        'Selected color index must be non-negative',
      ),
      assert(
        selectedColorIndex < colorList.length,
        'Selected color index must be less than ${colorList.length}',
      );

  ThemeData getTheme() => ThemeData(
    useMaterial3: true,
    colorSchemeSeed: colorList[selectedColorIndex],
  );
}
