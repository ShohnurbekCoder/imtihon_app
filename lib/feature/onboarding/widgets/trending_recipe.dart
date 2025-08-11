import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../managers/trending_recipe_vm.dart';
import 'package:imtihon_project/core/utils/colors.dart';
import 'package:flutter_svg/svg.dart';

class TrendingRecipe extends StatelessWidget {
  const TrendingRecipe({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider<TrendingRecipeViewModel>(
      create: (context) => TrendingRecipeViewModel(
        trendingRecipeRepo: context.read(),
      )..fetchTrendingRecipes(),
      child: Consumer<TrendingRecipeViewModel>(
        builder: (context, vm, child) {
          return Scaffold(
            backgroundColor: AppColors().background,
            appBar: AppBar(
              toolbarHeight: 50,
              backgroundColor: AppColors().background,
              title: Padding(
                padding: EdgeInsets.only(right: 244, top: 12),
                child: Text(
                  'Trending Recipes',
                  style: TextStyle(
                    fontSize: 15,
                    color: AppColors().redpink,
                    fontFamily: 'Poppins',
                    fontWeight: FontWeight.w500,
                    fontStyle: FontStyle.normal,
                  ),
                ),
              ),
            ),
            body: Consumer<TrendingRecipeViewModel>(
              builder: (context, vm, child) {
                if (vm.isLoading) {
                  return const Center(child: CircularProgressIndicator());
                }
                if (vm.recipes.isEmpty) {
                  return const Center(
                    child: Text(
                      "Bu kategoriyada ovqatlar topilmadi.",
                      style: TextStyle(color: Colors.white),
                    ),
                  );
                }
                return GridView.builder(
                  padding: EdgeInsets.only(left: 37, right: 37, bottom: 100, top: 20),
                  itemCount: vm.recipes.length,
                  itemBuilder: (context, index) {
                    final recipe = vm.recipes[index];
                    return SizedBox(
                      width: 358,
                      height: 143,
                      child: GestureDetector(
                        onTap: () {},
                        child: Stack(
                          children: [
                            Align(
                              alignment: Alignment.bottomCenter,
                              child: Container(
                                width: 158,
                                height: 88,
                                alignment: Alignment.bottomCenter,
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(14),
                                  color: AppColors().white,
                                ),
                                child: Padding(
                                  padding: EdgeInsets.only(
                                    right: 10,
                                    left: 10,
                                    top: 17,
                                  ),
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        recipe.title,
                                        style: TextStyle(
                                          fontSize: 12,
                                          fontWeight: FontWeight.w400,
                                          color: AppColors().pink,
                                        ),
                                      ),
                                      Text(
                                        recipe.description,
                                        maxLines: 2,
                                        style: TextStyle(
                                          fontSize: 13,
                                          fontWeight: FontWeight.w300,
                                          color: AppColors().pink,
                                        ),
                                      ),
                                      Row(
                                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                        children: [
                                          Row(
                                            children: [
                                              Text(
                                                recipe.rating.toString(),
                                                style: TextStyle(
                                                  color: AppColors().redpink,
                                                  fontWeight: FontWeight.w400,
                                                  fontSize: 12,
                                                ),
                                              ),
                                              SizedBox(width: 4),
                                            ],
                                          ),
                                          Row(
                                            children: [
                                              SvgPicture.asset('assets/clock.svg', width: 10, height: 10),
                                              SizedBox(width: 4),
                                              Text(
                                                '${recipe.timeRequired} min',
                                                style: TextStyle(
                                                  color: AppColors().pink,
                                                  fontSize: 12,
                                                  fontWeight: FontWeight.w400,
                                                ),
                                              ),
                                            ],
                                          ),
                                        ],
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            ),
                            ClipRRect(
                              borderRadius: BorderRadius.circular(14),
                              child: Image.network(
                                recipe.photo,
                                width: 169,
                                height: 153,
                                fit: BoxFit.cover,
                              ),
                            ),
                          ],
                        ),
                      ),
                    );
                  },
                  gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 1,
                    mainAxisSpacing: 10,
                    crossAxisSpacing: 10,
                    mainAxisExtent: 226,
                  ),
                );
              },
            ),
          );
        },
      ),
    );
  }
}
