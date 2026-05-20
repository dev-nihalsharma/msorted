import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/svg.dart';
import 'package:msorted/authentication/cubit/user_cubit.dart';
import 'package:msorted/authentication/models/user_model.dart';
import 'package:msorted/components/top_bar.dart';
import 'package:msorted/mAds/components/carousel_ads.dart';
import 'package:msorted/msorted/components/billCard.dart';
import 'package:msorted/msorted/components/savingCard.dart';
import 'package:msorted/msorted/components/savingDialogCard.dart';
import 'package:msorted/msorted/cubits/bills_cubit.dart';
import 'package:msorted/msorted/cubits/savings_cubit.dart';
import 'package:msorted/msorted/datasources/bills_remote_datasource.dart';
import 'package:msorted/msorted/datasources/saving_wallet_remote_datasource.dart';
import 'package:msorted/msorted/models/bills_model.dart';
import 'package:msorted/msorted/models/savings_model.dart';
import 'package:msorted/msorted/screens/add_balance.dart';
import 'package:msorted/msorted/screens/add_bill.dart';
import 'package:msorted/msorted/screens/bills.dart';
import 'package:msorted/msorted/screens/goal_pots.dart';
import 'package:msorted/msorted/screens/pot_history.dart';
import 'package:msorted/utils/constants/colors.dart';
import 'package:msorted/utils/constants/imagery_strings.dart';
import 'package:msorted/utils/constants/sizes.dart';
import 'package:msorted/utils/device/device_utilities.dart';
import 'package:skeletonizer/skeletonizer.dart';

class mSortedHome extends StatefulWidget {
  const mSortedHome({super.key});

  static const routeName = '/msorted/home/';

  @override
  State<mSortedHome> createState() => _mSortedHomeState();
}

class _mSortedHomeState extends State<mSortedHome> {
  int currentPageIndex = 0;
  bool _loadingSavings = false;
  bool _loadingBills = false;

  @override
  void initState() {
    super.initState();

    fetchSaving() async {
      setState(() {
        _loadingSavings = true;
      });

      // await Future.delayed(Duration(seconds: 1));
      final savings = await SavingWalletsRemoteDatasourceImpl().listOngoingSavings();
      if (savings != null && mounted) {
        BlocProvider.of<OnGoingSavingsCubit>(context).setSavings(savings);
      }
      setState(() {
        _loadingSavings = false;
      });
    }

    fetchBills() async {
      setState(() {
        _loadingBills = true;
      });

      final bills = await BillsRemoteDatasourceImpl().listBills();

      if (bills != null && mounted) {
        BlocProvider.of<BillsCubit>(context).setBill(bills);
      }
      setState(() {
        _loadingBills = false;
      });
    }

    fetchSaving();
    fetchBills();
  }

