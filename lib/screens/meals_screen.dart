import 'package:flutter/material.dart';

import '../models/meal.dart';
import '../services/meal_api_service.dart';
import '../widgets/meal_card.dart';
import '../widgets/search_field.dart';
import 'meal_detail_screen.dart';

class MealsScreen extends StatefulWidget {
  final String category;

  const MealsScreen({super.key, required this.category});

  @override
  State<MealsScreen> createState() => _MealsScreenState();
}

class _MealsScreenState extends State<MealsScreen> {
  final _api = MealApiService();
  late Future<List<Meal>> _meals;

  @override
  void initState() {
    super.initState();
    _meals = _api.getMealsByCategory(widget.category);
  }

  void _onSearchChanged(String value) {
    final query = value.trim();
    setState(() {
      _meals = query.isEmpty
          ? _api.getMealsByCategory(widget.category)
          : _api.searchMeals(query, widget.category);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(widget.category)),
      body: Column(
        children: [
          SearchField(hint: 'Search meals', onChanged: _onSearchChanged),
          Expanded(
            child: FutureBuilder<List<Meal>>(
              future: _meals,
              builder: (context, snapshot) {
                if (snapshot.connectionState != ConnectionState.done) {
                  return const Center(child: CircularProgressIndicator());
                }
                if (snapshot.hasError) {
                  return const Center(child: Text('Could not load the meals.'));
                }
                return _buildGrid(snapshot.data!);
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildGrid(List<Meal> meals) {
    if (meals.isEmpty) {
      return const Center(child: Text('No meals found.'));
    }

    return GridView.builder(
      padding: const EdgeInsets.all(16),
      gridDelegate: const SliverGridDelegateWithMaxCrossAxisExtent(
        maxCrossAxisExtent: 240,
        crossAxisSpacing: 12,
        mainAxisSpacing: 12,
        childAspectRatio: 0.8,
      ),
      itemCount: meals.length,
      itemBuilder: (context, index) => MealCard(
        meal: meals[index],
        onTap: () => Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => MealDetailScreen(mealId: meals[index].id),
          ),
        ),
      ),
    );
  }
}