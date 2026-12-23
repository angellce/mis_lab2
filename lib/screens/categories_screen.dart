import 'package:flutter/material.dart';

import '../models/category.dart';
import '../services/meal_api_service.dart';
import '../widgets/category_card.dart';
import '../widgets/search_field.dart';
import 'meal_detail_screen.dart';
import 'meals_screen.dart';

class CategoriesScreen extends StatefulWidget {
  const CategoriesScreen({super.key});

  @override
  State<CategoriesScreen> createState() => _CategoriesScreenState();
}

class _CategoriesScreenState extends State<CategoriesScreen> {
  final Future<List<Category>> _categories = MealApiService().getCategories();
  String _query = '';

  void _open(Widget screen) {
    Navigator.push(context, MaterialPageRoute(builder: (context) => screen));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Meal Categories'),
        actions: [
          IconButton(
            icon: const Icon(Icons.shuffle),
            tooltip: 'Random recipe',
            onPressed: () => _open(const MealDetailScreen()),
          ),
        ],
      ),
      body: Column(
        children: [
          SearchField(
            hint: 'Search categories',
            onChanged: (value) => setState(() => _query = value),
          ),
          Expanded(
            child: FutureBuilder<List<Category>>(
              future: _categories,
              builder: (context, snapshot) {
                if (snapshot.hasError) {
                  return const Center(
                    child: Text('Could not load the categories.'),
                  );
                }
                if (!snapshot.hasData) {
                  return const Center(child: CircularProgressIndicator());
                }
                return _buildList(snapshot.data!);
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildList(List<Category> categories) {
    final query = _query.trim().toLowerCase();
    final visible = categories
        .where((category) => category.name.toLowerCase().contains(query))
        .toList();

    if (visible.isEmpty) {
      return const Center(child: Text('No categories found.'));
    }

    return ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: visible.length,
      itemBuilder: (context, index) => CategoryCard(
        category: visible[index],
        onTap: () => _open(MealsScreen(category: visible[index].name)),
      ),
    );
  }
}