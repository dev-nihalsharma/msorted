import 'dart:convert';

import 'package:geolocator/geolocator.dart';
import 'package:localstorage/localstorage.dart';
import 'package:msorted/msorted/models/bills_model.dart';
import 'package:msorted/utils/error_handling/toaster.dart';
import 'package:msorted/utils/helpers/api_helpers.dart';
import 'package:http/http.dart' as http;

class BillsRemoteDatasourceImpl {
  Future<List<Bills>?> listBills() async {
    final String? token = localStorage.getItem('token');
    final billOperators = json.decode(localStorage.getItem('bill_operators') ?? '[]');
    LocationPermission permission;

    if (token == null) {
      Toaster.error('User not authenticated');
      return null;
    }

    final access = jsonDecode(token)['access'];

    permission = await Geolocator.checkPermission();
    if (permission == LocationPermission.denied) {
      permission = await Geolocator.requestPermission();
      if (permission == LocationPermission.denied) {
        Toaster.error('Location permissions are denied');
        return null;
      }
    }

    // Get user's location
    String latlong = '';
    try {
      final position = await Geolocator.getCurrentPosition();
      latlong = '${position.latitude},${position.longitude}';
    } catch (e) {
      print('Error getting location: $e');
    }

    // Get device IP address
    String source_ip = '';
    try {
      final ipResponse = await http.get(Uri.parse('https://api.ipify.org'));
      if (ipResponse.statusCode == 200) {
        source_ip = ipResponse.body;
      }
    } catch (e) {
      print('Error getting IP address: $e');
    }

    final response = await postMethod(
      'bills/fetch_bills/',
      true,
      {'bill_operators': billOperators, 'source_ip': source_ip, 'latlong': latlong},
      access,
    );

    if (response.statusCode != 200) {
      Toaster.error('Failed to fetch Bills');
      return null;
    }

    final data = jsonDecode(response.body);

    if (data['success']) {
      final billsList = (data['results'] as List).map((item) => Bills.fromJson(item)).toList();
      return billsList;
    } else {
      Toaster.error(data['message'] ?? 'Failed to fetch bills');
      return null;
    }
  }

  Future<Map<String, dynamic>?> payBill(String billId, String amount, String utilityAccNo,
      String confirmationMobileNo, String operatorId) async {
    final String? token = localStorage.getItem('token');
    LocationPermission permission;

    if (token == null) {
      Toaster.error('User not authenticated');
      return null;
    }

    final access = jsonDecode(token)['access'];

    permission = await Geolocator.checkPermission();
    if (permission == LocationPermission.denied) {
      permission = await Geolocator.requestPermission();
      if (permission == LocationPermission.denied) {
        Toaster.error('Location permissions are denied');
        return null;
      }
    }

    // Get user's location
    String latlong = '';
    try {
      final position = await Geolocator.getCurrentPosition();
      latlong = '${position.latitude},${position.longitude}';
    } catch (e) {
      print('Error getting location: $e');
    }

    // Get device IP address
    String source_ip = '';
    try {
      final ipResponse = await http.get(Uri.parse('https://api.ipify.org'));
      if (ipResponse.statusCode == 200) {
        source_ip = ipResponse.body;
      }
    } catch (e) {
      print('Error getting IP address: $e');
    }

    final response = await postMethod(
      'bills/pay_bill/',
      true,
      {
        'bill_id': billId,
        'amount': amount,
        'source_ip': source_ip,
        'latlong': latlong,
        'utility_acc_no': utilityAccNo,
        'confirmation_mobile_no': confirmationMobileNo,
        'operator_id': operatorId
      },
      access,
    );

    if (response.statusCode != 200) {
      Toaster.error('Failed to pay bill');
      return null;
    }

    final data = jsonDecode(response.body);

    print('Pay Bill Response: $data');

    if (data['success']) {
      Toaster.success('Bill paid successfully');
      return data;
    } else {
      Toaster.error(data['message'] ?? 'Failed to pay bill');
      return null;
    }
  }
}
