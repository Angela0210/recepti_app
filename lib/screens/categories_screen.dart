import 'package:material_ui/material_ui.dart';

import '../models/meal_category.dart';
import '../services/meal_service.dart';
import '../widgets/category_card.dart';
import 'favorites_screen.dart';
import 'meal_detail_screen.dart';
import 'meals_screen.dart';

class CategoriesScreen extends StatefulWidget {
  const CategoriesScreen({super.key});

  @override
  State<CategoriesScreen> createState() => _CategoriesScreenState();
}

class _CategoriesScreenState extends State<CategoriesScreen> {
  Future<List<MealCategory>> _categories = MealService().getCategories();
  String _query = '';

  void _reload() {
    setState(() {
      _categories = MealService().getCategories();
    });
  }

  void _open(Widget screen) {
    Navigator.push(context, MaterialPageRoute(builder: (context) => screen));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Категории'),
        actions: [
          IconButton(
            icon: const Icon(Icons.favorite),
            tooltip: 'Омилени',
            onPressed: () => _open(const FavoritesScreen()),
          ),
          IconButton(
            icon: const Icon(Icons.shuffle),
            tooltip: 'Рандом рецепт',
            onPressed: () => _open(const MealDetailScreen()),
          ),
        ],
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(12),
            child: TextField(
              decoration: const InputDecoration(
                hintText: 'Пребарај категорија',
                prefixIcon: Icon(Icons.search),
                border: OutlineInputBorder(),
              ),
              onChanged: (text) => setState(() => _query = text),
            ),
          ),
          Expanded(
            child: FutureBuilder<List<MealCategory>>(
              future: _categories,
              builder: (context, snapshot) {
                if (snapshot.connectionState != ConnectionState.done) {
                  return const Center(child: CircularProgressIndicator());
                }
                if (snapshot.hasError) {
                  return Center(
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        const Text('Грешка при вчитување.'),
                        const SizedBox(height: 12),
                        ElevatedButton(
                          onPressed: _reload,
                          child: const Text('Обиди се повторно'),
                        ),
                      ],
                    ),
                  );
                }

                final query = _query.trim().toLowerCase();
                final categories = snapshot.data!
                    .where((c) => c.name.toLowerCase().contains(query))
                    .toList();

                return ListView.builder(
                  itemCount: categories.length,
                  itemBuilder: (context, index) => CategoryCard(
                    category: categories[index],
                    onTap: () =>
                        _open(MealsScreen(category: categories[index].name)),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}