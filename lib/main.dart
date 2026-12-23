import 'package:flutter/material.dart';

import 'screens/categories_screen.dart';

void main() {
  runApp(const RecipesApp());
}

class RecipesApp extends StatelessWidget {
  const RecipesApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      title: 'MealDB Recipes',
      debugShowCheckedModeBanner: false,
      home: CategoriesScreen(),
    );
  }
  
}