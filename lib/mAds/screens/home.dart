import 'package:flutter/material.dart';
import 'package:msorted/components/top_bar.dart';
import 'package:msorted/mAds/components/ad_card.dart';
import 'package:msorted/mAds/models/ad_model.dart';
import 'package:msorted/mAds/screens/dashboard.dart';
import 'package:msorted/utils/constants/colors.dart';
import 'package:msorted/utils/constants/sizes.dart';

class MadsHome extends StatefulWidget {
  const MadsHome({super.key});
  static const String routeName = '/mads/home/';

  @override
  State<MadsHome> createState() => _MadsHomeState();
}

final List<AdCampaign> activeAdCampaigns = [
  AdCampaign(
    id: '1',
    title: 'Sample Ad',
    description: 'This is a sample ad description.',
    thumbnail: 'assets/images/ads_1.png',
    impressions: 1000,
    clicks: 100,
    link: 'https://google.com',
    category: 'Fashion',
    days: 30,
    daysElapsed: 5,
    budget: 500,
    range: 5,
    isActive: true,
    location: 'New York',
    createdAt: DateTime.now(),
  ),
  AdCampaign(
    id: '2',
    title: 'Another Ad',
    description: 'This is another ad description.',
    thumbnail: 'assets/images/ads_3.png',
    impressions: 2000,
    clicks: 150,
    link: 'https://google.com',
    category: 'Technology',
    days: 60,
    daysElapsed: 10,
    budget: 1000,
    range: 10,
    isActive: true,
    location: 'San Francisco',
    createdAt: DateTime.now(),
  ),
];

final List<adUserView> nearbyAds = [
  adUserView(
    id: '1',
    thumbnail: 'assets/images/ads_3.png',
    link: 'https://youtube.com',
    category: 'Other',
    distance: 5,
    createdAt: DateTime.now(),
  ),
  adUserView(
    id: '2',
    thumbnail: 'assets/images/ads_2.png',
    link: 'https://google.com',
    category: 'Technology',
    distance: 8,
    createdAt: DateTime.now(),
  ),
  adUserView(
    id: '3',
    thumbnail: 'assets/images/ads_1.png',
    link: 'https://google.com',
    category: 'Technology',
    distance: 8,
    createdAt: DateTime.now(),
  ),
];

