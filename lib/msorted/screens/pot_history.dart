import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:msorted/components/LineChart.dart';
import 'package:msorted/components/top_bar.dart';
import 'package:msorted/msorted/components/transactionHistoryCard.dart';
import 'package:msorted/msorted/cubits/transactions_cubit.dart';
import 'package:msorted/msorted/datasources/transaction_remote_datasourced.dart';
import 'package:msorted/msorted/models/transactions_model.dart';
import 'package:msorted/utils/constants/colors.dart';
import 'package:msorted/utils/constants/sizes.dart';
import 'package:msorted/utils/constants/types.dart';
import 'package:msorted/utils/device/device_utilities.dart';
import 'package:skeletonizer/skeletonizer.dart';

class PotHistoryScreen extends StatefulWidget {
  const PotHistoryScreen({super.key});

  @override
  State<PotHistoryScreen> createState() => _PotHistoryScreenState();
}

class _PotHistoryScreenState extends State<PotHistoryScreen> {
  bool _isLoadingSavings = false;
  String viewBy = 'Month'; // Default view
  List<TransactionRecord>? transactionRecords;

  @override
  void initState() {
    super.initState();

    fetchAllSavings() async {
      setState(() {
        _isLoadingSavings = true;
      });
      // await Future.delayed(Duration(seconds: 1));
      final transactions = await TransactionRemoteDatasourceImpl().listAllTransactions();
      transactionRecords =
          await TransactionRemoteDatasourceImpl().listAllTransactionRecords(viewBy.toLowerCase());

      if (transactions != null && mounted) {
        context.read<TransactionsCubit>().setTransactions(transactions);
        setState(() {
          _isLoadingSavings = false;
        });
      }
    }

    fetchAllSavings();
  }

  // void _updateTransactionRecords() async {
  //   final newRecords =
  //       await TransactionRemoteDatasourceImpl().listAllTransactionRecords(viewBy.toLowerCase());
  //   setState(() {
  //     transactionRecords = newRecords;
  //   });
  // }

  double _returnFractionedAmount(double amount) {
    if (viewBy.toLowerCase() == 'month') {
      return (amount / 100000) * 5;
    } else if (viewBy.toLowerCase() == 'week') {
      return (amount / 50000) * 5;
    }
    return 0;
  }

  @override
  void dispose() {
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: AppSizes.defaultSpace),
      decoration: BoxDecoration(
        gradient: ColorPalate.mSortedBG,
      ),
      child: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(
              height: AppSizes.appBarHeight,
            ),
            TopBar(platformName: 'mSorted'),
            SizedBox(height: 10),

            if (transactionRecords != null && transactionRecords!.isNotEmpty)
              SizedBox(
                child: CustomLineChart(
                  viewBy: viewBy.toLowerCase(),
                  dataSpots: transactionRecords!
                      .map((e) => FlSpot(e.time, _returnFractionedAmount(e.amount)))
                      .toList(),
                ),
              ),

            // Add dropdown for period selection
            SizedBox(height: 20),
            // Row(
            //   children: [
            //     Text('View by: ', style: Theme.of(context).textTheme.bodyMedium),
            //     SizedBox(width: 10),
            //     DropdownButton<String>(
            //       value: viewBy,
            //       style: Theme.of(context).textTheme.bodyMedium,
            //       borderRadius: BorderRadius.circular(20),
            //       underline: Container(height: 0),
            //       items: ['Week', 'Month']
            //           .map((period) => DropdownMenuItem(
            //                 value: period,
            //                 child: Text(period),
            //               ))
            //           .toList(),
            //       onChanged: (value) {
            //         setState(() {
            //           viewBy = value!;
            //         });
            //         _updateTransactionRecords();
            //       },
            //     ),
            //   ],
            // ),

            Text('Transaction History', style: Theme.of(context).textTheme.headlineSmall),

            BlocBuilder<TransactionsCubit, List<Transactions>>(
              builder: (context, state) {
                if (state.isEmpty && !_isLoadingSavings) {
                  return SizedBox(
                    height: DeviceUtilities.getScreenHeight(context) * 0.4,
                    child: Center(
                      child: Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: Text(
                          'No Transactions Found!',
                          style: Theme.of(context).textTheme.bodySmall,
                        ),
                      ),
                    ),
                  );
                }
                return Skeletonizer(
                  enabled: _isLoadingSavings,
                  child: SizedBox(
                    height: MediaQuery.of(context).size.height * 0.4,
                    width: MediaQuery.of(context).size.width,
                    child: ListView.builder(
                      padding: EdgeInsets.only(top: 0),
                      itemCount: state.isEmpty ? 6 : state.length,
                      itemBuilder: (context, index) {
                        return TransactionHistoryCard(transaction: state.isNotEmpty ? state[index] : null);
                      },
                    ),
                  ),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}
