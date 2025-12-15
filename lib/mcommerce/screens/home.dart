import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:msorted/components/top_bar.dart';
import 'package:msorted/utils/constants/colors.dart';
import 'package:msorted/utils/constants/imagery_strings.dart';
import 'package:msorted/utils/constants/sizes.dart';
import 'package:msorted/utils/device/device_utilities.dart';

class McommerceHome extends StatefulWidget {
  const McommerceHome({super.key});
  static const String routeName = '/m_commerce/home/';

  @override
  State<McommerceHome> createState() => _McommerceHomeState();
}

class _McommerceHomeState extends State<McommerceHome> {
  int currentPageIndex = 0;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
        bottomNavigationBar: NavigationBar(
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
                  label: 'Savings'),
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
            decoration: BoxDecoration(gradient: ColorPalate.mPartnersBG),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                TopBar(platformName: 'mCommerce'),
                SizedBox(
                    height: DeviceUtilities.getScreenHeight(context) * 0.7,
                    child: Center(
                        child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text('Coming Soon...', style: Theme.of(context).textTheme.headlineLarge),
                        SizedBox(height: 5),
                        Text('Sell Products to local Customers',
                            style: Theme.of(context).textTheme.bodySmall),
                      ],
                    ))),
              ],
            ),
          ),
        ][currentPageIndex]);
  }
}
