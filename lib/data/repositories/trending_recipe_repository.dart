import '../../core/client.dart';
import '../models/trending_recipe_models.dart';

class TrendingRecipeRepository {
  List<TrendingRecipeModel> recipes = [];

  Future<List<TrendingRecipeModel>> getAll() async {
    if (recipes.isNotEmpty) return recipes;
    final response = await dio.get('/recipes/trending-recipe');

    if (response.statusCode != 200) {
      throw Exception(response.data);
    } else {
      recipes = (response.data as List).map((x) => TrendingRecipeModel.fromJson(x)).toList();
      return recipes;
    }
  }
}