  void _onDestinationSelected(int index) {
    setState(() {
      currentPageIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        bottomNavigationBar: NavigationBar(
            onDestinationSelected: _onDestinationSelected,
            selectedIndex: currentPageIndex,
            indicatorColor: Colors.transparent,
            backgroundColor: Colors.white,
            labelBehavior: NavigationDestinationLabelBehavior.onlyShowSelected,
            labelTextStyle: WidgetStateProperty.all(TextStyle(color: ColorPalate.primaryColor, fontSize: 14)),
            elevation: 1,
            destinations: [
              NavigationDestination(
                selectedIcon: SvgPicture.asset(
                  AppImagery.home,
                  color: ColorPalate.primaryColor,
                  width: 26,
                ),
                icon: SvgPicture.asset(
                  AppImagery.home,
                  color: ColorPalate.subHeading,
                  width: 26,
                ),
                label: 'Home',
              ),
              NavigationDestination(
                  selectedIcon: Icon(
                    Icons.account_balance_wallet_rounded,
                    color: ColorPalate.primaryColor,
                    size: 26,
                  ),
                  icon: Icon(
                    Icons.account_balance_wallet_rounded,
                    color: ColorPalate.subHeading,
                    size: 26,
                  ),
                  label: 'Goal Pots'),
              NavigationDestination(
                selectedIcon: Icon(
                  Icons.monetization_on,
                  color: ColorPalate.primaryColor,
                  size: 26,
                ),
                icon: Icon(
                  Icons.monetization_on,
                  color: ColorPalate.subHeading,
                  size: 26,
                ),
                label: 'Bills',
              ),
              NavigationDestination(
                  selectedIcon: SvgPicture.asset(
                    AppImagery.charts,
                    color: ColorPalate.primaryColor,
                    width: 26,
                  ),
                  icon: SvgPicture.asset(
                    AppImagery.charts,
                    color: ColorPalate.subHeading,
                    width: 26,
                  ),
                  label: 'Pot History'),
            ]),
        body: <Widget>[
          // Home
          Container(
            padding: EdgeInsets.only(
                top: AppSizes.appBarHeight, left: AppSizes.defaultSpace, right: AppSizes.defaultSpace),
            decoration: BoxDecoration(gradient: ColorPalate.mSortedBG),
            child: SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  TopBar(platformName: 'mSorted'),
                  SizedBox(height: 10),
                  BlocBuilder<UserCubit, User>(
                    builder: (context, state) {
                      return SingleChildScrollView(
                        scrollDirection: Axis.horizontal,
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Container(
                              width: 203,
                              height: 120,
                              padding: EdgeInsets.all(10),
                              decoration: BoxDecoration(
                                image: DecorationImage(
                                  image: AssetImage(AppImagery.totalBalanceBG),
                                  fit: BoxFit.cover,
                                ),
                                borderRadius: BorderRadius.circular(10),
                              ),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Row(
                                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                    children: [
                                      Text(
                                        'Total Balance',
                                        style: Theme.of(context).textTheme.bodyLarge!.copyWith(
                                              color: Colors.white,
                                              fontWeight: FontWeight.w800,
                                            ),
                                      ),
                                      Icon(
                                        Icons.refresh,
                                        color: Colors.white,
                                        size: 18,
                                      ),
                                    ],
                                  ),
                                  Text(
                                    '₹ ${state.totalBalance.toString().split('.')[0]}',
                                    style: Theme.of(context).textTheme.headlineMedium!.copyWith(
                                          color: Colors.white,
                                        ),
                                  ),
                                  Row(
                                    children: [
                                      ElevatedButton(
                                        onPressed: () {
                                          Navigator.pushNamed(context, AddBalance.routeName);
                                        },
                                        style: ElevatedButton.styleFrom(
                                          padding: EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                                          backgroundColor: Colors.white,
                                          side: BorderSide(
                                            color: Colors.white,
                                            width: 0,
                                          ),
                                        ),
                                        child: Text('Add Balance',
                                            style: TextStyle(fontSize: 12, color: Colors.black)),
                                      ),
                                      SizedBox(width: 10),
                                      // Text(
                                      //   'Accounts',
                                      //   style: Theme.of(context).textTheme.labelLarge!.copyWith(
                                      //         color: Colors.white,
                                      //       ),
                                      // ),
                                      // Icon(
                                      //   Icons.arrow_forward_ios_outlined,
                                      //   color: Colors.white,
                                      //   size: 12,
                                      // ),
                                    ],
                                  ),
                                ],
                              ),
                            ),
                            SizedBox(width: 5),
                            Container(
                              height: 120,
                              width: 170,
                              padding: EdgeInsets.all(10),
                              decoration: BoxDecoration(
                                image: DecorationImage(
                                  image: AssetImage(AppImagery.spendAvailableBG),
                                  fit: BoxFit.cover,
                                ),
                                borderRadius: BorderRadius.circular(10),
                              ),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    'Spend Available',
                                    style:
                                        Theme.of(context).textTheme.bodyLarge!.copyWith(color: Colors.white),
                                  ),
                                  Text(
                                    '₹ ${state.spendAvailable.toString().split('.')[0]}',
                                    style: Theme.of(context).textTheme.headlineMedium!.copyWith(
                                          color: Colors.white,
                                        ),
                                  ),
                                  ElevatedButton(
                                    onPressed: () {
                                      Navigator.pushNamed(context, AddBalance.routeName);
                                    },
                                    style: ElevatedButton.styleFrom(
                                      padding: EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                                      backgroundColor: Colors.white,
                                      side: BorderSide(
                                        color: Colors.white,
                                        width: 0,
                                      ),
                                    ),
                                    child:
                                        Text('Spread', style: TextStyle(fontSize: 12, color: Colors.black)),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      );
                    },
                  ),
                  SizedBox(height: 10),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        'Goal Pots',
                        style: Theme.of(context).textTheme.titleLarge,
                      ),
                      GestureDetector(
                        onTap: () {
                          Navigator.pushNamed(context, '/msorted/create-savings');
                        },
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.end,
                          children: [
                            Text(
                              'Create Pot',
                              style: Theme.of(context).textTheme.labelLarge!.copyWith(
                                    color: ColorPalate.blue,
                                  ),
                            ),
                            SizedBox(width: 5),
                            Icon(
                              Icons.add,
                              color: ColorPalate.blue,
                              size: 14,
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: 10),
                  BlocBuilder<OnGoingSavingsCubit, List<Savings>>(
                    builder: (context, state) {
                      if (state.isEmpty && !_loadingSavings) {
                        return Padding(
                          padding: const EdgeInsets.symmetric(vertical: 16),
                          child: Center(
                            child: Column(
                              children: [
                                Text(
                                  'No On-going saving wallets found.',
                                  style: Theme.of(context).textTheme.bodyLarge,
                                ),
                                Text('Click create savings to create one',
                                    style: Theme.of(context).textTheme.labelMedium),
                              ],
                            ),
                          ),
                        );
                      }

                      return Skeletonizer(
                        enabled: _loadingSavings,
                        child: GridView.builder(
                          padding: EdgeInsets.only(top: 0),
                          itemCount: state.length < 4 ? state.length : 4,
                          physics: const NeverScrollableScrollPhysics(),
                          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                              crossAxisCount: 2,
                              childAspectRatio: MediaQuery.of(context).size.width > 360 ? 1.8 : 1.4,
                              crossAxisSpacing: 10,
                              mainAxisSpacing: 10),
                          itemBuilder: (context, index) {
                            return GestureDetector(
                              onTap: () {
                                showDialog(
                                  context: context,
                                  builder: (BuildContext c) {
                                    final saving = state[index];
                                    return SavingDialogCard(saving: saving, context: c);
                                  },
                                );
                              },
                              child: SavingCard(
                                  savingWallet: state.isNotEmpty ? state[index] : null,
                                  key: Key(index.toString())),
                            );
                          },
                          shrinkWrap: true,
                          scrollDirection: Axis.vertical,
                        ),
                      );
                    },
                  ),
                  SizedBox(height: 8),
                  Align(
                    child: GestureDetector(
                      onTap: () => _onDestinationSelected(1),
                      child: Text(
                        'View All',
                        style: Theme.of(context).textTheme.labelLarge!.copyWith(
                            color: ColorPalate.blue,
                            decoration: TextDecoration.underline,
                            decorationColor: ColorPalate.blue),
                      ),
                    ),
                  ),
                  SizedBox(height: 10),
                  CarouselAds(),
                  SizedBox(height: 10),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        'Bills & Payments',
                        style: Theme.of(context).textTheme.titleLarge,
                      ),
                      GestureDetector(
                        onTap: () {
                          Navigator.pushNamed(context, AddBillOperatorScreen.routeName);
                        },
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.end,
                          children: [
                            Text(
                              'Add Bill',
                              style: Theme.of(context).textTheme.labelLarge!.copyWith(
                                    color: ColorPalate.blue,
                                  ),
                            ),
                            SizedBox(width: 5),
                            Icon(
                              Icons.add,
                              color: ColorPalate.blue,
                              size: 10,
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: 10),
                  BlocBuilder<BillsCubit, List<Bills>>(
                    builder: (context, state) {
                      if (state.isEmpty && !_loadingBills) {
                        return Padding(
                          padding: const EdgeInsets.symmetric(vertical: 16),
                          child: Center(
                            child: Column(
                              children: [
                                Text(
                                  'No bills found.',
                                  style: Theme.of(context).textTheme.bodyLarge,
                                ),
                                Text('Click add bill to create one',
                                    style: Theme.of(context).textTheme.labelMedium),
                              ],
                            ),
                          ),
                        );
                      }
                      return SizedBox(
                        height: 200,
                        child: Skeletonizer(
                          enabled: _loadingBills,
                          child: GridView.builder(
                            padding: EdgeInsets.only(top: 0),
                            itemCount: state.isEmpty ? 2 : state.length,
                            gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                                crossAxisCount: 2,
                                childAspectRatio: MediaQuery.of(context).size.width > 360 ? 1.2 : 1.4,
                                crossAxisSpacing: 10,
                                mainAxisSpacing: 5),
                            shrinkWrap: true,
                            scrollDirection: Axis.vertical,
                            itemBuilder: (context, index) {
                              return GestureDetector(
                                child: BillCard(bill: state.isNotEmpty ? state[index] : null),
                                onTap: () => {},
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
          ),

          SavingsScreen(
            bottomNavBarHeight: DeviceUtilities.getBottomNavigationBarHeight(context),
          ),
          BillsScreen(),
          PotHistoryScreen(),
        ][currentPageIndex]);
  }
}
