import 'package:flutter/foundation.dart';

class ProfileViewModel extends ChangeNotifier {
  String _name = 'John Doe';
  String _email = 'john.doe@example.com';
  String _role = 'Flutter Developer';

  String get name => _name;
  String get email => _email;
  String get role => _role;

  void updateProfile({
    String? name,
    String? email,
    String? role,
  }) {
    if (name != null) _name = name;
    if (email != null) _email = email;
    if (role != null) _role = role;
    notifyListeners();
  }
}