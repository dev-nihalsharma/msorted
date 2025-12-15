import 'package:flutter/material.dart';
import 'package:msorted/msorted/models/transactions_model.dart';
import 'package:msorted/utils/constants/colors.dart';
import 'package:msorted/utils/formatters/formatters.dart';

class TransactionHistoryCard extends StatelessWidget {
  final Transactions? transaction;

  const TransactionHistoryCard({
    super.key,
    required this.transaction,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(10),
      margin: EdgeInsets.only(bottom: 10),
      decoration: BoxDecoration(
        border: Border(
          bottom: BorderSide(
            color: ColorPalate.borderGrey,
            width: 0.5,
          ),
        ),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                transaction != null ? AppFormatters.formateDateInString(transaction!.date) : 'No Date',
                style: Theme.of(context).textTheme.titleLarge,
              ),
              SizedBox(height: 5),
              Text(
                transaction != null ? transaction!.description : 'No Description',
                style: Theme.of(context).textTheme.labelLarge,
              ),
            ],
          ),
          Text(
            "₹ ${transaction != null ? transaction!.amount.split('.')[0] : '0'}",
            style: Theme.of(context).textTheme.titleLarge?.copyWith(
                  color: transaction != null && transaction!.transactionType == 'debit'
                      ? const Color.fromARGB(255, 250, 91, 91)
                      : const Color.fromARGB(255, 47, 178, 162),
                ),
          ),
        ],
      ),
    );
  }
}
