import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:msorted/msorted/datasources/bills_remote_datasource.dart';
import 'package:msorted/msorted/screens/home.dart';
import 'package:msorted/utils/constants/colors.dart';
import 'package:msorted/utils/error_handling/toaster.dart';
import 'package:msorted/utils/helpers/app_helpers.dart';
import 'package:msorted/utils/payments/razorpay.dart';
import 'package:razorpay_flutter/razorpay_flutter.dart';

class MobileRechargeScreen extends StatefulWidget {
  const MobileRechargeScreen({Key? key}) : super(key: key);
  static const String routeName = '/mobile_recharge/';

  @override
  State<MobileRechargeScreen> createState() => _MobileRechargeScreenState();
}

class _MobileRechargeScreenState extends State<MobileRechargeScreen> {
  final _formKey = GlobalKey<FormState>();
  final _mobilePrepaidCategoryId = '5';
  final TextEditingController _mobileController = TextEditingController();
  final TextEditingController _amountController = TextEditingController();
  final TextEditingController _operatorNameController = TextEditingController();
  final TextEditingController _operatorIdController = TextEditingController();
  late RazorpayService razorpayService;

  Future<List<Map<String, dynamic>>> _loadCategoryOperators(String categoryId) async {
    // Load category operators from JSON file

    try {
      final String response = await DefaultAssetBundle.of(context)
          .loadString('assets/data/operator_lists/op_list_$categoryId.json');
      final Map<String, dynamic> data = await json.decode(response);

      // Assuming the JSON structure has a 'categories' array
      List<dynamic> operatorsJson = data['data'] ?? [];
      List<Map<String, dynamic>> operators = operatorsJson
          .map<Map<String, dynamic>>((operator) => {
                'id': operator['operator_id'],
                'name': operator['name'],
              })
          .toList();

      return operators;
    } catch (e) {
      debugPrint('Error loading operators: $e');
      return []; // Return empty list on error
    }
  }

  void handlePaymentSuccess(PaymentSuccessResponse response) async {
    print('razorpay response: $response');
    // Call Eko Pay bill API
    final res = await BillsRemoteDatasourceImpl().payBill(
      response.orderId!,
      _amountController.text,
      _mobileController.text,
      _mobileController.text,
      _operatorIdController.text,
    );

    if (res != null && res['success'] == true) {
      Toaster.success("Payment Successful: ${response.paymentId}");
      Navigator.pushNamed(context, mSortedHome.routeName);
    } else {
      print('Payment verification failed: $res');
      Toaster.error("Payment verification failed");
    }
  }

  void handlePaymentError(PaymentFailureResponse response) {
    print('razorpay error response: ${response.message})');
    Toaster.error("Payment Failed: ${response.code} - ${response.message}");
  }

  void handleExternalWallet(ExternalWalletResponse response) {
    Toaster.warning("External Wallet Selected: ${response.walletName}");
  }

  @override
  void initState() {
    razorpayService = RazorpayService(
      handlePaymentSuccess: handlePaymentSuccess,
      handlePaymentError: handlePaymentError,
      handleExternalWallet: handleExternalWallet,
    );

    super.initState();
  }

  @override
  void dispose() {
    _mobileController.dispose();
    _amountController.dispose();
    _operatorNameController.dispose();
    _operatorIdController.dispose();
    razorpayService.dispose();
    super.dispose();
  }

  void _recharge() {
    if (!_formKey.currentState!.validate()) {
      Toaster.error('Enter Valid Values');
      return;
    }
    razorpayService.createOrder(
      int.parse(_amountController.text),
      _operatorNameController.text,
      'Payment to ${_operatorNameController.text}',
      _mobileController.text,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Mobile Recharge'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Enter Your Details',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 20),
              FutureBuilder<List<Map<String, dynamic>>>(
                future: _loadCategoryOperators(_mobilePrepaidCategoryId),
                builder: (context, snapshot) {
                  if (snapshot.connectionState == ConnectionState.waiting) {
                    return const CircularProgressIndicator();
                  } else if (snapshot.hasError) {
                    return Text('Error: ${snapshot.error}');
                  } else if (!snapshot.hasData || snapshot.data!.isEmpty) {
                    return const Text('No operators available for this category');
                  } else {
                    return DropdownButtonFormField<String>(
                      value: _operatorNameController.text.isEmpty ? null : _operatorNameController.text,
                      decoration: const InputDecoration(
                        labelText: 'Select Operator',
                        border: OutlineInputBorder(),
                      ),
                      dropdownColor: Colors.white,
                      borderRadius: BorderRadius.all(Radius.circular(20)),
                      items: snapshot.data!.map((operator) {
                        return DropdownMenuItem<String>(
                          value: operator['name'],
                          child: Text(AppHelperFunctions.truncateText(operator['name'], 30)),
                          onTap: () {
                            setState(() {
                              _operatorNameController.text = operator['name'] ?? '';
                              _operatorIdController.text = operator['id'].toString();
                            });
                          },
                        );
                      }).toList(),
                      onChanged: (_) {},
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return 'Please select operator';
                        }
                        return null;
                      },
                    );
                  }
                },
              ),
              SizedBox(height: 15),
              TextFormField(
                controller: _mobileController,
                keyboardType: TextInputType.phone,
                decoration: InputDecoration(
                  hintText: 'Enter mobile number',
                  labelText: 'Mobile Number',
                  border: OutlineInputBorder(),
                  prefixIcon: const Icon(Icons.phone_android),
                ),
                validator: (value) {
                  if (value == null || value.isEmpty || value.length != 10) {
                    return 'Enter a valid 10-digit number';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 15),
              TextFormField(
                controller: _amountController,
                keyboardType: TextInputType.number,
                decoration: InputDecoration(
                  hintText: 'Enter Plan amount',
                  labelText: 'Plan Amount',
                  border: OutlineInputBorder(),
                  prefixIcon: const Icon(Icons.currency_rupee),
                ),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Enter Plan amount';
                  }
                  if (double.tryParse(value) == null || double.parse(value) <= 0) {
                    return 'Enter a valid Plan amount';
                  }
                  return null;
                },
              ),
              SizedBox(height: 30),
              ElevatedButton(
                onPressed: _recharge,
                style: ElevatedButton.styleFrom(
                  backgroundColor: ColorPalate.primaryColor,
                  minimumSize: const Size(double.infinity, 50),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8),
                  ),
                ),
                child: const Text(
                  'Recharge Now',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
