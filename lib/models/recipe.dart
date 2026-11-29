class Recipe {
  final int id;
  final String title;
  final String imageUrl;
  final String category;
  final int minutes;
  final int servings;
  final List<String> ingredients;
  final List<String> steps;

  Recipe({
    required this.id,
    required this.title,
    required this.imageUrl,
    required this.category,
    required this.minutes,
    required this.servings,
    this.ingredients = const [],
    this.steps = const [],
  });

  factory Recipe.fromJson(Map<String, dynamic> json) => Recipe(
    id: json["id"],
    title: json["title"],
    imageUrl: json["imageUrl"],
    category: json["category"],
    minutes: json["minutes"],
    servings: json["servings"],
    ingredients: json["ingredients"] == null
        ? const []
        : List<String>.from(json["ingredients"].map((x) => x.toString())),
    steps: json["steps"] == null
        ? const []
        : List<String>.from(json["steps"].map((x) => x.toString())),
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "title": title,
    "imageUrl": imageUrl,
    "category": category,
    "minutes": minutes,
    "servings": servings,
    "ingredients": List<dynamic>.from(ingredients.map((x) => x)),
    "steps": List<dynamic>.from(steps.map((x) => x)),
  };

  @override
  bool operator ==(Object other) => other is Recipe && other.id == id;

  @override
  int get hashCode => id.hashCode;
}
