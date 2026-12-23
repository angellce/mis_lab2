class Ingredient {
  final String name;
  final String measure;

  const Ingredient(this.name, this.measure);
}

class MealDetail {
  final String name;
  final String imageUrl;
  final String instructions;
  final String youtubeUrl; 
  final List<Ingredient> ingredients;

  const MealDetail({
    required this.name,
    required this.imageUrl,
    required this.instructions,
    required this.youtubeUrl,
    required this.ingredients,
  });

  factory MealDetail.fromJson(Map<String, dynamic> json) {
    final ingredients = <Ingredient>[];
    for (var i = 1; i <= 20; i++) {
      final name = (json['strIngredient$i'] ?? '').toString().trim();
      final measure = (json['strMeasure$i'] ?? '').toString().trim();
      if (name.isNotEmpty) ingredients.add(Ingredient(name, measure));
    }

    return MealDetail(
      name: json['strMeal'] ?? '',
      imageUrl: json['strMealThumb'] ?? '',
      instructions: json['strInstructions'] ?? '',
      youtubeUrl: json['strYoutube'] ?? '',
      ingredients: ingredients,
    );
  }
}