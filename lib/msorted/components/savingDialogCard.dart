import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:msorted/authentication/cubit/user_cubit.dart';
import 'package:msorted/msorted/cubits/savings_cubit.dart';
import 'package:msorted/msorted/datasources/saving_wallet_remote_datasource.dart';
import 'package:msorted/msorted/models/savings_model.dart';
import 'package:msorted/utils/constants/colors.dart';
import 'package:msorted/utils/formatters/formatters.dart';
import 'package:msorted/utils/helpers/app_helpers.dart';
import 'package:msorted/utils/local_storage/storage_utilities.dart';

class SavingDialogCard extends StatefulWidget {
  const SavingDialogCard({super.key, required this.saving, required this.context});

  final Savings saving;
  final BuildContext context;

  @override
  State<SavingDialogCard> createState() => _SavingDialogCardState();
}

class _SavingDialogCardState extends State<SavingDialogCard> {
  final GlobalKey<FormState> formKey = GlobalKey<FormState>();
  final TextEditingController addedAmountController = TextEditingController();

  void _onSubmit() async {
    if (formKey.currentState!.validate()) {
      final updatedSaving = await SavingWalletsRemoteDatasourceImpl().updateSavingWallet(
          id: widget.saving.id.toString(), addedAmount: int.parse(addedAmountController.text));
      if (updatedSaving != null && widget.context.mounted) {
        widget.context.read<OnGoingSavingsCubit>().updateSavings(updatedSaving);
        widget.context.read<AllSavingsCubit>().updateSavings(updatedSaving);

        final userCubit = widget.context.read<UserCubit>();
        String newSpendAvailable =
            (double.parse(userCubit.state.spendAvailable) - double.parse(addedAmountController.text))
                .toString();

        userCubit.setSpendAvailable(newSpendAvailable);
        print(userCubit.state.spendAvailable);

        StorageUtilities().updateUser({'spend_available': newSpendAvailable});

        Navigator.of(context).pop();
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    addedAmountController.text = widget.saving.monthlyContri.split('.')[0];
    // Function to handle submission

    return AlertDialog(
      backgroundColor: Colors.white,
      title: Text('Add Savings to Wallet'),
      content: Container(
        width: double.maxFinite,
        child: Form(
          key: formKey,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(AppHelperFunctions.truncateText(widget.saving.savingTitle, 14),
                  style: Theme.of(context).textTheme.titleLarge),
              SizedBox(height: 10),
              Text(
                "Due ${AppFormatters.formateDateInString(widget.saving.dueDate)}",
                style: Theme.of(context).textTheme.labelLarge,
              ),
              SizedBox(height: 10),
              Text(
                  "Target: ${widget.saving.targetAmount.split('.')[0]} Achieved: ${widget.saving.targetAchived.split('.')[0]}",
                  style: Theme.of(context).textTheme.labelLarge),
              SizedBox(height: 10),
              LinearProgressIndicator(
                value: double.parse(widget.saving.targetAchived) / double.parse(widget.saving.targetAmount),
                minHeight: 8,
                borderRadius: BorderRadius.circular(10),
                backgroundColor: ColorPalate.primaryBG,
                color: ColorPalate.primaryColor,
              ),
              SizedBox(height: 10),
              Divider(color: Colors.grey.shade300, thickness: 0.5),
              Text(
                'Add Amount *',
                style: Theme.of(context).textTheme.labelLarge,
              ),
              SizedBox(height: 5),
              TextFormField(
                controller: addedAmountController,
                keyboardType: TextInputType.number,
                decoration: InputDecoration(
                  labelText: 'Enter Amount',
                  border: OutlineInputBorder(),
                ),
                validator: (value) {
                  final amount = double.tryParse(value ?? '');
                  if (amount == null || amount <= 0) {
                    return 'Enter a valid amount';
                  }
                  return null;
                },
              ),
            ],
          ),
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(context).pop(),
          child: Text('Close'),
        ),
        ElevatedButton(
          onPressed: _onSubmit,
          style: ElevatedButton.styleFrom(
            backgroundColor: ColorPalate.primaryColor,
            padding: EdgeInsets.symmetric(horizontal: 25, vertical: 15),
          ),
          child: Text('Add', style: TextStyle(color: Colors.white)),
        ),
      ],
    );
  }
}
