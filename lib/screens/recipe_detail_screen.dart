import 'package:flutter/material.dart';
import 'package:flutter_app_receptari/models/recipe.dart';
import 'package:flutter_app_receptari/widgets/cooking_timer.dart';

import '../styles/app_styles.dart';
import '../widgets/icon_text.dart';

class RecipeDetailScreen extends StatelessWidget {
  const RecipeDetailScreen({super.key, required this.recipe});
  final Recipe recipe;

  @override
  Widget build(BuildContext context) {
    final ingredients = [
      '450 g de macarrons',

      "60 ml d'oli d'oliva",

      "3 grans d'all",

      '1 llauna de tomàquet triturat',

      '½ culleradeta de bitxo sec',

      "½ culleradeta d'herbes italianes",

      "6 fulles d'alfàbrega",

      'Parmesà ratllat',
    ];
    final steps = [
      'Bull els macarrons en aigua amb sal fins que siguin al dente (el temps depèn de la marca).',

      "Escalfa l'oli en una paella i sofregeix-hi l'all tallat a llàmines.",

      'Afegeix el tomàquet, el bitxo i les herbes, i deixa-ho coure 10 minuts.',

      'Barreja la salsa amb els macarrons escorreguts.',

      "Serveix-ho amb l'alfàbrega i el parmesà per sobre.",
    ];

    return Scaffold(
      appBar: AppBar(
        title: Text('Receptari'),
        backgroundColor: AppStyles.primary,
        foregroundColor: AppStyles.onPrimary,
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Stack(
              children: [
                Image.network(
                  recipe.imageUrl,
                  height: 250,
                  width: double.infinity,
                  fit: BoxFit.cover,
                ),
                Positioned.fill(
                  child: Container(
                    decoration: BoxDecoration(gradient: AppStyles.imageShade),
                  ),
                ),
                Positioned(
                  left: 16,
                  right: 16,
                  bottom: 16,
                  child: Text(recipe.title, style: AppStyles.mainTitle),
                ),
                Positioned(
                  top: 16,
                  left: 16,
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 4,
                    ),
                    decoration: BoxDecoration(
                      color: Colors.green.shade100,
                      borderRadius: BorderRadius.circular(16),
                    ),
                    child: Text(recipe.category),
                  ),
                ),
              ],
            ),
            Padding(
              padding: .all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      IconText(
                        icon: Icons.timer_outlined,
                        text: "${recipe.minutes} min",
                      ),
                      IconText(
                        icon: Icons.people_outline,
                        text: "${recipe.servings} persones",
                      ),
                    ],
                  ),
                  AppStyles.bigSeparator,
                  CookingTimer(minutes: recipe.minutes),
                  AppStyles.mediumSeparator,
                  Text("Ingredients", style: AppStyles.sectionTitle),
                  AppStyles.smallSeparator,
                  for (final ingredient in ingredients) Text("• $ingredient"),
                  AppStyles.mediumSeparator,
                  Text("Preparació", style: AppStyles.sectionTitle),
                  AppStyles.smallSeparator,
                  for (var i = 0; i < steps.length; i++)
                    Text("${i + 1}. ${steps[i]}"),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
