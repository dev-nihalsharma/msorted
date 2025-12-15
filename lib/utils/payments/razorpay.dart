import 'dart:convert';

import 'package:flutter_dotenv/flutter_dotenv.dart';

import 'package:msorted/utils/error_handling/toaster.dart';
import 'package:razorpay_flutter/razorpay_flutter.dart';
import 'package:http/http.dart' as http;

class RazorpayService {
  final Razorpay _razorpay = Razorpay();

  final Function handlePaymentSuccess;
  final Function handlePaymentError;
  final Function handleExternalWallet;

  RazorpayService({
    required this.handlePaymentSuccess,
    required this.handlePaymentError,
    required this.handleExternalWallet,
  }) {
    _razorpay.on(Razorpay.EVENT_PAYMENT_SUCCESS, handlePaymentSuccess);
    _razorpay.on(Razorpay.EVENT_PAYMENT_ERROR, handlePaymentError);
    _razorpay.on(Razorpay.EVENT_EXTERNAL_WALLET, handleExternalWallet);
  }

  Future<dynamic> createOrder(
    int amount,
    String name,
    String description,
    String contact,
  ) async {
    var mapHeader = <String, String>{};
    mapHeader['Authorization'] =
        "Basic ${base64Encode(utf8.encode('${dotenv.env['RAZORPAY_KEY_ID']}:${dotenv.env['RAZORPAY_KEY_SECRET']}'))}";
    mapHeader['Content-Type'] = "application/json";
    var map = <String, dynamic>{};

    final receiptId = "rcptid_${DateTime.now().millisecondsSinceEpoch}";

    map['amount'] = amount * 100;
    map['currency'] = "INR";
    map['receipt'] = receiptId;

    var response = await http.post(Uri.https("api.razorpay.com", "/v1/orders"),
        headers: mapHeader, body: jsonEncode(map));

    print('order creation response: ${response.body}');

    if (response.statusCode == 200) {
      RazorpayOrderResponse data = RazorpayOrderResponse.fromJson(json.decode(response.body));
      openCheckout(data, name, description, contact);
    } else {
      Toaster.error("Something went wrong!");
    }
  }

  void openCheckout(RazorpayOrderResponse data, String name, String description, String contact) {
    var options = {
      'key': dotenv.env['RAZORPAY_KEY_ID'],
      'amount': data.amount * 100,
      'currency': data.currency,
      'name': name,
      'description': description,
      'order_id': data.id,
      'timeout': 600,
      'prefill': {'contact': contact},
    };

    try {
      _razorpay.open(options);
    } catch (e) {
      print(e.toString());
    }
  }

  void dispose() {
    _razorpay.clear();
  }
}

class RazorpayOrderResponse {
  String id;
  String entity;
  int amount;
  int amountPaid;
  int amountDue;
  String currency;
  String receipt;
  String offerId;
  String status;
  int attempts;
  List<dynamic> notes;
  int createdAt;

  RazorpayOrderResponse({
    required this.id,
    required this.entity,
    required this.amount,
    required this.amountPaid,
    required this.amountDue,
    required this.currency,
    required this.receipt,
    required this.offerId,
    required this.status,
    required this.attempts,
    required this.notes,
    required this.createdAt,
  });

  factory RazorpayOrderResponse.fromJson(Map<String, dynamic> json) {
    return RazorpayOrderResponse(
      id: json['id'],
      entity: json['entity'],
      amount: json['amount'],
      amountPaid: json['amount_paid'],
      amountDue: json['amount_due'],
      currency: json['currency'],
      receipt: json['receipt'],
      offerId: json['offer_id'] ?? '',
      status: json['status'],
      attempts: json['attempts'],
      notes: json['notes'] ?? [],
      createdAt: json['created_at'],
    );
  }
}
