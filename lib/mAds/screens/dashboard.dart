import 'package:flutter/material.dart';
import 'package:msorted/components/top_bar.dart';
import 'package:msorted/mAds/components/ad_card.dart';
import 'package:msorted/mAds/models/ad_model.dart';
import 'package:msorted/mAds/screens/create_ad.dart';
import 'package:msorted/mAds/screens/home.dart';
import 'package:msorted/utils/constants/colors.dart';
import 'package:msorted/utils/constants/sizes.dart';

import 'package:skeletonizer/skeletonizer.dart';

// Dummy data model for Ad Campaign

final List<AdCampaign> allAdCampaigns = [
  AdCampaign(
    id: '1',
    title: 'Sample Ad',
    description: 'This is a sample ad description.',
    thumbnail: 'assets/images/ads_1.png',
    impressions: 1500,
    clicks: 120,
    link: 'https://google.com',
    category: 'Fashion',
    days: 30,
    daysElapsed: 5,
    budget: 500,
    range: 5,
    isActive: false,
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
    isActive: false,
    location: 'San Francisco',
    createdAt: DateTime.now(),
  ),
  AdCampaign(
    id: '2',
    title: 'Another Ad',
    description: 'This is another ad description.',
    thumbnail: 'assets/images/ads_1.png',
    impressions: 2000,
    clicks: 150,
    link: 'https://google.com',
    category: 'Technology',
    days: 60,
    daysElapsed: 10,
    budget: 1000,
    range: 10,
    isActive: false,
    location: 'San Francisco',
    createdAt: DateTime.now(),
  ),
];

// Simulate fetching campaigns from backend
Future<List<AdCampaign>> fetchAdCampaigns() async {
  await Future.delayed(const Duration(seconds: 2)); // Simulate network delay
  return [
    AdCampaign(
        id: '1',
        title: 'Summer Sale',
        description: 'Summer Sale',
        thumbnail: '',
        impressions: 1200,
        clicks: 150,
        link: '',
        category: '',
        days: 30,
        daysElapsed: 15,
        budget: 1000,
        range: 50,
        isActive: true,
        location: 'India',
        createdAt: DateTime.now()),
    AdCampaign(
        id: '2',
        title: 'Winter Promo',
        description: 'Winter Promo',
        thumbnail: '',
        impressions: 800,
        clicks: 90,
        link: '',
        category: '',
        days: 30,
        daysElapsed: 15,
        budget: 1000,
        range: 50,
        isActive: false,
        location: 'India',
        createdAt: DateTime.now()),
    AdCampaign(
        id: '3',
        title: 'New Arrivals',
        description: 'New Arrivals',
        thumbnail: '',
        impressions: 2000,
        clicks: 300,
        link: '',
        category: '',
        days: 30,
        daysElapsed: 15,
        budget: 1000,
        range: 50,
        isActive: true,
        location: 'India',
        createdAt: DateTime.now()),
  ];
}

class AdDashboardScreen extends StatelessWidget {
  const AdDashboardScreen({Key? key}) : super(key: key);

  Color get primaryColor => const Color(0xFF1A237E); // Example primary color
  Color get accentColor => const Color(0xFF64B5F6); // Example accent color

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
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
                  Text(
                    'Active Campaigns',
                    style: Theme.of(context).textTheme.titleLarge,
                  ),
                  SizedBox(height: 10),
                  SizedBox(
                    height: 160,
                    child: ListView.builder(
                      scrollDirection: Axis.horizontal,
                      itemCount: activeAdCampaigns.length,
                      itemBuilder: (context, index) {
                        return Padding(
                          padding: const EdgeInsets.only(right: 10),
                          child: AdCampaignCard(adCampaign: activeAdCampaigns[index]),
                        );
                      },
                    ),
                  ),
                  SizedBox(height: 16),
                  Text(
                    'All Campaigns',
                    style: Theme.of(context).textTheme.titleLarge,
                  ),
                  SizedBox(height: 10),
                  SizedBox(
                    child: ListView.builder(
                      itemCount: allAdCampaigns.length,
                      shrinkWrap: true,
                      padding: EdgeInsets.zero,
                      itemBuilder: (context, index) {
                        return Padding(
                          padding: const EdgeInsets.only(bottom: 16),
                          child: AdCampaignCard(adCampaign: allAdCampaigns[index]),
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
      floatingActionButton: FloatingActionButton(
        backgroundColor: ColorPalate.primaryColor,
        child: const Icon(
          Icons.add,
          color: Colors.white,
        ),
        onPressed: () {
          Navigator.pushNamed(context, CreateAdScreen.routeName);
        },
      ),
    );
  }
}
