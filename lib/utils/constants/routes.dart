import 'package:flutter/material.dart';
import 'package:msorted/authentication/screens/auth.dart';
import 'package:msorted/components/about_us.dart';
import 'package:msorted/components/chatbot_screen.dart';
import 'package:msorted/components/contact_us.dart';
import 'package:msorted/components/edit_profile.dart';
import 'package:msorted/components/help.dart';
import 'package:msorted/components/notifications.dart';
import 'package:msorted/components/partner_up_form.dart';
import 'package:msorted/components/privacy_policy.dart';
import 'package:msorted/components/terms_condition.dart';
import 'package:msorted/error_screens/not_found_screen.dart';
import 'package:msorted/error_screens/server_error_screen.dart';
import 'package:msorted/landing.dart';
import 'package:msorted/mAds/screens/create_ad.dart';
import 'package:msorted/mAds/screens/home.dart';
import 'package:msorted/mcommerce/screens/home.dart';
import 'package:msorted/mshop/screens/home.dart';
import 'package:msorted/msorted/screens/add_balance.dart';
import 'package:msorted/msorted/screens/add_bill.dart';
import 'package:msorted/msorted/screens/add_card.dart';
import 'package:msorted/msorted/screens/create_savings.dart';
import 'package:msorted/msorted/screens/home.dart';
import 'package:msorted/msorted/screens/mobile_recharge.dart';

Route<dynamic>? Function(RouteSettings)? genRoutes = (RouteSettings settings) {
  if (settings.name == LandingScreen.routeName) {
    return MaterialPageRoute(
      builder: (context) {
        return LandingScreen();
      },
    );
  } else if (settings.name == NotFoundScreen.routeName) {
    return MaterialPageRoute(
      builder: (context) {
        return NotFoundScreen();
      },
    );
  } else if (settings.name == ServerErrorScreen.routeName) {
    return MaterialPageRoute(
      builder: (context) {
        return ServerErrorScreen();
      },
    );
  } else if (settings.name == AuthScreen.routeName) {
    return MaterialPageRoute(
      builder: (context) {
        return AuthScreen();
      },
    );
  } else if (settings.name == NotificationsScreen.routeName) {
    return MaterialPageRoute(
      builder: (context) {
        return NotificationsScreen();
      },
    );
  } else if (settings.name == EditProfilePage.routeName) {
    return MaterialPageRoute(
      builder: (context) {
        return EditProfilePage();
      },
    );
  } else if (settings.name == PartnerUpForm.routeName) {
    return MaterialPageRoute(
      builder: (context) {
        return PartnerUpForm();
      },
    );
  } else if (settings.name == ContactUs.routeName) {
    return MaterialPageRoute(
      builder: (context) {
        return ContactUs();
      },
    );
  } else if (settings.name == HelpScreen.routeName) {
    return MaterialPageRoute(
      builder: (context) {
        return HelpScreen();
      },
    );
  } else if (settings.name == AboutUsScreen.routeName) {
    return MaterialPageRoute(
      builder: (context) {
        return AboutUsScreen();
      },
    );
  } else if (settings.name == mSortedHome.routeName) {
    return MaterialPageRoute(
      builder: (context) {
        return mSortedHome();
      },
    );
  } else if (settings.name == AddBalance.routeName) {
    return MaterialPageRoute(
      builder: (context) {
        return AddBalance();
      },
    );
  } else if (settings.name == CreateSavings.routeName) {
    return MaterialPageRoute(
      builder: (context) {
        return CreateSavings();
      },
    );
  } else if (settings.name == MshopHome.routeName) {
    return MaterialPageRoute(
      builder: (context) {
        return MshopHome();
      },
    );
  } else if (settings.name == MadsHome.routeName) {
    return MaterialPageRoute(
      builder: (context) {
        return MadsHome();
      },
    );
  } else if (settings.name == McommerceHome.routeName) {
    return MaterialPageRoute(
      builder: (context) {
        return McommerceHome();
      },
    );
  } else if (settings.name == ChatBotScreen.routeName) {
    return MaterialPageRoute(
      builder: (context) {
        return ChatBotScreen();
      },
    );
  } else if (settings.name == PrivacyPolicyPage.routeName) {
    return MaterialPageRoute(
      builder: (context) {
        return PrivacyPolicyPage();
      },
    );
  } else if (settings.name == TermsAndConditionsPage.routeName) {
    return MaterialPageRoute(
      builder: (context) {
        return TermsAndConditionsPage();
      },
    );
  } else if (settings.name == AddCardPage.routeName) {
    return MaterialPageRoute(
      builder: (context) {
        return AddCardPage();
      },
    );
  } else if (settings.name == AddBillOperatorScreen.routeName) {
    return MaterialPageRoute(
      builder: (context) {
        return AddBillOperatorScreen();
      },
    );
  } else if (settings.name == MobileRechargeScreen.routeName) {
    return MaterialPageRoute(
      builder: (context) {
        return MobileRechargeScreen();
      },
    );
  } else if (settings.name == CreateAdScreen.routeName) {
    return MaterialPageRoute(
      builder: (context) {
        return CreateAdScreen();
      },
    );
  } else {
    return MaterialPageRoute(
      builder: (context) {
        return NotFoundScreen();
      },
    );
  }
};
