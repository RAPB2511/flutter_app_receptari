import 'package:flutter/material.dart';

class AppStyles {
  static final Color primary = Colors.deepOrange;
  static final Color onPrimary = Colors.white;
  static final Color tagBackground = Colors.green.shade100;

  static final sectionTitle = TextStyle(
    fontSize: 20,
    fontWeight: FontWeight.bold,
  );
  static final mainTitle = TextStyle(
    fontSize: 28,
    fontWeight: FontWeight.bold,
    color: Colors.white,
  );
  static final Gradient imageShade = LinearGradient(
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
    colors: [Colors.transparent, Colors.black54],
  );
  static final Widget tinySeparator = SizedBox(height: 4, width: 4);
  static final Widget smallSeparator = SizedBox(height: 8, width: 8);
  static final Widget mediumSeparator = SizedBox(height: 16, width: 16);
  static final Widget bigSeparator = SizedBox(height: 32, width: 32);
  static final TextStyle cardTitle = TextStyle(
    fontSize: 16,
    fontWeight: FontWeight.bold,
  );
  static final TextStyle favoriteText = TextStyle(
    fontSize: 16,
    fontWeight: FontWeight.bold,
    color: AppStyles.primary,
  );
  static final TextStyle smallWhiteText = TextStyle(
    fontSize: 12,
    color: onPrimary,
  );
  static final TextStyle mediumWhiteText = TextStyle(
    fontSize: 16,
    color: onPrimary,
  );
}
