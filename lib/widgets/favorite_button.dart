import 'package:material_ui/material_ui.dart';

import '../models/meal.dart';
import '../services/favorites_service.dart';

class FavoriteButton extends StatelessWidget {
  final Meal meal;

  const FavoriteButton({super.key, required this.meal});

  @override
  Widget build(BuildContext context) {
    final service = FavoritesService();

    return StreamBuilder(
      stream: service.isFavorite(meal.id),
      builder: (context, snapshot) {
        final isFavorite = snapshot.data ?? false;

        return IconButton(
          tooltip: 'Омилен рецепт',
          icon: Icon(
            isFavorite ? Icons.favorite : Icons.favorite_border,
            color: Colors.red,
          ),
          onPressed: () {
            if (isFavorite) {
              service.removeFavorite(meal.id);
            } else {
              service.addFavorite(meal);
            }
          },
        );
      },
    );
  }
}
