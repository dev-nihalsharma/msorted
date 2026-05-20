import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:msorted/authentication/cubit/user_cubit.dart';
import 'package:msorted/authentication/models/user_model.dart';
import 'package:msorted/components/top_bar.dart';
import 'package:msorted/msorted/components/savingCard2.dart';
import 'package:msorted/msorted/components/savingDialogCard.dart';
import 'package:msorted/msorted/cubits/savings_cubit.dart';
import 'package:msorted/msorted/datasources/saving_wallet_remote_datasource.dart';
import 'package:msorted/msorted/models/savings_model.dart';
import 'package:msorted/utils/constants/colors.dart';
import 'package:msorted/utils/constants/sizes.dart';
import 'package:skeletonizer/skeletonizer.dart';

class SavingsScreen extends StatefulWidget {
  final double bottomNavBarHeight = 214;

  const SavingsScreen({super.key, double? bottomNavBarHeight});

  @override
  State<SavingsScreen> createState() => _SavingsScreenState();
}

class _SavingsScreenState extends State<SavingsScreen> {
  bool _isLoadingSavings = false;

  @override
  void initState() {
    super.initState();

    fetchAllSavings() async {
      setState(() {
        _isLoadingSavings = true;
      });
      // await Future.delayed(Duration(seconds: 1));
      final savings = await SavingWalletsRemoteDatasourceImpl().listAllSavings();

      if (mounted && savings != null) {
        context.read<AllSavingsCubit>().setSavings(savings);
        setState(() {
          _isLoadingSavings = false;
        });
      }
    }

    fetchAllSavings();
  }

  @override
  void dispose() {
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        padding: EdgeInsets.symmetric(horizontal: AppSizes.defaultSpace),
        decoration: BoxDecoration(
          gradient: ColorPalate.mSortedBG,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(
              height: AppSizes.appBarHeight,
            ),
            TopBar(platformName: 'mSorted'),
            SizedBox(height: 10),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                BlocBuilder<UserCubit, User>(
                  builder: (context, state) {
                    return Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('Total Balance', style: Theme.of(context).textTheme.bodySmall),
                        Text(
                          '₹${state.totalBalance}',
                          style: Theme.of(context).textTheme.titleMedium?.copyWith(
                                fontWeight: FontWeight.bold,
                              ),
                        ),
                      ],
                    );
                  },
                ),
                BlocBuilder<UserCubit, User>(
                  builder: (context, state) {
                    return Column(
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        Text('Spend Available', style: Theme.of(context).textTheme.bodySmall),
                        Text(
                          '₹${state.spendAvailable}',
                          style: Theme.of(context).textTheme.titleMedium?.copyWith(
                                fontWeight: FontWeight.bold,
                                color: ColorPalate.primaryColor,
                              ),
                        ),
                      ],
                    );
                  },
                ),
              ],
            ),
            SizedBox(height: 20),
            Text('All Goal Pots', style: Theme.of(context).textTheme.headlineSmall),
            SizedBox(height: 5),
            BlocBuilder<AllSavingsCubit, List<Savings>>(
              builder: (context, state) {
                if (state.isEmpty && !_isLoadingSavings) {
                  return SizedBox(
                    height: MediaQuery.of(context).size.height - (AppSizes.appBarHeight * 2),
                    child: Center(
                      child: Text(
                        'No Goal Pots Found',
                        style: Theme.of(context).textTheme.bodySmall,
                      ),
                    ),
                  );
                }
                return Skeletonizer(
                  enabled: _isLoadingSavings,
                  child: SizedBox(
                    height: MediaQuery.of(context).size.height -
                        (AppSizes.appBarHeight * 2) -
                        widget.bottomNavBarHeight,
                    width: MediaQuery.of(context).size.width,
                    child: ListView.builder(
                      padding: EdgeInsets.only(top: 0),
                      itemCount: state.isEmpty ? 6 : state.length,
                      itemBuilder: (context, index) {
                        return GestureDetector(
                          child: SavingCard2(savingWallet: state.isNotEmpty ? state[index] : null),
                          onTap: () {
                            showDialog(
                              context: context,
                              builder: (BuildContext c) {
                                final saving = state[index];
                                return SavingDialogCard(saving: saving, context: c);
                              },
                            );
                          },
                        );
                      },
                    ),
                  ),
                );
              },
            ),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Navigator.pushNamed(context, '/msorted/create-savings');
        },
        backgroundColor: ColorPalate.primaryColor,
        tooltip: 'Create Goal Pot',
        child: const Icon(
          Icons.add,
          color: Colors.white,
        ),
      ),
    );
  }
}
