import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:localstorage/localstorage.dart';
import 'package:msorted/msorted/models/bills_model.dart';
import 'package:msorted/msorted/screens/home.dart';
import 'package:msorted/utils/constants/colors.dart';
import 'package:msorted/utils/constants/sizes.dart';
import 'package:msorted/utils/error_handling/toaster.dart';
import 'package:msorted/utils/helpers/app_helpers.dart';

class AddBillOperatorScreen extends StatefulWidget {
  const AddBillOperatorScreen({super.key});

  static const String routeName = '/add_bill_operator/';

  @override
  State<AddBillOperatorScreen> createState() => _AddBillOperatorScreenState();
}

class _AddBillOperatorScreenState extends State<AddBillOperatorScreen> {
  final _formKey = GlobalKey<FormState>();
  final _operatorNameController = TextEditingController();
  final _operatorIdController = TextEditingController();
  final _billCategoryController = TextEditingController();
  final _billCategoryIdController = TextEditingController();

  final _utilityAccNoController = TextEditingController();
  final _phoneNumberController = TextEditingController();
  final _registeredNameController = TextEditingController();
  final _amountController = TextEditingController();
  final _billDateController = TextEditingController();
  final _dueDateController = TextEditingController();

  @override
  void dispose() {
    _operatorNameController.dispose();
    _operatorIdController.dispose();
    _billCategoryController.dispose();
    _billCategoryIdController.dispose();
    _utilityAccNoController.dispose();
    _phoneNumberController.dispose();
    _registeredNameController.dispose();
    _amountController.dispose();
    _billDateController.dispose();
    _dueDateController.dispose();
    super.dispose();
  }

  Future<void> _saveBill() async {
    if (_formKey.currentState!.validate()) {
      final newBillOp = BillOperator(
        operatorName: _operatorNameController.text,
        operatorId: _operatorIdController.text,
        billCategory: _billCategoryController.text,
        billCategoryId: _billCategoryIdController.text,
        utilityAccNo: _utilityAccNoController.text,
        phoneNumber: _phoneNumberController.text,
        registeredName: _registeredNameController.text,
      );

      final billOperators = json.decode(localStorage.getItem('bill_operators') ?? '[]');
      billOperators.add(newBillOp.toJson());

      localStorage.setItem('bill_operators', json.encode(billOperators));

      Toaster.success('Biller Added Successfully');

      if (mounted) {
        Navigator.pushNamed(context, mSortedHome.routeName);
      }
    }
  }

  Future<List<Map<String, dynamic>>> _loadBillCategories() async {
    // Load bill categories from JSON file
    try {
      final String response = await DefaultAssetBundle.of(context).loadString('assets/data/op_category.json');
      final Map<String, dynamic> data = await json.decode(response);

      // Assuming the JSON structure has a 'categories' array
      List<dynamic> categoriesJson = data['data'] ?? [];
      List<Map<String, dynamic>> categories = categoriesJson
          .map<Map<String, dynamic>>((category) => {
                'id': category['operator_category_id'],
                'name': category['operator_category_name'],
              })
          .toList();

      return categories;
    } catch (e) {
      debugPrint('Error loading bill categories: $e');
      return []; // Return empty list on error
    }
  }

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

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: ColorPalate.whiteBG,
      appBar: AppBar(
        title: const Text(
          'Add New Bill',
          style: TextStyle(color: ColorPalate.heading, fontWeight: FontWeight.bold),
        ),
        backgroundColor: ColorPalate.whiteBG,
        iconTheme: const IconThemeData(color: ColorPalate.heading),
      ),
      body: Container(
        padding: EdgeInsets.all(AppSizes.defaultSpace),
        decoration: BoxDecoration(color: ColorPalate.whiteBG),
        child: Form(
          key: _formKey,
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Enter Bill Details',
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 20),
                FutureBuilder<List<Map<String, dynamic>>>(
                  future: _loadBillCategories(),
                  builder: (context, snapshot) {
                    if (snapshot.connectionState == ConnectionState.waiting) {
                      return const CircularProgressIndicator();
                    } else if (snapshot.hasError) {
                      return Text('Error: ${snapshot.error}');
                    } else if (!snapshot.hasData || snapshot.data!.isEmpty) {
                      return const Text('No categories available');
                    } else {
                      return DropdownButtonFormField<String>(
                        value: _billCategoryController.text.isEmpty ? null : _billCategoryController.text,
                        decoration: const InputDecoration(
                          labelText: 'Select Bill Category',
                          border: OutlineInputBorder(),
                        ),
                        dropdownColor: Colors.white,
                        borderRadius: BorderRadius.all(Radius.circular(20)),
                        items: snapshot.data!.map((category) {
                          return DropdownMenuItem<String>(
                            value: category['name'],
                            child: Text(AppHelperFunctions.truncateText(category['name'], 30)),
                            onTap: () {
                              setState(() {
                                _billCategoryController.text = category['name'] ?? '';
                                _billCategoryIdController.text = category['id'].toString();
                                _operatorIdController.text = '';
                                _operatorNameController.text = '';
                              });
                            },
                          );
                        }).toList(),
                        onChanged: (_) {},
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return 'Please select bill category';
                          }
                          return null;
                        },
                      );
                    }
                  },
                ),
                const SizedBox(height: 15),
                if (_billCategoryIdController.text.isNotEmpty)
                  FutureBuilder<List<Map<String, dynamic>>>(
                    future: _loadCategoryOperators(_billCategoryIdController.text),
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
                const SizedBox(height: 15),
                TextFormField(
                  controller: _utilityAccNoController,
                  decoration: const InputDecoration(
                    labelText: 'Utility Account Number',
                    border: OutlineInputBorder(),
                  ),
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'Please enter utility account number';
                    }
                    return null;
                  },
                ),
                const SizedBox(height: 15),
                TextFormField(
                  controller: _phoneNumberController,
                  decoration: const InputDecoration(
                    labelText: 'Registered Phone Number',
                    border: OutlineInputBorder(),
                  ),
                  keyboardType: TextInputType.phone,
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'Please enter phone number';
                    }
                    return null;
                  },
                ),
                const SizedBox(height: 15),
                TextFormField(
                  controller: _registeredNameController,
                  decoration: const InputDecoration(
                    labelText: 'Registered Name',
                    border: OutlineInputBorder(),
                  ),
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'Please enter registered name';
                    }
                    return null;
                  },
                ),
                const SizedBox(height: 30),
                ElevatedButton(
                  onPressed: _saveBill,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: ColorPalate.primaryColor,
                    minimumSize: const Size(double.infinity, 50),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                  ),
                  child: const Text(
                    'Add Bill ',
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
      ),
    );
  }
}
