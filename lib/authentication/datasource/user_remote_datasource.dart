import 'dart:convert';

import 'package:localstorage/localstorage.dart';

import 'package:msorted/utils/error_handling/toaster.dart';
import 'package:msorted/utils/helpers/api_helpers.dart';
import 'package:http/http.dart' as http;

class UserRemoteDatasourceImpl {
  const UserRemoteDatasourceImpl();

  Future<bool?> getHasCreatedAd() async {
    try {
      final String? token = localStorage.getItem('token');

      if (token == null) {
        Toaster.error('User not authenticated');
        return null;
      }

      final access = jsonDecode(token)['access'];

      http.Response res = await getMethod('user/has_create_ad/', true, access);

      final data = jsonDecode(res.body);

      if (data['success']) {
        print(data);
        return data['has_created_ad'] as bool;
      } else {
        return null;
      }
    } catch (e) {
      return null;
    }
  }
}
