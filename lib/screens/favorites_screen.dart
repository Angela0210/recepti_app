import 'package:material_ui/material_ui.dart';

import '../models/meal.dart';
import '../services/favorites_service.dart';
import '../widgets/meal_card.dart';
import 'meal_detail_screen.dart';

class FavoritesScreen extends StatelessWidget {
  const FavoritesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Омилени')),
      body: StreamBuilder<List<Meal>>(
        stream: FavoritesService().getFavorites(),
        builder: (context, snapshot) {
          if (snapshot.hasError) {
            return const Center(child: Text('Грешка при вчитување.'));
          }
          if (!snapshot.hasData) {
            return const Center(child: CircularProgressIndicator());
          }

          final meals = snapshot.data!;
          if (meals.isEmpty) {
            return const Center(child: Text('Немаш омилени рецепти.'));
          }

          return GridView.builder(
            padding: const EdgeInsets.all(12),
            gridDelegate: const SliverGridDelegateWithMaxCrossAxisExtent(
              maxCrossAxisExtent: 220,
              childAspectRatio: 0.8,
              crossAxisSpacing: 8,
              mainAxisSpacing: 8,
            ),
            itemCount: meals.length,
            itemBuilder: (context, index) => MealCard(
              key: ValueKey(meals[index].id),
              meal: meals[index],
              onTap: () => Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) =>
                      MealDetailScreen(mealId: meals[index].id),
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}