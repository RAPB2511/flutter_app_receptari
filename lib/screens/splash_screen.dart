import 'package:flutter/material.dart';
import 'package:flutter_app_receptari/screens/recipe_list_screen.dart';
import 'package:flutter_app_receptari/styles/app_styles.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  String status = "Carregant...";
  @override
  void initState() {
    super.initState();
    init();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppStyles.primary,
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          spacing: 8,
          children: [
            Icon(Icons.soup_kitchen, size: 128, color: AppStyles.onPrimary),
            Text("Receptari", style: AppStyles.mainTitle),
            Text("1.0.0", style: AppStyles.mediumWhiteText),
            Text(status, style: AppStyles.mediumWhiteText),
          ],
        ),
      ),
    );
  }

  Future<void> init() async {
    await Future.delayed(Duration(seconds: 1));
    status = "Carregant...";
    setState(() {});
    await Future.delayed(Duration(seconds: 1));
    status = "Carregant més dades";
    setState(() {});
    await Future.delayed(Duration(seconds: 1));
    if (!mounted) return;
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (context) => const RecipeListScreen()),
    );
  }
}
