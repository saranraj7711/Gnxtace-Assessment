import 'package:flutter/material.dart';

class PasswordToggleProvider extends ChangeNotifier {
  bool _hidePassword = true;

  bool get hidepassword => _hidePassword;

  void passToggle() {
    _hidePassword = !_hidePassword;
    notifyListeners();
  }
}
