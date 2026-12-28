import 'dart:convert';

import 'package:http/http.dart' as http;

import '../models/meal.dart';
import '../models/meal_category.dart';
import '../models/meal_detail.dart';

class MealService {

  Future<List<MealCategory>> getCategories() async {
    final items = await _getList('categories.php', 'categories');
    return items.map((item) => MealCategory.fromJson(item)).toList();
  }

  Future<List<Meal>> getMealsByCategory(String category) async {
    final items = await _getList('filter.php', 'meals', {'c': category});
    return items.map((item) => Meal.fromJson(item)).toList();
  }

  Future<List<Meal>> searchMeals(String query, String category) async {
    final items = await _getList('search.php', 'meals', {'s': query});
    return items
        .where((item) => item['strCategory'] == category)
        .map((item) => Meal.fromJson(item))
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
      throw Exception('Грешка: ${response.statusCode}');
    }

    final data = jsonDecode(response.body);
    final items = data[key];
    if (items is! List) return [];
    return items.cast<Map<String, dynamic>>();
  }
}