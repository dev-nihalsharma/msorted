import 'package:flutter/material.dart';
import 'package:msorted/components/small_dot.dart';
import 'package:msorted/msorted/models/bills_model.dart';
import 'package:msorted/utils/constants/colors.dart';
import 'package:msorted/utils/formatters/formatters.dart';
import 'package:msorted/utils/helpers/app_helpers.dart';

class BillCard extends StatelessWidget {
  final Bills? bill;

  const BillCard({super.key, required this.bill});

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
        mainAxisAlignment: MainAxisAlignment.start,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            bill != null ? AppHelperFunctions.truncateText(bill!.billerName, 15) : 'Provider Name',
            style: Theme.of(context).textTheme.bodyLarge,
          ),
          Text(
            bill != null
                ? 'Subscriber: ${AppHelperFunctions.truncateText(bill!.customerName, 7)}'
                : 'Customer Name',
            style: Theme.of(context).textTheme.labelLarge,
          ),
          Text(
            bill != null ? '₹ ${bill?.amount.toString().split('.')[0]}' : '₹ 00000',
            style: Theme.of(context).textTheme.titleLarge,
          ),
          Text(
            bill != null ? 'Due Date ${AppFormatters.formateDateInString(bill!.dueDate)}' : 'Due Date -',
            style: Theme.of(context).textTheme.labelLarge,
          ),
        ],
      ),
    );
  }
}

class BillCard2 extends StatelessWidget {
  final Bills? bill;
  final void Function() openCheckout;

  const BillCard2({super.key, required this.bill, required this.openCheckout});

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
        mainAxisAlignment: MainAxisAlignment.start,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Text(
                bill != null ? AppHelperFunctions.truncateText(bill!.billerName, 20) : 'Provider Name',
                style: Theme.of(context).textTheme.titleMedium,
              ),
              SmallDot(),
              Text(
                bill != null ? bill!.customerName : 'subscriber',
                style: Theme.of(context).textTheme.labelLarge,
              ),
            ],
          ),
          Text(
            bill != null ? 'Due Date ${AppFormatters.formateDateInString(bill!.dueDate)}' : 'Due Date -',
            style: Theme.of(context).textTheme.labelLarge,
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                bill != null ? '₹ ${bill?.amount.toString().split('.')[0]}' : '₹ 00000',
                style: Theme.of(context).textTheme.headlineMedium,
              ),
              ElevatedButton(
                onPressed: openCheckout,
                style: ElevatedButton.styleFrom(
                  backgroundColor: ColorPalate.primaryColor,
                  padding: EdgeInsets.symmetric(horizontal: 20, vertical: 10),
                ),
                child: const Text('Pay Now', style: TextStyle(color: Colors.white)),
              ),
            ],
          )
        ],
      ),
    );
  }
}
