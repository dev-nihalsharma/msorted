import 'dart:convert';

import 'package:localstorage/localstorage.dart';
import 'package:msorted/msorted/models/transactions_model.dart';
import 'package:msorted/utils/constants/types.dart';
import 'package:msorted/utils/error_handling/toaster.dart';
import 'package:msorted/utils/helpers/api_helpers.dart';
import 'package:msorted/utils/helpers/app_helpers.dart';

class TransactionRemoteDatasourceImpl {
  const TransactionRemoteDatasourceImpl();

  Future<List<Transactions>?> listAllTransactions() async {
    final String? token = localStorage.getItem('token');

    if (token == null) {
      Toaster.error('User not authenticated');
      return null;
    }

    final access = jsonDecode(token)['access'];

    final response = await getMethod(
      'transactions/',
      true,
      access,
    );

    if (response.statusCode != 200) {
      Toaster.error('Failed to fetch transactions');
      return null;
    }

    final data = jsonDecode(response.body);

    if (data['success']) {
      final transactionsList = (data['results'] as List).map((item) => Transactions.fromJson(item)).toList();
      return transactionsList;
    } else {
      Toaster.error(data['message'] ?? 'Failed to fetch transactions');
      return null;
    }
  }

  Future<List<TransactionRecord>?> listAllTransactionRecords(String range) async {
    print(range);
    final access = AppHelperFunctions.getAccessToken();

    if (access == null) {
      Toaster.error('User not authenticated');
      return null;
    }

    final response = await getMethod(
      'transactions/transaction_records/?range=$range',
      true,
      access,
    );

    print('Response status code: ${response.statusCode}');

    if (response.statusCode != 200) {
      Toaster.error('Failed to fetch transaction records');
      return null;
    }

    final data = jsonDecode(response.body);

    if (data['success']) {
      final recordsList = (data['results'] as List).map((item) => TransactionRecord.fromJson(item)).toList();
      return recordsList;
    } else {
      Toaster.error(data['message'] ?? 'Failed to fetch transaction records');
      return null;
    }
  }
}
