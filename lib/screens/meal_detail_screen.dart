import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

import '../models/meal_detail.dart';
import '../services/meal_api_service.dart';
import '../widgets/meal_image.dart';

class MealDetailScreen extends StatefulWidget {
  final String? mealId; 

  const MealDetailScreen({super.key, this.mealId});

  @override
  State<MealDetailScreen> createState() => _MealDetailScreenState();
}

class _MealDetailScreenState extends State<MealDetailScreen> {
  final _api = MealApiService();
  late final Future<MealDetail> _meal;

  @override
  void initState() {
    super.initState();
    final id = widget.mealId;
    _meal = id == null ? _api.getRandomMeal() : _api.getMealById(id);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.mealId == null ? 'Recipe of the Day' : 'Recipe'),
      ),
      body: FutureBuilder<MealDetail>(
        future: _meal,
        builder: (context, snapshot) {
          if (snapshot.hasError) {
            return const Center(child: Text('Could not load the recipe.'));
          }
          if (!snapshot.hasData) {
            return const Center(child: CircularProgressIndicator());
          }
          return _buildRecipe(snapshot.data!);
        },
      ),
    );
  }

  Widget _buildRecipe(MealDetail meal) {
    final textTheme = Theme.of(context).textTheme;

    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: double.infinity,
            height: 250,
            child: MealImage(url: meal.imageUrl, fit: BoxFit.contain),
          ),
          const SizedBox(height: 16),
          Text(meal.name, style: textTheme.headlineSmall),
          if (meal.youtubeUrl.isNotEmpty)
            TextButton.icon(
              onPressed: () => launchUrl(Uri.parse(meal.youtubeUrl)),
              icon: const Icon(Icons.play_arrow),
              label: const Text('Watch on YouTube'),
            ),
          const SizedBox(height: 16),
          Text('Ingredients', style: textTheme.titleLarge),
          const SizedBox(height: 8),
          for (final item in meal.ingredients)
            Text('• ${item.name}: ${item.measure}'),
          const SizedBox(height: 16),
          Text('Instructions', style: textTheme.titleLarge),
          const SizedBox(height: 8),
          Text(meal.instructions),
        ],
      ),
    );
  }
}