import 'dart:async';

import 'package:flutter/foundation.dart';

import '../models/cart_item.dart';
import '../models/dessert.dart';
import '../services/storage_service.dart';

class CartProvider extends ChangeNotifier {
  CartProvider(this._storage, {List<CartItem> initialItems = const []})
      : _items = {for (final item in initialItems) item.dessert.id: item};

  final StorageService _storage;
  final Map<int, CartItem> _items;

  List<CartItem> get items => List.unmodifiable(_items.values);

  bool get isEmpty => _items.isEmpty;

  int get totalCount =>
      _items.values.fold(0, (sum, item) => sum + item.quantity);

  double get totalPrice =>
      _items.values.fold(0.0, (sum, item) => sum + item.total);

  int quantityOf(int dessertId) => _items[dessertId]?.quantity ?? 0;

  void add(Dessert dessert) {
    final existing = _items[dessert.id];
    _items[dessert.id] = existing == null
        ? CartItem(dessert: dessert, quantity: 1)
        : existing.copyWith(quantity: existing.quantity + 1);
    _commit();
  }

  void removeOne(int dessertId) {
    final existing = _items[dessertId];
    if (existing == null) return;
    if (existing.quantity <= 1) {
      _items.remove(dessertId);
    } else {
      _items[dessertId] = existing.copyWith(quantity: existing.quantity - 1);
    }
    _commit();
  }

  void removeItem(int dessertId) {
    if (_items.remove(dessertId) != null) _commit();
  }

  void clear() {
    if (_items.isEmpty) return;
    _items.clear();
    _commit();
  }

  void _commit() {
    notifyListeners();
    unawaited(_storage.saveCart(_items.values.toList()));
  }
}