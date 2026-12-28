import 'package:cloud_firestore/cloud_firestore.dart';

import '../models/meal.dart';

class FavoritesService {
  final _favorites = FirebaseFirestore.instance.collection('favorites');

  Stream<List<Meal>> getFavorites() {
    return _favorites.snapshots().map(
          (snapshot) =>
          snapshot.docs.map((doc) => Meal.fromJson(doc.data())).toList(),
    );
  }

  Stream<bool> isFavorite(String mealId) {
    return _favorites.doc(mealId).snapshots().map((doc) => doc.exists);
  }

  Future<void> add(Meal meal) => _favorites.doc(meal.id).set(meal.toJson());

  Future<void> remove(String mealId) => _favorites.doc(mealId).delete();
}