import 'package:flutter/material.dart';

class UserProvider extends ChangeNotifier {
  String _name = "";
  String _email = "";

  String get name => _name;
  String get email => _email;

  void setUser(String name, String email) {
    _name = name;
    _email = email;
    notifyListeners();
  }

  void logout() {
    _name = "";
    _email = "";
    notifyListeners();
  }
}
