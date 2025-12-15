import 'dart:convert';

import 'package:http/http.dart' as http;
import 'package:localstorage/localstorage.dart';
import 'package:msorted/authentication/models/user_model.dart';
import 'package:msorted/utils/error_handling/toaster.dart';
import 'package:msorted/utils/helpers/api_helpers.dart';

class AuthRemoteDatasourceImpl {
  const AuthRemoteDatasourceImpl();

  Future<bool> sendOtp(String mobile) async {
    try {
      http.Response res = await postMethod('auth/send_otp/', false, {'mobile': mobile});
      final data = jsonDecode(res.body);

      if (data['success']) {
        return true;
      } else {
        Toaster.error(data['message']);
        return false;
      }
    } catch (e) {
      print('Error sending OTP: $e');
      Toaster.error('Failed to send OTP ');
      return false;
    }
  }

  Future<bool> resendOTP(String mobile) async {
    try {
      http.Response res = await postMethod('auth/resend_otp/', false, {'mobile': mobile});
      final data = jsonDecode(res.body);

      if (data['success']) {
        return true;
      } else {
        Toaster.error(data['message']);
        return false;
      }
    } catch (e) {
      print('Error resending OTP: $e');
      Toaster.error('Failed to send OTP');
      return false;
    }
  }

  Future<User?> verifyOtp(String mobile, String otp, bool isLogin,
      {String? firstName, String? lastName, String? email}) async {
    try {
      http.Response res = await postMethod(
          'auth/verify_otp/',
          false,
          isLogin
              ? {'mobile': mobile, 'otp': otp}
              : {
                  'mobile': mobile,
                  'otp': otp,
                  'first_name': firstName,
                  'last_name': lastName,
                  'email': email
                });
      final data = jsonDecode(res.body);

      if (data['success']) {
        localStorage.setItem(
            'token',
            jsonEncode({
              'access': data['results']['access'],
              'refresh': data['results']['refresh'],
            }));
        localStorage.setItem('user', jsonEncode(data['results']['user']));

        return User.fromJson(data['results']['user']);
      } else {
        Toaster.error(data['message']);
        return null;
      }
    } catch (e) {
      Toaster.error('OTP verification failed');
      return null;
    }
  }

  Future<void> logout() async {
    await Future.delayed(Duration(seconds: 1));
  }

  Future<void> signup(String email, String password) async {
    await Future.delayed(Duration(seconds: 1));
  }

  Future<User?> updateUser(Map<String, dynamic> updatedFields) async {
    try {
      final String? token = localStorage.getItem('token');

      if (token == null) {
        Toaster.error('User not authenticated');
        return null;
      }

      final access = jsonDecode(token)['access'];

      http.Response res = await postMethod('user/profile_update/', true, updatedFields, access);

      final data = jsonDecode(res.body);

      if (data['success']) {
        localStorage.setItem('user', jsonEncode(data['results']['user']));
        return User.fromJson(data['results']['user']);
      } else {
        return null;
      }
    } catch (e) {
      return null;
    }
  }
}
