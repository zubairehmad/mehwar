import 'package:flutter/widgets.dart';

enum AppPage {
  models,
  settings,
}

class NavigationProvider with ChangeNotifier {
  AppPage _currentPage = AppPage.models;

  AppPage get currentSelected => _currentPage;

  void selectPage(AppPage newPage) {
    if (_currentPage == newPage) return;
    _currentPage = newPage;
    notifyListeners();
  }
}
