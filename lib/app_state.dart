import 'package:flutter/material.dart';

import 'models/ticket.dart';

class AppState extends ChangeNotifier {
  String role = 'guest';
  String name = '';

  final List<Ticket> tickets = [];

  bool get isLoggedIn => role != 'guest';

  bool get isAdmin => role == 'admin';

  void login(String newRole, String userName) {
    role = newRole;
    name = userName;
    notifyListeners();
  }

  void logout() {
    role = 'guest';
    name = '';
    notifyListeners();
  }

  void buyTicket(String sessionId, List<String> seats) {
    tickets.add(Ticket(sessionId, name, List.of(seats)));
    notifyListeners();
  }
}

final appState = AppState();
