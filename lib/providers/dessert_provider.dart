import 'dart:async';

import 'package:flutter/foundation.dart';

import '../core/constants.dart';
import '../models/dessert.dart';
import '../services/api_service.dart';

enum LoadStatus { initial, loading, success, error }

class DessertProvider extends ChangeNotifier {
  DessertProvider(this._api);

  static const String allCategories = 'All';

  final ApiService _api;

  LoadStatus _status = LoadStatus.initial;
  List<Dessert> _desserts = const [];
  String? _errorMessage;
  String _query = '';
  String _selectedCategory = allCategories;
  Timer? _debounce;

  LoadStatus get status => _status;
  String? get errorMessage => _errorMessage;
  String get selectedCategory => _selectedCategory;
  bool get hasData => _desserts.isNotEmpty;

  List<String> get categories =>
      [allCategories, ...{for (final d in _desserts) d.category}];

  List<Dessert> get visibleDesserts {
    final query = _query.trim().toLowerCase();
    return _desserts.where((d) {
      final matchesCategory =
          _selectedCategory == allCategories || d.category == _selectedCategory;
      final matchesQuery = query.isEmpty ||
          d.name.toLowerCase().contains(query) ||
          d.category.toLowerCase().contains(query);
      return matchesCategory && matchesQuery;
    }).toList(growable: false);
  }

  Dessert? findById(int id) {
    for (final dessert in _desserts) {
      if (dessert.id == id) return dessert;
    }
    return null;
  }

  Future<void> loadDesserts({bool showSpinner = true}) async {
    if (showSpinner) {
      _status = LoadStatus.loading;
      _errorMessage = null;
      notifyListeners();
    }

    try {
      final result = await _api.fetchDesserts();
      _desserts = List.unmodifiable(result);
      _status = LoadStatus.success;
      _errorMessage = null;
    } on ApiException catch (e) {
      _status = LoadStatus.error;
      _errorMessage = e.message;
    } catch (_) {
      _status = LoadStatus.error;
      _errorMessage = 'Something went wrong. Please try again.';
    }
    notifyListeners();
  }

  Future<void> refresh() => loadDesserts(showSpinner: false);

  void onSearchChanged(String value) {
    _debounce?.cancel();
    _debounce = Timer(AppConstants.searchDebounce, () {
      _query = value;
      notifyListeners();
    });
  }

  void clearSearch() {
    _debounce?.cancel();
    _query = '';
    notifyListeners();
  }

  void selectCategory(String category) {
    if (_selectedCategory == category) return;
    _selectedCategory = category;
    notifyListeners();
  }

  @override
  void dispose() {
    _debounce?.cancel();
    super.dispose();
  }
}