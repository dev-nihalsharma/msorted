import 'package:msorted/components/partner_up_form.dart';
import 'package:msorted/mAds/screens/home.dart';

import 'package:msorted/msorted/screens/home.dart';
import 'package:msorted/utils/constants/colors.dart';
import 'package:msorted/utils/constants/imagery_strings.dart';

const List mPlatforms = [
  {
    'text': 'MSorted',
    'subText': 'Define, Track, Achieve ',
    'thumb': AppImagery.msorted_thumb,
    'textColor': ColorPalate.primaryColor,
    'bgColor': ColorPalate.primaryBG,
    'route': mSortedHome.routeName
  },
  {
    'text': 'M-Ads',
    'subText': 'Check Nearby Campaigns',
    'thumb': AppImagery.mads_thumb,
    'textColor': ColorPalate.tertiaryColor,
    'bgColor': ColorPalate.tertiaryBG,
    'route': MadsHome.routeName
  },
  // {
  //   'text': 'MShop',
  //   'subText': 'Purchase from local vendors',
  //   'thumb': AppImagery.mshop_thumb,
  //   'textColor': ColorPalate.secondaryColor,
  //   'bgColor': ColorPalate.secondaryBG,
  //   'route': MshopHome.routeName
  // },
];
const List mPartners = [
  {
    'text': 'mCommerce',
    'subText': 'Manage Your Store',
    'thumb': AppImagery.msorted_thumb,
    'textColor': ColorPalate.tertiaryColor,
    'bgColor': ColorPalate.tertiaryBG,
    'route': PartnerUpForm.routeName
  },
  {
    'text': 'mAds',
    'subText': 'Manage Your Ads',
    'thumb': AppImagery.mads_thumb,
    'textColor': ColorPalate.fourthColor,
    'bgColor': ColorPalate.fourthBG,
    'route': PartnerUpForm.routeName
  },
];
