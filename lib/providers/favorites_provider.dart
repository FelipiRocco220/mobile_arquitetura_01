import 'package:flutter/material.dart';

class FavoritesProvider with ChangeNotifier {
  final Set<int> _favorites = {};

  Set<int> get favorites => _favorites;

  bool isFavorite(int productId) => _favorites.contains(productId);

  void toggleFavorite(int productId) {
    if (_favorites.contains(productId)) {
      _favorites.remove(productId);
    } else {
      _favorites.add(productId);
    }
    notifyListeners();
  }

  void addFavorite(int productId) {
    _favorites.add(productId);
    notifyListeners();
  }

  void removeFavorite(int productId) {
    _favorites.remove(productId);
    notifyListeners();
  }
}
