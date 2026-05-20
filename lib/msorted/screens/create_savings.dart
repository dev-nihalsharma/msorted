import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:localstorage/localstorage.dart';
import 'package:msorted/authentication/cubit/user_cubit.dart';
import 'package:msorted/authentication/models/user_model.dart';
import 'package:msorted/msorted/cubits/savings_cubit.dart';
import 'package:msorted/msorted/datasources/saving_wallet_remote_datasource.dart';
import 'package:msorted/msorted/models/savings_model.dart';
import 'package:msorted/utils/constants/sizes.dart';

class CreateSavings extends StatefulWidget {
  const CreateSavings({super.key});

  static const String routeName = '/msorted/create-savings';

  @override
  State<CreateSavings> createState() => _CreateSavingsState();
}

class _CreateSavingsState extends State<CreateSavings> {
  final _formKey = GlobalKey<FormState>();
  final TextEditingController _titleController = TextEditingController();
  final TextEditingController _targetAmountController = TextEditingController();
  final TextEditingController _targetDateController = TextEditingController();
  final TextEditingController _monthlyContriController = TextEditingController();

  DateTime? _selectedDate;

  @override
  void dispose() {
    _titleController.dispose();
    _targetAmountController.dispose();
    _targetDateController.dispose();
    _monthlyContriController.dispose();
    super.dispose();
  }

  void _pickDate() async {
    final now = DateTime.now();
    final picked = await showDatePicker(
      context: context,
      initialDate: now,
      firstDate: now,
      lastDate: DateTime(now.year + 10),
    );
    if (picked != null) {
      setState(() {
        _selectedDate = picked;
        _targetDateController.text =
            "${picked.year}-${picked.month.toString().padLeft(2, '0')}-${picked.day.toString().padLeft(2, '0')}";
        _suggestMonthlyContri();
      });
    }
  }

  void _suggestMonthlyContri() {
    final targetAmount = double.tryParse(_targetAmountController.text);
    if (_selectedDate != null && targetAmount != null && targetAmount > 0) {
      final now = DateTime.now();
      final months = (_selectedDate!.year - now.year) * 12 + (_selectedDate!.month - now.month);
      if (months > 0) {
        final monthly = (targetAmount / months).ceil();
        _monthlyContriController.text = monthly.toString();
      }
    }
  }

  Future<void> _submit() async {
    if (_formKey.currentState?.validate() ?? false) {
      // Replace with your actual remote datasource call
      final results = await SavingWalletsRemoteDatasourceImpl().createSavingWallet(
        _titleController.text,
        double.parse(_targetAmountController.text),
        _selectedDate!,
        double.parse(_monthlyContriController.text),
      );

      if (results != null) {
        final updatedUser = results['user'];
        final updatedSavings = Savings.fromJson(results['saving_wallet']);
        // Assuming you have a SavingsCubit to update the state
        context
            .read<OnGoingSavingsCubit>()
            .setSavings([...context.read<OnGoingSavingsCubit>().state, updatedSavings]);
        context
            .read<AllSavingsCubit>()
            .setSavings([...context.read<AllSavingsCubit>().state, updatedSavings]);

        print(updatedUser);
        context.read<UserCubit>().setUser(User.fromJson(updatedUser));
        localStorage.setItem('user', jsonEncode(updatedUser));

        Navigator.of(context).pop();
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Create Savings'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(AppSizes.defaultSpace),
        child: Form(
          key: _formKey,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Column(
                children: [
                  TextFormField(
                    controller: _titleController,
                    decoration: const InputDecoration(
                      labelText: 'Saving Title',
                      border: OutlineInputBorder(),
                    ),
                    validator: (value) => value == null || value.isEmpty ? 'Enter a title' : null,
                  ),
                  const SizedBox(height: AppSizes.spaceBtwInputFields),
                  TextFormField(
                    controller: _targetAmountController,
                    keyboardType: TextInputType.number,
                    decoration: const InputDecoration(
                      labelText: 'Target Amount',
                      border: OutlineInputBorder(),
                    ),
                    validator: (value) {
                      final amount = double.tryParse(value ?? '');
                      if (amount == null || amount <= 0) {
                        return 'Enter a valid amount';
                      }
                      return null;
                    },
                    onChanged: (_) => _suggestMonthlyContri(),
                  ),
                  const SizedBox(height: AppSizes.spaceBtwInputFields),
                  TextFormField(
                    controller: _targetDateController,
                    readOnly: true,
                    decoration: const InputDecoration(
                      labelText: 'Target Date',
                      border: OutlineInputBorder(),
                      suffixIcon: Icon(Icons.calendar_today),
                    ),
                    onTap: _pickDate,
                    validator: (value) => value == null || value.isEmpty ? 'Select a date' : null,
                  ),
                  const SizedBox(height: AppSizes.spaceBtwInputFields),
                  if (_monthlyContriController.text.isNotEmpty)
                    Padding(
                      padding: const EdgeInsets.only(bottom: AppSizes.spaceBtwInputFields),
                      child: Row(
                        children: [
                          const Icon(Icons.info_outline, color: Colors.blue, size: 20),
                          const SizedBox(width: 8),
                          Expanded(
                            child: Text(
                              'Estimated monthly contribution: ₹${_monthlyContriController.text}',
                              style: Theme.of(context).textTheme.bodyMedium?.copyWith(color: Colors.blue),
                            ),
                          ),
                        ],
                      ),
                    ),
                  TextFormField(
                    controller: _monthlyContriController,
                    keyboardType: TextInputType.number,
                    decoration: const InputDecoration(
                      labelText: 'Monthly Contribution',
                      border: OutlineInputBorder(),
                    ),
                    validator: (value) {
                      final amount = double.tryParse(value ?? '');
                      if (amount == null || amount <= 0) {
                        return 'Enter a valid monthly contribution';
                      }
                      return null;
                    },
                  ),
                  const SizedBox(height: AppSizes.spaceBtwItems),
                ],
              ),
              Column(
                children: [
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      onPressed: _submit,
                      child: const Text('Create'),
                    ),
                  ),
                  const SizedBox(
                    height: AppSizes.defaultSpace,
                  ),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 10),
                    child: Text(
                      'Saving Wallet will be Virtual and will not participate in any actual transaction',
                      style: Theme.of(context).textTheme.labelMedium,
                      textAlign: TextAlign.center,
                    ),
                  ),
                  SizedBox(
                    height: AppSizes.defaultSpace * 2,
                  )
                ],
              )
            ],
          ),
        ),
      ),
    );
  }
}
