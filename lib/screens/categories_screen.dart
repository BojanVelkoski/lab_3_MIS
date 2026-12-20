import 'package:material_ui/material_ui.dart';

import '../models/meal_category.dart';
import '../services/meal_api_service.dart';
import '../widgets/category_card.dart';
import '../widgets/random_recipe_button.dart';
import '../widgets/search_field.dart';
import 'favorites_screen.dart';
import 'meals_screen.dart';

class CategoriesScreen extends StatefulWidget {
  const CategoriesScreen({super.key});

  @override
  State<CategoriesScreen> createState() => _CategoriesScreenState();
}

class _CategoriesScreenState extends State<CategoriesScreen> {
  final MealApiService api = MealApiService();
  late Future<List<MealCategory>> categories;
  String query = '';

  @override
  void initState() {
    super.initState();
    categories = api.getCategories();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Категории'),
        actions: [
          IconButton(
            tooltip: 'Омилени рецепти',
            icon: const Icon(Icons.favorite),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => const FavoritesScreen(),
                ),
              );
            },
          ),
          const RandomRecipeButton(),
        ],
      ),
      body: Column(
        children: [
          SearchField(
            hint: 'Пребарај категории',
            onChanged: (value) {
              setState(() {
                query = value;
              });
            },
          ),
          Expanded(
            child: FutureBuilder(
              future: categories,
              builder: (context, snapshot) {
                if (snapshot.hasError) {
                  return const Center(child: Text('Настана грешка'));
                }
                if (!snapshot.hasData) {
                  return const Center(child: CircularProgressIndicator());
                }

                final filtered = snapshot.data!
                    .where(
                      (category) => category.name.toLowerCase().contains(
                        query.trim().toLowerCase(),
                      ),
                    )
                    .toList();

                return ListView.builder(
                  itemCount: filtered.length,
                  itemBuilder: (context, index) {
                    final category = filtered[index];
                    return CategoryCard(
                      category: category,
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) =>
                                MealsScreen(category: category.name),
                          ),
                        );
                      },
                    );
                  },
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
