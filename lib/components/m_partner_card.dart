import 'package:flutter/material.dart';
import 'package:msorted/utils/constants/sizes.dart';

class MPartnerCard extends StatelessWidget {
  final String text;
  final String subText;
  final String thumb;
  final Color textColor;
  final Color bgColor;

  const MPartnerCard(
      {super.key,
      required this.text,
      required this.thumb,
      required this.subText,
      required this.textColor,
      required this.bgColor});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 140,
      padding: EdgeInsets.all(AppSizes.defaultSpace),
      margin: EdgeInsets.only(bottom: AppSizes.spaceBtwItems, right: AppSizes.spaceBtwItems),
      decoration: BoxDecoration(borderRadius: BorderRadius.circular(20), color: bgColor),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                text,
                style: Theme.of(context).textTheme.headlineMedium!.copyWith(color: textColor),
              ),
              Row(
                children: [
                  Text(
                    subText,
                    style: Theme.of(context).textTheme.labelLarge!.copyWith(color: textColor),
                  ),
                  Icon(
                    Icons.arrow_right_outlined,
                    color: textColor,
                  ),
                ],
              ),
            ],
          ),
          // SvgPicture.asset(
          //   thumb,
          //   width: 100,
          // ),
        ],
      ),
    );
  }
}
