import 'package:flutter/material.dart';
import 'package:flutter_app_receptari/styles/app_styles.dart';
import 'package:google_fonts/google_fonts.dart';

import 'screens/recipe_list_screen.dart';

void main() {
  runApp(const RecipeApp());
}

class RecipeApp extends StatelessWidget {
  const RecipeApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      theme: ThemeData(
        fontFamily: GoogleFonts.lexend().fontFamily,
        appBarTheme: AppBarTheme(
          backgroundColor: AppStyles.primary,
          foregroundColor: AppStyles.onPrimary,
        ),
      ),
      home: RecipeListScreen(),
    );
  }
}
