import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

import 'package:msorted/utils/constants/sizes.dart';

class MPlatformCard extends StatelessWidget {
  final String text;
  final String thumb;
  final Color textColor;
  final Color bgColor;

  const MPlatformCard(
      {super.key, required this.text, required this.thumb, required this.textColor, required this.bgColor});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 220,
      padding: EdgeInsets.all(AppSizes.defaultSpace),
      margin: EdgeInsets.only(right: AppSizes.spaceBtwItems),
      decoration: BoxDecoration(borderRadius: BorderRadius.circular(20), color: bgColor),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            text,
            style: Theme.of(context).textTheme.headlineMedium!.copyWith(color: textColor),
          ),
          SvgPicture.asset(
            thumb,
            width: 160,
            height: 150,
          ),
        ],
      ),
    );
  }
}
