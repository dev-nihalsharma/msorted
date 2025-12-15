import 'package:flutter/material.dart';
import 'package:msorted/components/small_dot.dart';
import 'package:msorted/msorted/models/savings_model.dart';
import 'package:msorted/utils/constants/colors.dart';
import 'package:msorted/utils/formatters/formatters.dart';
import 'package:msorted/utils/helpers/app_helpers.dart';

class SavingCard2 extends StatelessWidget {
  final Savings? savingWallet;

  const SavingCard2({
    super.key,
    required this.savingWallet,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(10),
      margin: EdgeInsets.only(bottom: 10),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(10),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Text(
                savingWallet != null ? savingWallet!.savingTitle : 'Untitled Saving',
                style: Theme.of(context).textTheme.labelLarge,
              ),
              SmallDot(),
              Text(
                "Due ${savingWallet != null ? savingWallet!.dueDate.day : 0} ${AppFormatters.monthName(savingWallet != null ? savingWallet!.dueDate.month : 0)}",
                style: Theme.of(context).textTheme.labelLarge,
              ),
            ],
          ),
          SizedBox(height: 5),
          Row(
            children: [
              Text(
                "₹ ${savingWallet != null ? savingWallet!.targetAchived.split('.')[0] : '0'}",
                style: Theme.of(context).textTheme.titleLarge,
              ),
              Text(' / Month',
                  style: Theme.of(context).textTheme.labelLarge?.copyWith(
                        color: ColorPalate.primaryColor,
                      )),
            ],
          ),
          SizedBox(height: 3),
          Text(
              'Target Achieved: ₹ ${savingWallet != null ? savingWallet!.targetAchived : '0'} / ₹ ${savingWallet != null ? savingWallet!.targetAmount : '0'}',
              style: Theme.of(context).textTheme.labelLarge?.copyWith(
                    color: ColorPalate.subHeading,
                  )),
          SizedBox(height: 5),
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