class _MadsHomeState extends State<MadsHome> {
  int currentPageIndex = 0;
  bool isPartner = true;
  int range = 8;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        bottomNavigationBar: NavigationBar(
            selectedIndex: currentPageIndex,
            indicatorColor: Colors.transparent,
            backgroundColor: Colors.white,
            onDestinationSelected: (int index) {
              setState(() {
                currentPageIndex = index;
              });
            },
            labelBehavior: NavigationDestinationLabelBehavior.onlyShowSelected,
            labelTextStyle: WidgetStateProperty.all(TextStyle(color: ColorPalate.primaryColor, fontSize: 14)),
            elevation: 1,
            destinations: [
              NavigationDestination(
                selectedIcon: Icon(
                  Icons.campaign_rounded,
                  color: ColorPalate.primaryColor,
                  size: 26,
                ),
                icon: Icon(
                  Icons.campaign_rounded,
                  color: ColorPalate.subHeading,
                  size: 26,
                ),
                label: 'Nearby',
              ),
              NavigationDestination(
                  selectedIcon: Icon(
                    Icons.dashboard_rounded,
                    color: ColorPalate.primaryColor,
                    size: 26,
                  ),
                  icon: Icon(
                    Icons.dashboard_rounded,
                    color: ColorPalate.subHeading,
                    size: 26,
                  ),
                  label: 'Dashboard'),
            ]),
        body: [
          // Home
          Container(
            padding: EdgeInsets.only(
                top: AppSizes.appBarHeight, left: AppSizes.defaultSpace, right: AppSizes.defaultSpace),
            child: SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  TopBar(
                    platformName: 'mAds',
                  ),
                  SizedBox(height: 10),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // if (isPartner) ...[
                      //   Text(
                      //     ' Active Ads',
                      //     style: Theme.of(context).textTheme.titleLarge,
                      //   ),
                      //   SizedBox(height: 10),
                      //   SizedBox(
                      //     height: 160,
                      //     child: ListView.builder(
                      //       scrollDirection: Axis.horizontal,
                      //       itemCount: activeAdCampaigns.length,
                      //       itemBuilder: (context, index) {
                      //         return Padding(
                      //           padding: const EdgeInsets.only(right: 10),
                      //           child: AdCampaignCard(adCampaign: activeAdCampaigns[index]),
                      //         );
                      //       },
                      //     ),
                      //   ),
                      //   SizedBox(height: 16),
                      // ],
                      SizedBox(
                        height: 48,
                        child: ListView(
                          scrollDirection: Axis.horizontal,
                          children: [
                            Padding(
                              padding: const EdgeInsets.only(right: 8.0),
                              child: Chip(
                                label: Text('Fashion'),
                                backgroundColor: Colors.white,
                                elevation: 0,
                                labelStyle: TextStyle(color: ColorPalate.primaryColor),
                              ),
                            ),
                            Padding(
                              padding: const EdgeInsets.only(right: 8.0),
                              child: Chip(
                                label: Text('Technology'),
                                backgroundColor: Colors.white,
                                labelStyle: TextStyle(color: ColorPalate.primaryColor),
                              ),
                            ),
                            Padding(
                              padding: const EdgeInsets.only(right: 8.0),
                              child: Chip(
                                label: Text('Electronics'),
                                backgroundColor: Colors.white,
                                labelStyle: TextStyle(color: ColorPalate.primaryColor),
                              ),
                            ),
                            Padding(
                              padding: const EdgeInsets.only(right: 8.0),
                              child: Chip(
                                label: Text('Food'),
                                backgroundColor: Colors.white,
                                labelStyle: TextStyle(color: ColorPalate.primaryColor),
                              ),
                            ),
                            Padding(
                              padding: const EdgeInsets.only(right: 8.0),
                              child: Chip(
                                label: Text('Groceries'),
                                backgroundColor: Colors.white,
                                labelStyle: TextStyle(color: ColorPalate.primaryColor),
                              ),
                            ),
                            Padding(
                              padding: const EdgeInsets.only(right: 8.0),
                              child: Chip(
                                label: Text('Other'),
                                backgroundColor: Colors.white,
                                labelStyle: TextStyle(color: ColorPalate.primaryColor),
                              ),
                            ),
                          ],
                        ),
                      ),
                      SizedBox(height: 16),
                      Text(
                        'Nearby Campaigns',
                        style: Theme.of(context).textTheme.titleLarge,
                      ),
                      SizedBox(height: 16),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text('Filter by range ($range km)'),
                                Slider(
                                  value: range.toDouble(),
                                  min: 1,
                                  max: 10,
                                  padding: EdgeInsets.symmetric(horizontal: 0, vertical: 0),
                                  divisions: 9,
                                  label: '$range km',
                                  onChanged: (v) => setState(() => range = v.round()),
                                ),
                              ],
                            ),
                          ),
                          Row(
                            crossAxisAlignment: CrossAxisAlignment.center,
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              IconButton(
                                onPressed: () {},
                                icon: Icon(Icons.filter_list, color: Colors.black),
                                color: ColorPalate.primaryColor,
                                style: IconButton.styleFrom(),
                              )
                            ],
                          )
                        ],
                      ),
                      SizedBox(height: 10),
                      SizedBox(
                        child: ListView.builder(
                          itemCount: nearbyAds.length,
                          shrinkWrap: true,
                          padding: EdgeInsets.zero,
                          itemBuilder: (context, index) {
                            return Padding(
                              padding: const EdgeInsets.only(bottom: 16),
                              child: AdCardUserView(adCampaign: nearbyAds[index]),
                            );
                          },
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
          AdDashboardScreen()
        ][currentPageIndex]);
  }
}
