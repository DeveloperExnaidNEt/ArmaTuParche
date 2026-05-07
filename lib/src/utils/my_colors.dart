import 'package:flutter/material.dart';

class MyColors {
  static Color primaryColor = const Color(0xFF00D959);  static Color primaryColorDark = Color.fromARGB(163, 39, 155, 107);
  static Color primaryOpacityColor = const Color(0xFFFFB800);
  static Color secundaryColor =const Color(0xFF111811); 
  // Definir el gradiente como una variable estática
  static LinearGradient gradientColors = LinearGradient(
    colors: [
      MyColors.primaryColor.withOpacity(0.8),
      MyColors.primaryOpacityColor.withOpacity(0.8),
    ],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

}
