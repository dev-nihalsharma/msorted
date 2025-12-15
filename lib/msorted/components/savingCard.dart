import 'package:flutter/material.dart';
import 'package:msorted/msorted/components/savingDialogCard.dart';
import 'package:msorted/msorted/models/savings_model.dart';
import 'package:msorted/utils/formatters/formatters.dart';
import 'package:msorted/utils/helpers/app_helpers.dart';

class SavingCard extends StatelessWidget {
  final Savings? savingWallet;

  const SavingCard({
    super.key,
    required this.savingWallet,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(10),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(10),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                savingWallet != null ? savingWallet!.savingTitle : 'Untitled Saving',
                style: Theme.of(context).textTheme.labelLarge,
              ),
              GestureDetector(
                  onTap: () {
                    showDialog(
                      context: context,
                      builder: (BuildContext c) {
                        return SavingDialogCard(saving: savingWallet!, context: context);
                      },
                    );
                  },
                  child: Icon(
                    Icons.add,
                    size: 12,
                  ))
            ],
          ),
          SizedBox(height: 0),
          Text(
            "₹ ${savingWallet != null ? savingWallet!.monthlyContri.split('.')[0] : '0'}",
            style: Theme.of(context).textTheme.titleLarge,
          ),
          SizedBox(height: 0),
          Text(
            "Due ${AppFormatters.formateDateInString(savingWallet?.dueDate)}",
            style: Theme.of(context).textTheme.labelLarge,
          ),
          SizedBox(height: 2),
          LinearProgressIndicator(
            value: savingWallet != null
                ? double.parse(savingWallet!.targetAchived) / double.parse(savingWallet!.targetAmount)
                : 0,
            minHeight: 8,
            borderRadius: BorderRadius.circular(10),
            backgroundColor: AppHelperFunctions.getRandomBGColor(),
            color: AppHelperFunctions.getRandomColor(),
          ),
        ],
      ),
    );
  }
}
