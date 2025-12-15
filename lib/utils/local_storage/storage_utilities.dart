import 'dart:convert';

import 'package:localstorage/localstorage.dart';
import 'package:msorted/authentication/models/user_model.dart';

class StorageUtilities {
  Future<User> updateUser(Map<String, dynamic> updatedFields) async {
    final user = User.fromJson(jsonDecode(localStorage.getItem('user')!));
    final updatedUser = jsonEncode({
      ...user.toJson(),
      ...updatedFields,
    });

    localStorage.setItem(
      'user',
      updatedUser,
    );

    return User.fromJson(jsonDecode(updatedUser));
  }
}
