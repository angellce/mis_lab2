import 'dart:convert';

import 'package:http/http.dart' as http;

import '../models/category.dart';
import '../models/meal.dart';
import '../models/meal_detail.dart';

class MealApiService {
  Future<List<Map<String, dynamic>>> _getList(
    String endpoint,
    String key, [
    Map<String, String>? params,
  ]) async {
    final uri = Uri.https(
      'www.themealdb.com',
      '/api/json/v1/1/$endpoint',
      params,
    );
    final response = await http.get(uri);

    if (response.statusCode != 200) {
      throw Exception('Request failed: ${response.statusCode}');
    }

    final items = jsonDecode(response.body)[key];
    if (items is! List) return [];
    return items.cast<Map<String, dynamic>>();
  }

  Future<List<Category>> getCategories() async {
    final items = await _getList('categories.php', 'categories');
    return items.map(Category.fromJson).toList();
  }

  Future<List<Meal>> getMealsByCategory(String category) async {
    final items = await _getList('filter.php', 'meals', {'c': category});
    return items.map(Meal.fromJson).toList();
  }

  Future<List<Meal>> searchMeals(String query, String category) async {
    final items = await _getList('search.php', 'meals', {'s': query});
    return items
        .map(Meal.fromJson)
        .where((meal) => meal.category == category)
        .toList();
  }

  Future<MealDetail> getMealById(String id) async {
    final items = await _getList('lookup.php', 'meals', {'i': id});
    return MealDetail.fromJson(items.first);
  }

  Future<MealDetail> getRandomMeal() async {
    final items = await _getList('random.php', 'meals');
    return MealDetail.fromJson(items.first);
  }
}