import 'dart:convert';
import 'package:localstorage/localstorage.dart';

import 'package:msorted/msorted/models/savings_model.dart';
import 'package:msorted/utils/error_handling/toaster.dart';
import 'package:msorted/utils/helpers/api_helpers.dart';

class SavingWalletsRemoteDatasourceImpl {
  const SavingWalletsRemoteDatasourceImpl();

  Future<Map<String, dynamic>?> createSavingWallet(
    String savingTitle,
    double targetAmount,
    DateTime targetDate,
    double monthlyContri,
  ) async {
    final String? token = localStorage.getItem('token');

    if (token == null) {
      Toaster.error('User not authenticated');
      return null;
    }

    final access = jsonDecode(token)['access'];

    print(targetDate.toString());

    final response = await postMethod(
      'savings/',
      true,
      {
        'saving_title': savingTitle,
        'target_amount': targetAmount,
        'target_date': targetDate.toIso8601String().substring(0, 10), // Format to YYYY-MM-DD
        'monthly_contri': monthlyContri,
      },
      access,
    );

    if (response.statusCode != 200) {
      Toaster.error('Failed to create savings');
      return null;
    }

    final data = jsonDecode(response.body);
    if (data['success']) {
      final results = data['results'];

      return results;
    } else {
      Toaster.error(data['message'] ?? 'Failed to create savings');
      return null;
    }
  }

  Future<Savings?> updateSavingWallet({
    String id = '',
    String? savingTitle,
    int? targetAmount,
    DateTime? targetDate,
    int? monthlyContri,
    int? addedAmount,
  }) async {
    final String? token = localStorage.getItem('token');

    if (token == null) {
      Toaster.error('User not authenticated');
      return null;
    }

    final access = jsonDecode(token)['access'];

    Map<String, dynamic> updatedFields = {};

    if (savingTitle != null) updatedFields['saving_title'] = savingTitle;
    if (targetAmount != null) updatedFields['target_amount'] = targetAmount;
    if (targetDate != null) updatedFields['saving_title'] = targetDate.toIso8601String().substring(0, 10);
    if (monthlyContri != null) updatedFields['monthly_contri'] = monthlyContri;
    if (addedAmount != null) updatedFields['added_amount'] = addedAmount;

    final response = await postMethod(
      'savings/update_savings/$id/',
      true,
      updatedFields,
      access,
    );

    if (response.statusCode != 200) {
      Toaster.error('Failed to update savings');
      return null;
    }
    final data = jsonDecode(response.body);
    if (data['success']) {
      return Savings.fromJson(data['results']);
    } else {
      Toaster.error(data['message'] ?? 'Failed to update savings');
      return null;
    }
  }

  Future<void> deleteSavingWallet(int id) async {
    final String? token = localStorage.getItem('token');

    if (token == null) {
      Toaster.error('User not authenticated');
      return;
    }

    final access = jsonDecode(token)['access'];

    final response = await deleteMethod(
      'savings/$id/',
      true,
      access,
    );

    if (response.statusCode != 200) {
      Toaster.error('Failed to delete savings');
    } else {
      Toaster.success('Savings deleted successfully');
    }
    return;
  }

  Future<List<Savings>?> listOngoingSavings() async {
    final String? token = localStorage.getItem('token');

    if (token == null) {
      Toaster.error('User not authenticated');
      return null;
    }

    final access = jsonDecode(token)['access'];

    final response = await getMethod(
      'savings/',
      true,
      access,
    );

    if (response.statusCode != 200) {
      Toaster.error('Failed to fetch savings');
      return null;
    }

    final data = jsonDecode(response.body);

    if (data['success']) {
      final savingsList = (data['results'] as List).map((item) => Savings.fromJson(item)).toList();
      return savingsList;
    } else {
      Toaster.error(data['message'] ?? 'Failed to fetch savings');
      return null;
    }
  }

  Future<List<Savings>?> listAllSavings() async {
    final String? token = localStorage.getItem('token');

    if (token == null) {
      Toaster.error('User not authenticated');
      return null;
    }

    final access = jsonDecode(token)['access'];

    final response = await getMethod(
      'savings/list_all/',
      true,
      access,
    );

    if (response.statusCode != 200) {
      Toaster.error('Failed to fetch savings');
      return null;
    }

    final data = jsonDecode(response.body);
    if (data['success']) {
      final savingsList = (data['results'] as List).map((item) => Savings.fromJson(item)).toList();
      return savingsList;
    } else {
      Toaster.error(data['message'] ?? 'Failed to fetch savings');
      return null;
    }
  }
}
