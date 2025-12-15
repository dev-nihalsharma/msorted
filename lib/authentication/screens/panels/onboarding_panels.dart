import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:msorted/utils/constants/imagery_strings.dart';
import 'package:msorted/utils/constants/sizes.dart';
import 'package:msorted/utils/constants/taglines.dart';
import 'package:msorted/utils/device/device_utilities.dart';

class Onboarding1 extends StatelessWidget {
  const Onboarding1({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: AppSizes.defaultSpace),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          SvgPicture.asset(
            AppImagery.onboarding1,
            width: DeviceUtilities.getScreenWidth(context) * 0.6,
          ),
          SizedBox(height: 40),
          Text(
            AppTaglines.onboarding1Title,
            style: Theme.of(context).textTheme.headlineLarge,
            textAlign: TextAlign.center,
          ),
          SizedBox(height: 10),
          Text(
            AppTaglines.onboarding1Subtitle,
            style: Theme.of(context).textTheme.titleSmall,
            textAlign: TextAlign.center,
          ),
          SizedBox(height: 100),
        ],
      ),
    );
  }
}

class Onboarding2 extends StatelessWidget {
  const Onboarding2({super.key});

  @override
  Widget build(BuildContext context) {
    return // Onboarding 2

        Container(
      padding: EdgeInsets.symmetric(horizontal: AppSizes.defaultSpace),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          SvgPicture.asset(
            AppImagery.onboarding2,
            width: DeviceUtilities.getScreenWidth(context) * 0.7,
          ),
          SizedBox(height: 40),
          Text(
            AppTaglines.onboarding2Title,
            style: Theme.of(context).textTheme.headlineLarge,
            textAlign: TextAlign.center,
          ),
          SizedBox(height: 10),
          Text(
            AppTaglines.onboarding2Subtitle,
            style: Theme.of(context).textTheme.titleSmall,
            textAlign: TextAlign.center,
          ),
          SizedBox(height: 100),
        ],
      ),
    );
  }
}
