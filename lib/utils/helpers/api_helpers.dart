import 'dart:convert';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:http/http.dart' as http;
import 'package:localstorage/localstorage.dart';
import 'package:msorted/utils/error_handling/toaster.dart';

final apiEndpoint = dotenv.env['API_ENDPOINT'];
final unAuthHeader = {
  'Content-Type': 'application/json',
};
Map<String, String> authHeader(String? access) => {
      'Content-Type': 'application/json',
      'Authorization': 'Bearer $access',
    };

Future<http.Response> postMethod(String route, bool isAuth, dynamic body, [String? access]) async {
  final res = await http.post(Uri.parse('$apiEndpoint/$route'),
      headers: isAuth ? authHeader(access) : unAuthHeader, body: JsonEncoder().convert(body));

  if (res.statusCode == 401) {
    final token = localStorage.getItem('token');
    if (token == null) {
      Toaster.error('User not authenticated');
      // Navigate to auth screen
    }
    final refresh = jsonDecode(token!)['refresh'];

    final refreshResponse = await postMethod('token/refresh/', false, {'refresh': refresh});

    if (refreshResponse.statusCode == 200) {
      final newAccess = jsonDecode(refreshResponse.body)['access'];
      localStorage.setItem('token', jsonEncode({'access': newAccess, 'refresh': refresh}));
      return postMethod(route, isAuth, body, newAccess);
    }
  }
  return res;
}

Future<http.Response> putMethod(String route, bool isAuth, dynamic body, [String? access]) async {
  return http.put(Uri.parse('$apiEndpoint/$route'),
      headers: isAuth ? authHeader(access!) : unAuthHeader, body: JsonEncoder().convert(body));
}

Future<http.Response> getMethod(String route, bool isAuth, [String? access]) async {
  final res =
      await http.get(Uri.parse('$apiEndpoint/$route'), headers: isAuth ? authHeader(access!) : unAuthHeader);

  if (res.statusCode == 401) {
    final token = localStorage.getItem('token');
    if (token == null) {
      Toaster.error('User not authenticated');
    }
    final access = jsonDecode(token!)['access'];
    final refresh = jsonDecode(token)['refresh'];

    final refreshResponse = await postMethod('token/refresh/', false, {'refresh': refresh});

    print(refreshResponse.body);
    if (refreshResponse.statusCode == 200) {
      localStorage.setItem(
          'token', jsonEncode({'access': jsonDecode(refreshResponse.body)['access'], 'refresh': refresh}));
      return postMethod(route, isAuth, access);
    }
  }
  return res;
}

Future<http.Response> deleteMethod(String route, bool isAuth, [String? access]) async {
  return http.delete(Uri.parse('$apiEndpoint/$route'), headers: isAuth ? authHeader(access!) : unAuthHeader);
}
