import 'package:material_ui/material_ui.dart';

import '../models/meal.dart';
import '../services/favorites_service.dart';
import '../widgets/meal_grid.dart';

class FavoritesScreen extends StatefulWidget {
  const FavoritesScreen({super.key});

  @override
  State<FavoritesScreen> createState() => _FavoritesScreenState();
}

class _FavoritesScreenState extends State<FavoritesScreen> {
  late Stream<List<Meal>> favorites;

  @override
  void initState() {
    super.initState();
    favorites = FavoritesService().getFavorites();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Омилени рецепти')),
      body: StreamBuilder(
        stream: favorites,
        builder: (context, snapshot) {
          if (snapshot.hasError) {
            return const Center(child: Text('Настана грешка'));
          }
          if (!snapshot.hasData) {
            return const Center(child: CircularProgressIndicator());
          }
          if (snapshot.data!.isEmpty) {
            return const Center(child: Text('Немате омилени рецепти'));
          }
          return MealGrid(meals: snapshot.data!);
        },
      ),
    );
  }
}
