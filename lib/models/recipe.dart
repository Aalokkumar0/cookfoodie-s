class FoodCategory {
  final String id;
  final String name;
  final String emoji;

  const FoodCategory({
    required this.id,
    required this.name,
    required this.emoji,
  });
}

class Ingredient {
  final String name;
  final String amount;
  final String unit;

  const Ingredient({required this.name, required this.amount, this.unit = ''});
}

class RecipeStep {
  final int stepNumber;
  final String instruction;
  final String? tip;

  const RecipeStep({
    required this.stepNumber,
    required this.instruction,
    this.tip,
  });
}

class Chef {
  final String id;
  final String name;
  final String avatarUrl;
  final int followers;
  final int recipeCount;
  final String specialty;

  const Chef({
    required this.id,
    required this.name,
    required this.avatarUrl,
    required this.followers,
    required this.recipeCount,
    required this.specialty,
  });
}

class Recipe {
  final String id;
  final String title;
  final String description;
  final String imageUrl;
  final String categoryId;
  final String categoryName;
  final int cookTimeMinutes;
  final int servings;
  final String difficulty;
  final double rating;
  final int reviewCount;
  final List<Ingredient> ingredients;
  final List<RecipeStep> steps;
  final Chef chef;
  final List<String> tags;
  final bool isFeatured;
  final bool isTrending;
  final int calories;

  const Recipe({
    required this.id,
    required this.title,
    required this.description,
    required this.imageUrl,
    required this.categoryId,
    required this.categoryName,
    required this.cookTimeMinutes,
    required this.servings,
    required this.difficulty,
    required this.rating,
    required this.reviewCount,
    required this.ingredients,
    required this.steps,
    required this.chef,
    required this.tags,
    this.isFeatured = false,
    this.isTrending = false,
    required this.calories,
  });

  String get cookTimeDisplay {
    if (cookTimeMinutes < 60) return '${cookTimeMinutes}m';
    final hours = cookTimeMinutes ~/ 60;
    final mins = cookTimeMinutes % 60;
    if (mins == 0) return '${hours}h';
    return '${hours}h ${mins}m';
  }
}
