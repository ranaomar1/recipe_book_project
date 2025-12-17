// lib/providers/favorites_provider.dart
import 'package:flutter/foundation.dart';
import '../models/recipe.dart';

class FavoritesProvider with ChangeNotifier {
  final List<Recipe> _favoriteRecipes = [];

  List<Recipe> get favoriteRecipes => [..._favoriteRecipes];

  bool isFavorite(String recipeId) {
    return _favoriteRecipes.any((recipe) => recipe.id == recipeId);
  }

  void toggleFavorite(Recipe recipe) {
    if (isFavorite(recipe.id)) {
      _favoriteRecipes.removeWhere((r) => r.id == recipe.id);
    } else {
      _favoriteRecipes.add(recipe);
    }
    // هذا هو الجزء الذي يخبر الـ UI بالتحديث
    notifyListeners();
  }
}
