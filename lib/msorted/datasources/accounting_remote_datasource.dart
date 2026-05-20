import 'dart:convert';

import 'package:localstorage/localstorage.dart';
import 'package:msorted/authentication/models/user_model.dart';
import 'package:msorted/utils/error_handling/toaster.dart';
import 'package:msorted/utils/helpers/api_helpers.dart';
import 'package:msorted/utils/local_storage/storage_utilities.dart';

class AccountingRemoteDatasourceImpl {
  const AccountingRemoteDatasourceImpl();

  Future<User?> addBalance(String amount) async {
    final String? token = localStorage.getItem('token');

    if (token == null) {
      Toaster.error('User not authenticated');
      return null;
    }

    final access = jsonDecode(token)['access'];

    final response = await postMethod(
      'accounting/add_balance/',
      true,
      {'amount': amount},
      access,
    );

    if (response.statusCode != 200) {
      Toaster.error('Failed to add balance');
      return null;
    }

    final data = jsonDecode(response.body);
    if (data['success']) {
      final updatedFields = {
        "total_balance": data['results']['total_balance'].toString(),
        "spend_available": data['results']['spend_available'].toString(),
      };

      return await StorageUtilities().updateUser(updatedFields);
    } else {
      Toaster.error(data['message'] ?? 'Failed to add balance');
      return null;
    }
  }

  Future<User?> removeBalance(String amount) async {
    final String? token = localStorage.getItem('token');

    if (token == null) {
      Toaster.error('User not authenticated');
      return null;
    }

    final access = jsonDecode(token)['access'];

    final response = await postMethod(
      'accounting/remove_balance/',
      true,
      {'amount': amount},
      access,
    );

    if (response.statusCode != 200) {
      Toaster.error('Failed to remove balance');
      return null;
    }

    final data = jsonDecode(response.body);
    if (data['success']) {
      final updatedFields = {
        "total_balance": data['results']['total_balance'].toString(),
        "spend_available": data['results']['spend_available'].toString(),
      };

      return await StorageUtilities().updateUser(updatedFields);
    } else {
      Toaster.error(data['message'] ?? 'Failed to remove balance');
      return null;
    }
  }

  Future<User?> resetBalance() async {
    final String? token = localStorage.getItem('token');

    if (token == null) {
      Toaster.error('User not authenticated');
      return null;
    }

    final access = jsonDecode(token)['access'];

    final response = await postMethod(
      'accounting/reset_balance/',
      true,
      {},
      access,
    );

    if (response.statusCode != 200) {
      Toaster.error('Failed to reset balance');
      return null;
    }

    final data = jsonDecode(response.body);
    if (data['success']) {
      final updatedFields = {
        "total_balance": "0",
        "spend_available": "0",
      };

      return await StorageUtilities().updateUser(updatedFields);
    } else {
      Toaster.error(data['message'] ?? 'Failed to reset balance');
      return null;
    }
  }
}
