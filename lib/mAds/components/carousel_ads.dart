import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:msorted/mAds/components/ad_card.dart';

class CarouselAds extends StatefulWidget {
  const CarouselAds({super.key});

  @override
  State<CarouselAds> createState() => _CarouselAdsState();
}

class _CarouselAdsState extends State<CarouselAds> {
  List ads = [
    {'thumbnail': 'assets/images/ads_1.png'},
    {'thumbnail': 'assets/images/ads_3.png'},
    {'thumbnail': 'assets/images/ads_2.png'}
  ];
  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SizedBox(
          height: 180,
          child: ListView.builder(
              itemCount: ads.length,
              scrollDirection: Axis.horizontal,
              physics: const BouncingScrollPhysics(),
              itemBuilder: (_, index) {
                return AdCard(ads: ads, index: index);
              }),
        ),
      ],
    );
  }
}
