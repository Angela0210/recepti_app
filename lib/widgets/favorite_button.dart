import 'package:material_ui/material_ui.dart';

import '../models/meal.dart';
import '../services/favorites_service.dart';

class FavoriteButton extends StatelessWidget {
  final Meal meal;

  const FavoriteButton({super.key, required this.meal});

  @override
  Widget build(BuildContext context) {
    final service = FavoritesService();

    return StreamBuilder<bool>(
      stream: service.isFavorite(meal.id),
      builder: (context, snapshot) {
        final isFavorite = snapshot.data ?? false;

        return IconButton.filledTonal(
          icon: Icon(
            isFavorite ? Icons.favorite : Icons.favorite_border,
            color: Colors.red,
          ),
          onPressed: () {
            if (isFavorite) {
              service.remove(meal.id);
            } else {
              service.add(meal);
            }
          },
        );
      },
    );
  }
}