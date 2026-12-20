import 'package:material_ui/material_ui.dart';

import '../models/meal.dart';
import '../services/meal_api_service.dart';
import '../widgets/meal_grid.dart';
import '../widgets/random_recipe_button.dart';
import '../widgets/search_field.dart';

class MealsScreen extends StatefulWidget {
  final String category;

  const MealsScreen({super.key, required this.category});

  @override
  State<MealsScreen> createState() => _MealsScreenState();
}

class _MealsScreenState extends State<MealsScreen> {
  final MealApiService api = MealApiService();
  late Future<List<Meal>> meals;

  @override
  void initState() {
    super.initState();
    meals = api.getMealsByCategory(widget.category);
  }

  void search(String value) {
    final query = value.trim();
    setState(() {
      if (query.isEmpty) {
        meals = api.getMealsByCategory(widget.category);
      } else {
        meals = api.searchMeals(query, widget.category);
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.category),
        actions: const [RandomRecipeButton()],
      ),
      body: Column(
        children: [
          SearchField(hint: 'Пребарај јадења', onChanged: search),
          Expanded(
            child: FutureBuilder(
              future: meals,
              builder: (context, snapshot) {
                if (snapshot.connectionState == ConnectionState.waiting) {
                  return const Center(child: CircularProgressIndicator());
                }
                if (snapshot.hasError) {
                  return const Center(child: Text('Настана грешка'));
                }

                final list = snapshot.data!;
                if (list.isEmpty) {
                  return const Center(child: Text('Нема пронајдени јадења'));
                }

                return MealGrid(meals: list);
              },
            ),
          ),
        ],
      ),
    );
  }
}
