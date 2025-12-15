import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:msorted/components/small_dot.dart';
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
