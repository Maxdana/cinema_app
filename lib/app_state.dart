import 'package:flutter/material.dart';

class AppState extends ChangeNotifier {
  String role = 'guest';

  bool get isLoggedIn => role != 'guest';

  bool get isAdmin => role == 'admin';

  void login(String newRole) {
    role = newRole;
    notifyListeners();
  }

  void logout() {
    role = 'guest';
    notifyListeners();
  }
}

final appState = AppState();
