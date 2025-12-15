import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:msorted/components/top_bar.dart';
import 'package:msorted/utils/constants/colors.dart';
import 'package:msorted/utils/constants/imagery_strings.dart';
import 'package:msorted/utils/constants/sizes.dart';
import 'package:msorted/utils/device/device_utilities.dart';

class MshopHome extends StatefulWidget {
  const MshopHome({super.key});
  static const String routeName = '/mshop/home/';

  @override
  State<MshopHome> createState() => _MshopHomeState();
}

class _MshopHomeState extends State<MshopHome> {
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
                    Icons.favorite_outline,
                    color: ColorPalate.subHeading,
                    size: 26,
                  ),
                  label: 'Wishlist'),
              NavigationDestination(
                  selectedIcon: Icon(
                    Icons.shopping_cart_outlined,
                    color: ColorPalate.primaryColor,
                    size: 26,
                  ),
                  icon: Icon(
                    Icons.shopping_cart_outlined,
                    color: ColorPalate.subHeading,
                    size: 26,
                  ),
                  label: 'Cart'),
              NavigationDestination(
                  selectedIcon: Icon(
                    Icons.person_2_outlined,
                    color: ColorPalate.primaryColor,
                    size: 28,
                  ),
                  icon: Icon(
                    Icons.person_2_outlined,
                    color: ColorPalate.subHeading,
                    size: 28,
                  ),
                  label: 'You'),
            ]),
        body: <Widget>[
          // Home
          Container(
            padding: EdgeInsets.only(
                top: AppSizes.appBarHeight, left: AppSizes.defaultSpace, right: AppSizes.defaultSpace),
            decoration: BoxDecoration(gradient: ColorPalate.mShopBG),
            child: Column(
              children: [
                TopBar(platformName: 'mShop'),
                SizedBox(
                    height: DeviceUtilities.getScreenHeight(context) * 0.7,
                    child: Center(
                        child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text('Coming Soon...', style: Theme.of(context).textTheme.headlineLarge),
                        SizedBox(height: 5),
                        Text('Buy Products from your local Vendors',
                            style: Theme.of(context).textTheme.bodySmall),
                      ],
                    ))),
              ],
            ),
          ),
        ][currentPageIndex]);
  }
}
