import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:msorted/authentication/cubit/user_cubit.dart';
import 'package:msorted/authentication/models/user_model.dart';
import 'package:msorted/msorted/cubits/cards_cubit.dart';
import 'package:msorted/msorted/datasources/accounting_remote_datasource.dart';
import 'package:msorted/msorted/screens/add_card.dart';
import 'package:msorted/utils/constants/colors.dart';
import 'package:msorted/utils/constants/sizes.dart';
import 'package:msorted/utils/device/device_utilities.dart';
import 'package:msorted/utils/error_handling/toaster.dart';

class AddBalance extends StatefulWidget {
  const AddBalance({super.key});

  static const String routeName = '/msorted/add-balance/';

  @override
  State<AddBalance> createState() => _AddBalanceState();
}

class _AddBalanceState extends State<AddBalance> {
  final TextEditingController _amountController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        backgroundColor: ColorPalate.whiteBG,
        appBar: AppBar(
          title: const Text('Add Balance'),
        ),
        body: Padding(
          padding: const EdgeInsets.all(AppSizes.defaultSpace),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Column(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Container(
                    padding: const EdgeInsets.all(AppSizes.defaultSpace),
                    decoration: BoxDecoration(
                      color: ColorPalate.primaryBG.withOpacity(0.5),
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: BlocBuilder<UserCubit, User>(
                      builder: (context, state) {
                        return Column(
                          children: [
                            Row(
                              children: [
                                Icon(
                                  Icons.account_balance_wallet,
                                  size: 20,
                                ),
                                const SizedBox(width: 4),
                                Text('Total Balance: ', style: Theme.of(context).textTheme.titleSmall),
                                const SizedBox(width: 10),
                                Text(
                                  state.totalBalance.toString(),
                                  style: Theme.of(context).textTheme.titleSmall?.copyWith(
                                        color: ColorPalate.primaryColor,
                                      ),
                                ),
                                const SizedBox(width: 10),
                              ],
                            ),
                            Row(
                              children: [
                                Icon(
                                  Icons.savings,
                                  size: 20,
                                ),
                                const SizedBox(width: 4),
                                Text('Spend Available ', style: Theme.of(context).textTheme.titleSmall),
                                const SizedBox(width: 10),
                                Text(
                                  state.spendAvailable.toString(),
                                  style: Theme.of(context).textTheme.titleSmall?.copyWith(
                                        color: ColorPalate.primaryColor,
                                      ),
                                ),
                                const SizedBox(width: 10),
                              ],
                            )
                          ],
                        );
                      },
                    ),
                  ),
                  const SizedBox(
                    height: AppSizes.defaultSpace,
                  ),
                  Container(
                    height: 1,
                    width: double.infinity,
                    color: ColorPalate.borderGrey,
                  ),
                  const SizedBox(
                    height: AppSizes.defaultSpace,
                  ),
                  TextField(
                    controller: _amountController,
                    decoration: InputDecoration(
                      labelText: 'Enter Amount',
                      border: OutlineInputBorder(),
                    ),
                    keyboardType: TextInputType.number,
                  ),
                  SizedBox(
                    height: 60,
                    width: DeviceUtilities.getScreenWidth(context) - (AppSizes.defaultSpace * 2),
                    child: ListView.builder(
                        itemBuilder: (_, index) {
                          return GestureDetector(
                            child: Container(
                              margin: const EdgeInsets.symmetric(horizontal: 4),
                              child: Chip(
                                label: Text('Add ₹${(index + 1) * 2000}'),
                                backgroundColor: ColorPalate.whiteBG,
                              ),
                            ),
                            onTap: () {
                              _amountController.text = '${(index + 1) * 2000}';
                            },
                          );
                        },
                        itemCount: 5,
                        shrinkWrap: true,
                        scrollDirection: Axis.horizontal,
                        physics: const BouncingScrollPhysics()),
                  ),
                  GestureDetector(
                    onTap: () {
                      if (CardsCubit().state.isEmpty) {
                        Navigator.pushNamed(context, AddCardPage.routeName);
                      }
                    },
                    child: Row(
                      children: [
                        Icon(
                          Icons.refresh,
                          size: 20,
                        ),
                        const SizedBox(width: 4),
                        Text('Fetch from Bank', style: Theme.of(context).textTheme.bodyMedium),
                      ],
                    ),
                  ),
                  // GestureDetector(
                  //   onTap: () async {
                  //     final user = await AccountingRemoteDatasourceImpl().resetBalance();

                  //     if (user != null) {
                  //       context.read<UserCubit>().setUser(user);
                  //       Toaster.success('Balance Reset successfully');
                  //       Navigator.of(context).pop();
                  //     }
                  //   },
                  //   child: Row(
                  //     children: [
                  //       Icon(
                  //         Icons.delete,
                  //         size: 20,
                  //         color: Colors.red,
                  //       ),
                  //       const SizedBox(width: 4),
                  //       Text('Reset Balance',
                  //           style: Theme.of(context).textTheme.bodyMedium!.copyWith(color: Colors.red)),
                  //     ],
                  //   ),
                  // ),
                ],
              ),
              Column(
                children: [
                  ElevatedButton(
                    onPressed: () async {
                      if (_amountController.text.isEmpty) {
                        Toaster.warning('Please enter an amount');
                        return;
                      }
                      final updateUser =
                          await AccountingRemoteDatasourceImpl().addBalance(_amountController.text);

                      if (updateUser != null) {
                        context.read<UserCubit>().setUser(updateUser);
                        Toaster.success('Balance Added successfully');
                        Navigator.of(context).pop();
                      }
                    },
                    style: ElevatedButton.styleFrom(
                      minimumSize: const Size(double.infinity, 50),
                    ),
                    child: const Text('Add Balance'),
                  ),
                  const SizedBox(
                    height: 10,
                  ),
                  ElevatedButton(
                    onPressed: () async {
                      if (_amountController.text.isEmpty) {
                        Toaster.warning('Please enter an amount');
                        return;
                      }
                      final updateUser =
                          await AccountingRemoteDatasourceImpl().removeBalance(_amountController.text);

                      if (updateUser != null) {
                        context.read<UserCubit>().setUser(updateUser);
                        Toaster.success('Balance Removed successfully');
                        Navigator.of(context).pop();
                      }
                    },
                    style: ElevatedButton.styleFrom(
                      minimumSize: const Size(double.infinity, 50),
                      backgroundColor: ColorPalate.whiteBG,
                      foregroundColor: ColorPalate.primaryColor,
                    ),
                    child: const Text('Remove Balance'),
                  ),
                  SizedBox(
                    height: AppSizes.defaultSpace * 2,
                  )
                ],
              ),
            ],
          ),
        ));
  }
}
