import 'package:flutter/foundation.dart';
import '../models/recipe.dart';
import '../data/sample_data.dart';

class RecipeStore extends ChangeNotifier {
  // All recipes in the system (starts with sample data)
  final List<Recipe> _recipes = List.from(allRecipes);

  // Bookmarked recipe IDs (user-side saves)
  final Set<String> _savedIds = {};

  // Current signed-in creator (simplified — no real auth)
  Chef? _currentCreator;

  // ── Getters ───────────────────────────────────────────────────────────────

  List<Recipe> get recipes => List.unmodifiable(_recipes);

  Set<String> get savedIds => Set.unmodifiable(_savedIds);

  Chef? get currentCreator => _currentCreator;

  bool isSaved(String recipeId) => _savedIds.contains(recipeId);

  List<Recipe> get savedRecipes =>
      _recipes.where((r) => _savedIds.contains(r.id)).toList();

  List<Recipe> get featuredRecipes =>
      _recipes.where((r) => r.isFeatured).toList();

  List<Recipe> get trendingRecipes =>
      _recipes.where((r) => r.isTrending).toList();

  List<Recipe> byCategory(String categoryId) {
    if (categoryId == 'all') return List.unmodifiable(_recipes);
    return _recipes.where((r) => r.categoryId == categoryId).toList();
  }

  List<Recipe> myRecipes(String chefId) =>
      _recipes.where((r) => r.chef.id == chefId).toList();

  Recipe? getById(String id) {
    try {
      return _recipes.firstWhere((r) => r.id == id);
    } catch (_) {
      return null;
    }
  }

  // Search
  List<Recipe> search(String query) {
    if (query.trim().isEmpty) return [];
    final q = query.toLowerCase();
    return _recipes.where((r) {
      return r.title.toLowerCase().contains(q) ||
          r.description.toLowerCase().contains(q) ||
          r.categoryName.toLowerCase().contains(q) ||
          r.tags.any((t) => t.toLowerCase().contains(q)) ||
          r.chef.name.toLowerCase().contains(q);
    }).toList();
  }

  // ── Actions ───────────────────────────────────────────────────────────────

  void toggleSave(String recipeId) {
    if (_savedIds.contains(recipeId)) {
      _savedIds.remove(recipeId);
    } else {
      _savedIds.add(recipeId);
    }
    notifyListeners();
  }

  void addRecipe(Recipe recipe) {
    _recipes.insert(0, recipe);
    notifyListeners();
  }

  void deleteRecipe(String recipeId) {
    _recipes.removeWhere((r) => r.id == recipeId);
    _savedIds.remove(recipeId);
    notifyListeners();
  }

  void setCurrentCreator(Chef chef) {
    _currentCreator = chef;
    notifyListeners();
  }

  /// Analytics helpers (simulated)
  int totalViewsForChef(String chefId) {
    return myRecipes(chefId).fold(0, (sum, r) => sum + r.reviewCount * 12);
  }

  int totalSavesForChef(String chefId) {
    final ids = myRecipes(chefId).map((r) => r.id).toSet();
    // Count system saves + random offset for demo
    return ids.fold(0, (s, id) => s + (isSaved(id) ? 1 : 0)) +
        myRecipes(chefId).length * 37;
  }
}
