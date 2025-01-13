import 'package:flutter/material.dart';

class AppStyles {
  static const TextStyle heroTitle = TextStyle(
    fontSize: 48,
    fontWeight: FontWeight.bold,
    color: Colors.white,
  );

  static const TextStyle heroSubtitle = TextStyle(
    fontSize: 24,
    color: Colors.white,
  );

  static const TextStyle sectionTitle = TextStyle(
    fontSize: 36,
    fontWeight: FontWeight.bold,
  );

  static const TextStyle sectionSubtitle = TextStyle(fontSize: 18);

  static const TextStyle statisticValue = TextStyle(
    fontSize: 36,
    fontWeight: FontWeight.bold,
    color: Colors.green,
  );

  static const TextStyle statisticLabel = TextStyle(fontSize: 18);

  static const EdgeInsets sectionPadding = EdgeInsets.all(64);
  static const EdgeInsets buttonPadding = EdgeInsets.symmetric(
    horizontal: 32,
    vertical: 16,
  );
}
