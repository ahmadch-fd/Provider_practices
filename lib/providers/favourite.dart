import 'package:flutter/material.dart';

class Favourite extends ChangeNotifier {
  final List<int> _favItems = [];

  List<int> get favItems => _favItems;

  void addFav(int index) {
    _favItems.add(index);
    notifyListeners();
  }

  void removeFav(int index) {
    _favItems.remove(index);
    notifyListeners();
  }
}
