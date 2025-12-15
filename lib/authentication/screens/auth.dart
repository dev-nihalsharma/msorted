import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:msorted/authentication/cubit/user_cubit.dart';
import 'package:msorted/authentication/datasource/auth_remote_datasource.dart';
import 'package:msorted/authentication/screens/panels/enter_detail_panel.dart';
import 'package:msorted/authentication/screens/panels/otp_verfication_panel.dart';
import 'package:msorted/components/custom_elevated_button.dart';
import 'package:msorted/landing.dart';
import 'package:msorted/utils/constants/colors.dart';
import 'package:msorted/utils/device/device_utilities.dart';
import 'package:msorted/utils/error_handling/toaster.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';

class AuthScreen extends StatefulWidget {
  const AuthScreen({super.key});

  static const String routeName = '/auth/';
  @override
  State<AuthScreen> createState() => _AuthScreenState();
}

class _AuthScreenState extends State<AuthScreen> {
  final TextEditingController _mobileNumberController = TextEditingController();
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _firstNameController = TextEditingController();
  final TextEditingController _lastNameController = TextEditingController();
  final _enterDetailsFormKey = GlobalKey<FormState>();
  final _verifyOTPFormKey = GlobalKey<FormState>();
  late final PageController _pageController = PageController();

  bool _isLogin = true;
  int _currentPage = 0;
  String otp = '';
  String realOTP = '';

  void onPageChanged(int page) {
    setState(() {
      _currentPage = page;
    });
  }

  void updatePageIndicator(int index) {
    setState(() {
      _currentPage = index;
    });
  }

  void toggleIsLogin() {
    setState(() {
      _isLogin = !_isLogin;
    });
  }

  void onOTPFinish(String value) {
    setState(() {
      otp = value;
    });
  }

  void nextPage() async {
    if (_currentPage == 1) {
      if (_verifyOTPFormKey.currentState!.validate()) {
        final user = await AuthRemoteDatasourceImpl().verifyOtp(_mobileNumberController.text, otp, _isLogin,
            firstName: _firstNameController.text,
            lastName: _lastNameController.text,
            email: _emailController.text);

        if (user != null) {
          context.read<UserCubit>().setUser(user);
          Navigator.pushNamed(context, LandingScreen.routeName);
          Toaster.success(_isLogin ? 'Logged-In Successfully' : 'Registered Successfully');
        }
      }
    } else if (_currentPage == 0) {
      if (_enterDetailsFormKey.currentState!.validate()) {
        final isSuccess = await AuthRemoteDatasourceImpl().sendOtp(_mobileNumberController.text);
        if (isSuccess) {
          setState(() {
            _currentPage = _currentPage + 1;
          });
          Toaster.success('OTP sent successfully');
          _pageController.nextPage(duration: Duration(milliseconds: 300), curve: Curves.easeIn);
        }
      }
    } else {
      setState(() {
        _currentPage = _currentPage + 1;
      });
      _pageController.nextPage(duration: Duration(milliseconds: 300), curve: Curves.easeIn);
    }
  }

  void dotNavigationClicked(int index) {
    setState(() {
      _currentPage = index;
    });
    _pageController.jumpToPage(index);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: ColorPalate.whiteBG,
      body: Stack(
        alignment: Alignment.center,
        children: [
          // Onboarding Screens
          PageView(
              controller: _pageController,
              physics: const NeverScrollableScrollPhysics(),
              onPageChanged: onPageChanged,
              children: [
                EnterDetailsPanel(
                    mobileNumberController: _mobileNumberController,
                    emailController: _emailController,
                    firstNameController: _firstNameController,
                    lastNameController: _lastNameController,
                    isLogin: _isLogin,
                    toggleIsLogin: toggleIsLogin,
                    formKey: _enterDetailsFormKey),
                OtpVerificationPanel(
                  mobileNumberController: _mobileNumberController,
                  onOTPChanged: onOTPFinish,
                  formKey: _verifyOTPFormKey,
                )
              ]),

          // Navigation Indicators
          if (MediaQuery.of(context).viewInsets.bottom == 0)
            Positioned(
              bottom: DeviceUtilities.getBottomNavigationBarHeight(context) + 75,
              child: SmoothPageIndicator(
                controller: _pageController,
                count: 2,
                effect:
                    ExpandingDotsEffect(activeDotColor: ColorPalate.primaryColor, dotHeight: 8, dotWidth: 16),
              ),
            ),

          // Next Button
          if (MediaQuery.of(context).viewInsets.bottom == 0)
            Positioned(
                bottom: DeviceUtilities.getBottomNavigationBarHeight(context),
                child: Column(
                  children: [
                    _currentPage == 0
                        ? CustomElevatedButton(onPressed: nextPage, text: 'Next')
                        : _currentPage == 1
                            ? CustomElevatedButton(onPressed: nextPage, text: 'Next')
                            : _currentPage == 2
                                ? CustomElevatedButton(onPressed: nextPage, text: 'Send OTP')
                                : CustomElevatedButton(onPressed: nextPage, text: 'Verify OTP')
                  ],
                )),
        ],
      ),
    );
  }
}
