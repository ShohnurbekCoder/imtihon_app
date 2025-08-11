import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import '../../../data/models/trending_recipe_models.dart';
import '../../../data/repositories/trending_recipe_repository.dart';

class TrendingRecipeViewModel extends ChangeNotifier {
  TrendingRecipeViewModel({
    required TrendingRecipeRepository trendingRecipeRepo,
  }) : _trendingRecipeRepo = trendingRecipeRepo;

  final TrendingRecipeRepository _trendingRecipeRepo;

  String? error;
  bool isLoading = true;
  List<TrendingRecipeModel> recipes = [];

  Future<void> fetchTrendingRecipes() async {
    isLoading = true;
    notifyListeners();

    try {
      recipes = await _trendingRecipeRepo.getAll();
    } catch (exception) {
      error = exception.toString();
    }

    isLoading = false;
    notifyListeners();
  }
}
