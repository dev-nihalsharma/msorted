import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:msorted/components/small_dot.dart';
import 'package:msorted/mAds/models/ad_model.dart';
import 'package:msorted/utils/constants/colors.dart';
import 'package:msorted/utils/constants/sizes.dart';
import 'package:msorted/utils/device/device_utilities.dart';
import 'package:skeletonizer/skeletonizer.dart';

class AdCard extends StatelessWidget {
  const AdCard({
    super.key,
    required this.ads,
    required this.index,
  });

  final List ads;
  final int index;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: DeviceUtilities.getScreenWidth(context) - AppSizes.defaultSpace * 2,
      margin: EdgeInsets.only(right: 10),
      decoration: BoxDecoration(
        color: Colors.white,
        image: DecorationImage(
          image: AssetImage(ads[index]['thumbnail']),
          fit: BoxFit.cover,
        ),
        borderRadius: BorderRadius.all(Radius.circular(10)),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          Container(
            padding: EdgeInsets.all(5),
            child: Row(
              children: [
                SmallDot(
                  color: ColorPalate.successBG,
                ),
                Text('Sponsored',
                    style: Theme.of(context).textTheme.labelLarge!.copyWith(color: ColorPalate.successBG)),
              ],
            ),
          ),
          Container(
            width: 120,
            margin: EdgeInsets.all(15),
            child: ElevatedButton(
              onPressed: () {},
              style: ElevatedButton.styleFrom(
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
                padding: EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                backgroundColor: Colors.white,
                side: BorderSide(
                  color: Colors.white,
                  width: 0,
                ),
              ),
              child: Row(
                children: [
                  Icon(CupertinoIcons.heart, color: Colors.black),
                  SizedBox(width: 5),
                  Text('Add Wishlist', style: TextStyle(fontSize: 12, color: Colors.black)),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class AdCardUserView extends StatelessWidget {
  const AdCardUserView({
    super.key,
    required this.adCampaign,
  });

  final adUserView adCampaign;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: DeviceUtilities.getScreenWidth(context) - AppSizes.defaultSpace * 2,
      height: 160,
      decoration: BoxDecoration(
        color: Colors.white,
        image: DecorationImage(
          image: AssetImage(adCampaign.thumbnail),
          fit: BoxFit.cover,
        ),
        borderRadius: BorderRadius.all(Radius.circular(10)),
      ),
      child: Stack(
        children: [
          Positioned(
            top: 5,
            left: 5,
            child: Container(
              padding: EdgeInsets.all(5),
              width: 70,
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.all(Radius.circular(5)),
              ),
              child: Row(
                children: [
                  Icon(CupertinoIcons.location_solid, size: 14),
                  Text('${adCampaign.distance} km', style: Theme.of(context).textTheme.labelLarge),
                ],
              ),
            ),
          ),
          Positioned(
            bottom: 10,
            right: 10,
            child: SizedBox(
              width: 100,
              child: ElevatedButton(
                onPressed: () {},
                style: ElevatedButton.styleFrom(
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                  padding: EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                  backgroundColor: Colors.white,
                  side: BorderSide(
                    color: Colors.white,
                    width: 0,
                  ),
                ),
                child: Row(
                  children: [
                    Icon(CupertinoIcons.link, color: Colors.black),
                    SizedBox(width: 5),
                    Text('Discover', style: TextStyle(fontSize: 12, color: Colors.black)),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class AdCampaignCard extends StatelessWidget {
  const AdCampaignCard({
    super.key,
    required this.adCampaign,
  });

  final AdCampaign adCampaign;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: DeviceUtilities.getScreenWidth(context) - AppSizes.defaultSpace * 2,
      height: 160,
      decoration: BoxDecoration(
        color: Colors.white,
        image: DecorationImage(
          image: AssetImage(adCampaign.thumbnail),
          fit: BoxFit.cover,
        ),
        borderRadius: BorderRadius.all(Radius.circular(10)),
      ),
      child: Stack(
        children: [
          Positioned(
            top: 5,
            left: 5,
            child: Container(
              padding: EdgeInsets.all(5),
              width: 155,
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.all(Radius.circular(5)),
              ),
              child: Row(
                children: [
                  Icon(CupertinoIcons.person, size: 14),
                  Text('${adCampaign.impressions}', style: Theme.of(context).textTheme.labelLarge),
                  SizedBox(width: 10),
                  Icon(CupertinoIcons.link, size: 14),
                  Text('${adCampaign.clicks}', style: Theme.of(context).textTheme.labelLarge),
                  SizedBox(width: 10),
                  Icon(CupertinoIcons.calendar, size: 14),
                  Text('${adCampaign.daysElapsed}/${adCampaign.days}',
                      style: Theme.of(context).textTheme.labelLarge),
                ],
              ),
            ),
          ),
          Positioned(
              top: 5,
              right: 10,
              child: Row(
                children: [
                  if (adCampaign.isActive) ...[
                    SmallDot(
                      color: ColorPalate.secondaryColor,
                    ),
                    Text(
                      'Live',
                      style: TextStyle(color: ColorPalate.secondaryColor),
                    )
                  ] else ...[
                    SmallDot(
                      color: ColorPalate.borderGrey,
                    ),
                    Text(
                      'Paused',
                      style: TextStyle(color: ColorPalate.borderGrey),
                    )
                  ]
                ],
              )),
          Positioned(
            bottom: 10,
            right: 10,
            child: SizedBox(
              width: 80,
              child: ElevatedButton(
                onPressed: () {},
                style: ElevatedButton.styleFrom(
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                  padding: EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                  backgroundColor: Colors.white,
                  side: BorderSide(
                    color: Colors.white,
                    width: 0,
                  ),
                ),
                child: Row(
                  children: [
                    Icon(CupertinoIcons.pencil, color: Colors.black),
                    SizedBox(width: 5),
                    Text('View', style: TextStyle(fontSize: 12, color: Colors.black)),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
