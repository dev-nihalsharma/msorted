import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:msorted/authentication/cubit/user_cubit.dart';
import 'package:msorted/msorted/cubits/savings_cubit.dart';
import 'package:msorted/msorted/datasources/saving_wallet_remote_datasource.dart';
import 'package:msorted/utils/constants/colors.dart';
import 'package:msorted/utils/constants/sizes.dart';
import 'package:msorted/utils/local_storage/storage_utilities.dart';

class CreateSavings extends StatefulWidget {
  const CreateSavings({super.key, required this.id});

  static const String routeName = '/msorted/create-savings';
  final String id;

  @override
  State<CreateSavings> createState() => _CreateSavingsState();
}

class _CreateSavingsState extends State<CreateSavings> {
  final _formKey = GlobalKey<FormState>();
  final TextEditingController _titleController = TextEditingController();
  final TextEditingController _targetAmountController = TextEditingController();
  final TextEditingController _targetDateController = TextEditingController();
  final TextEditingController _monthlyContriController = TextEditingController();
  final TextEditingController _addedAmountController = TextEditingController();

  DateTime? _selectedDate;
  bool isEditEnabled = false;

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
      final updatedSaving = await SavingWalletsRemoteDatasourceImpl().updateSavingWallet(
          id: widget.id,
          savingTitle: _titleController.text,
          targetAmount: int.parse(_targetAmountController.text),
          targetDate: _selectedDate,
          monthlyContri: int.parse(_monthlyContriController.text),
          addedAmount: int.parse(_addedAmountController.text));

      if (updatedSaving != null && mounted) {
        // Assuming you have a SavingsCubit to update the state
        context.read<OnGoingSavingsCubit>().updateSavings(updatedSaving);
        context.read<AllSavingsCubit>().updateSavings(updatedSaving);

        String newSpendAvailable = (double.parse(context.watch<UserCubit>().state.spendAvailable) -
                double.parse(_addedAmountController.text))
            .toString();

        StorageUtilities().updateUser({'spend_available': newSpendAvailable});

        context.read<UserCubit>().setSpendAvailable(newSpendAvailable);

        Navigator.of(context).pop();
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Saving Wallet Details'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(AppSizes.defaultSpace),
        child: Form(
          key: _formKey,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  TextFormField(
                    enabled: isEditEnabled,
                    controller: _titleController,
                    decoration: const InputDecoration(
                      labelText: 'Saving Title',
                      border: OutlineInputBorder(),
                    ),
                    validator: (value) => value == null || value.isEmpty ? 'Enter a title' : null,
                  ),
                  const SizedBox(height: AppSizes.spaceBtwInputFields),
                  TextFormField(
                    enabled: isEditEnabled,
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
                    enabled: isEditEnabled,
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
                    enabled: isEditEnabled,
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
                  GestureDetector(
                    onTap: () {
                      setState(() {
                        isEditEnabled = true;
                      });
                    },
                    child: Row(
                      children: [
                        Icon(Icons.edit, size: 18, color: ColorPalate.blue),
                        Text(
                          'Edit',
                          style: TextStyle(
                              fontSize: 12,
                              decoration: TextDecoration.underline,
                              decorationColor: ColorPalate.blue,
                              color: ColorPalate.blue),
                        )
                      ],
                    ),
                  ),
                  const SizedBox(height: AppSizes.spaceBtwItems),
                  TextFormField(
                    controller: _addedAmountController,
                    keyboardType: TextInputType.number,
                    decoration: const InputDecoration(
                      labelText: 'Add Amount',
                      border: OutlineInputBorder(),
                    ),
                    validator: (value) {
                      final amount = double.tryParse(value ?? '');
                      if (amount == null || amount <= 0) {
                        return 'Enter a valid Amount';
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
                      child: const Text('Update'),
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
