import 'package:material_ui/material_ui.dart';
import 'package:url_launcher/url_launcher.dart';

import '../models/meal_detail.dart';
import '../services/meal_service.dart';

// Со mealId: тој рецепт. Без mealId: рандом рецепт.
class MealDetailScreen extends StatefulWidget {
  final String? mealId;

  const MealDetailScreen({super.key, this.mealId});

  @override
  State<MealDetailScreen> createState() => _MealDetailScreenState();
}

class _MealDetailScreenState extends State<MealDetailScreen> {
  late Future<MealDetail> _meal;

  @override
  void initState() {
    super.initState();
    final id = widget.mealId;
    _meal = id == null
        ? MealService().getRandomMeal()
        : MealService().getMealById(id);
  }

  @override
  Widget build(BuildContext context) {
    final titles = Theme.of(context).textTheme;

    return Scaffold(
      appBar: AppBar(
        title: Text(widget.mealId == null ? 'Рандом рецепт' : 'Рецепт'),
      ),
      body: FutureBuilder<MealDetail>(
        future: _meal,
        builder: (context, snapshot) {
          if (snapshot.hasError) {
            return const Center(child: Text('Грешка при вчитување.'));
          }
          if (!snapshot.hasData) {
            return const Center(child: CircularProgressIndicator());
          }

          final meal = snapshot.data!;
          return ListView(
            padding: const EdgeInsets.all(16),
            children: [
              Image.network(
                meal.imageUrl,
                height: 280,
                fit: BoxFit.contain,
                webHtmlElementStrategy: WebHtmlElementStrategy.fallback,
              ),
              const SizedBox(height: 16),
              Text(meal.name, style: titles.headlineSmall),
              const SizedBox(height: 24),
              Text('Состојки', style: titles.titleLarge),
              const SizedBox(height: 8),
              for (final item in meal.ingredients)
                Text('• ${item.name}: ${item.measure}'),
              const SizedBox(height: 24),
              Text('Инструкции', style: titles.titleLarge),
              const SizedBox(height: 8),
              Text(meal.instructions),
              const SizedBox(height: 24),
              if (meal.youtubeUrl.isNotEmpty)
                ElevatedButton.icon(
                  onPressed: () => launchUrl(
                    Uri.parse(meal.youtubeUrl),
                    mode: LaunchMode.externalApplication,
                  ),
                  icon: const Icon(Icons.play_circle),
                  label: const Text('Гледај на YouTube'),
                ),
            ],
          );
        },
      ),
    );
  }
}