import 'package:cloud_firestore/cloud_firestore.dart';

import '../models/meal.dart';

class FavoritesService {
  final favorites = FirebaseFirestore.instance.collection('favorites');

  Stream<List<Meal>> getFavorites() {
    return favorites.snapshots().map((snapshot) {
      List<Meal> meals = [];
      for (var doc in snapshot.docs) {
        meals.add(Meal.fromJson(doc.data()));
      }
      return meals;
    });
  }

  Stream<bool> isFavorite(String mealId) {
    return favorites.doc(mealId).snapshots().map((doc) => doc.exists);
  }

  Future<void> addFavorite(Meal meal) {
    return favorites.doc(meal.id).set(meal.toJson());
  }

  Future<void> removeFavorite(String mealId) {
    return favorites.doc(mealId).delete();
  }
}
