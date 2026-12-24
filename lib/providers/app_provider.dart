import 'package:flutter/material.dart';
import '../models/prophet.dart';
import '../models/supplication.dart';
import '../services/data_service.dart';
import '../services/storage_service.dart';
import '../services/notification_service.dart';

class AppProvider with ChangeNotifier {
  List<Prophet> _prophets = [];
  List<Supplication> _supplications = [];
  String _searchQuery = '';
  double _fontSize = 18.0;
  bool _notificationsEnabled = true;
  bool _isLoading = true;

  List<Prophet> get prophets => _prophets;
  List<Supplication> get supplications => _supplications;
  String get searchQuery => _searchQuery;
  double get fontSize => _fontSize;
  bool get notificationsEnabled => _notificationsEnabled;
  bool get isLoading => _isLoading;

  AppProvider() {
    loadData();
  }

  Future<void> loadData() async {
    _isLoading = true;
    notifyListeners();

    _prophets = DataService.getInitialProphets();
    final rawSupplications = DataService.getInitialSupplications();
    final favIds = await StorageService.getFavoriteIds();

    for (var s in rawSupplications) {
      if (favIds.contains(s.id)) {
        s.isFavorite = true;
      }
    }

    _supplications = rawSupplications;
    _fontSize = await StorageService.getFontSize();
    _notificationsEnabled = await StorageService.getNotificationsEnabled();

    _isLoading = false;
    notifyListeners();
  }

  void setSearchQuery(String query) {
    _searchQuery = query;
    notifyListeners();
  }

  List<Supplication> get filteredSupplications {
    if (_searchQuery.trim().isEmpty) {
      return _supplications;
    }
    final q = _searchQuery.toLowerCase();
    return _supplications.where((s) {
      return s.text.toLowerCase().contains(q) ||
          s.prophetName.toLowerCase().contains(q) ||
          s.source.toLowerCase().contains(q) ||
          s.explanation.toLowerCase().contains(q);
    }).toList();
  }

  List<Prophet> get filteredProphets {
    if (_searchQuery.trim().isEmpty) {
      return _prophets;
    }
    final q = _searchQuery.toLowerCase();
    return _prophets.where((p) {
      return p.name.toLowerCase().contains(q) ||
          p.title.toLowerCase().contains(q) ||
          p.brief.toLowerCase().contains(q);
    }).toList();
  }

  List<Supplication> get favoriteSupplications {
    return _supplications.where((s) => s.isFavorite).toList();
  }

  Future<void> toggleFavorite(String id) async {
    final index = _supplications.indexWhere((s) => s.id == id);
    if (index != -1) {
      _supplications[index].isFavorite = !_supplications[index].isFavorite;
      final favIds = _supplications
          .where((s) => s.isFavorite)
          .map((s) => s.id)
          .toList();
      await StorageService.saveFavoriteIds(favIds);
      notifyListeners();
    }
  }

  Future<void> updateFontSize(double size) async {
    _fontSize = size;
    await StorageService.saveFontSize(size);
    notifyListeners();
  }

  Future<void> toggleNotifications(bool enabled) async {
    _notificationsEnabled = enabled;
    await StorageService.saveNotificationsEnabled(enabled);
    if (enabled) {
      await NotificationService.scheduleDailyNotification();
    } else {
      await NotificationService.cancelNotifications();
    }
    notifyListeners();
  }

  Supplication get randomSupplication {
    if (_supplications.isEmpty) {
      return DataService.getInitialSupplications().first;
    }
    final list = List.of(_supplications)..shuffle();
    return list.first;
  }
}
