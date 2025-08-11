import 'package:flutter/material.dart';
import 'package:imtihon_project/feature/onboarding/pages/home_page.dart';
import 'package:provider/provider.dart';
import '../../../data/repositories/trending_recipe_repository.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        Provider(create: (context) => TrendingRecipeRepository()),
      ],
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        home: HomePage(),
      ),
    );
  }
}