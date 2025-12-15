import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:localstorage/localstorage.dart';
import 'package:msorted/authentication/cubit/token_cubit.dart';
import 'package:msorted/authentication/cubit/user_cubit.dart';
import 'package:msorted/authentication/models/token_model.dart';
import 'package:msorted/authentication/models/user_model.dart';
import 'package:msorted/components/chatbot_screen.dart';
import 'package:msorted/components/m_platform_card.dart';
import 'package:msorted/components/sidebar.dart';
import 'package:msorted/mAds/components/carousel_ads.dart';
import 'package:msorted/utils/constants/colors.dart';
import 'package:msorted/utils/constants/imagery_strings.dart';
import 'package:msorted/utils/constants/landing_cards.dart';
import 'package:msorted/utils/constants/sizes.dart';

class LandingScreen extends StatefulWidget {
  const LandingScreen({super.key});

  static const routeName = '/landing';

  @override
  State<LandingScreen> createState() => _LandingScreenState();
}

class _LandingScreenState extends State<LandingScreen> {
  bool isAuthenticated = false;

  @override
  void initState() {
    // localStorage.removeItem('user');
    // localStorage.removeItem('token');

    final userJsonString = localStorage.getItem('user');
    final tokenJsonString = localStorage.getItem('token');

    if (userJsonString == null || tokenJsonString == null) {
      setState(() {
        isAuthenticated = false;
      });
    } else {
      User user = User.fromJson(jsonDecode(userJsonString));
      Token token = Token.fromJson(jsonDecode(tokenJsonString));

      context.read<UserCubit>().setUser(user);
      context.read<TokenCubit>().setToken(token);

      setState(() {
        isAuthenticated = true;
      });
    }
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    var authenticatedAppBar = AppBar(
      titleSpacing: 0,
      leading: Builder(
        builder: (context) => IconButton(
          icon: Icon(Icons.menu),
          onPressed: () {
            Scaffold.of(context).openDrawer();
          },
        ),
      ),
      backgroundColor: ColorPalate.whiteBG,
      title: Image.asset(
        AppImagery.logo_landscape,
        width: 150,
      ),
      actions: [
        // GestureDetector(
        //     onTap: () {
        //       Navigator.pushNamed(context, NotificationsScreen.routeName);
        //     },
        //     child: SvgPicture.asset(AppImagery.bell)),

        SizedBox(
          width: 10,
        )
      ],
    );
    var unAuthenticatedAppBar = AppBar(
      titleSpacing: 0,
      backgroundColor: ColorPalate.whiteBG,
      leading: Text(''),
      title: Image.asset(
        AppImagery.logo_landscape,
        width: 200,
      ),
      centerTitle: true,
      actions: [],
    );
    return Scaffold(
      drawer: SideBar(),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          // Navigate to chatbot screen or open chatbot dialog
          Navigator.pushNamed(context, ChatBotScreen.routeName);
        },
        backgroundColor: ColorPalate.whiteBG,
        elevation: 1,
        tooltip: 'Chat with our assistant',
        child: SvgPicture.asset(
          'assets/icons/gemini.svg',
          height: 30,
        ),
      ),
      appBar: isAuthenticated ? authenticatedAppBar : unAuthenticatedAppBar,
      body: Container(
          color: ColorPalate.whiteBG,
          padding: EdgeInsets.only(left: AppSizes.spaceBtwItems),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              SizedBox(height: 10),
              if (isAuthenticated)
                Column(
                  children: [
                    BlocBuilder<UserCubit, User>(
                      builder: (context, state) {
                        return Text(
                          'Hi, ${state.firstName}',
                          style: Theme.of(context).textTheme.headlineLarge,
                        );
                      },
                    ),
                    Text(
                      'Welcome Back!',
                      style: Theme.of(context).textTheme.titleMedium,
                    )
                  ],
                )
              else
                Center(
                  child: Column(
                    children: [
                      GestureDetector(
                        onTap: () {
                          Navigator.pushNamed(context, '/auth/');
                        },
                        child: Container(
                          padding: EdgeInsets.all(6),
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(8),
                            border: Border.all(color: ColorPalate.blue, width: 1.5),
                          ),
                          child: Text(
                            'Lets Begin Login/Sign up',
                            style: Theme.of(context).textTheme.labelLarge!.copyWith(
                                  color: ColorPalate.blue,
                                ),
                          ),
                        ),
                      ),
                      SizedBox(height: 10),
                      Text('One App, Endless Possibilities',
                          textAlign: TextAlign.center,
                          style: Theme.of(context)
                              .textTheme
                              .headlineSmall!
                              .copyWith(fontWeight: FontWeight.w400)),
                    ],
                  ),
                ),

              SizedBox(height: 10),
              // Container(
              //   width: double.maxFinite,
              //   height: 350,
              //   padding: EdgeInsets.all(AppSizes.defaultSpace),
              //   margin: EdgeInsets.only(right: AppSizes.spaceBtwItems),
              //   decoration: BoxDecoration(
              //     borderRadius: BorderRadius.circular(20),
              //     color: Colors.white,
              //     image: DecorationImage(image: AssetImage(AppImagery.msorted_thumb), fit: BoxFit.cover),
              //     boxShadow: [
              //       BoxShadow(
              //         color: Colors.black.withOpacity(0.1),
              //         blurRadius: 10,
              //         offset: Offset(0, 4),
              //       ),
              //     ],
              //   ),
              //   child: Column(
              //     crossAxisAlignment: CrossAxisAlignment.start,
              //     mainAxisAlignment: MainAxisAlignment.spaceBetween,
              //     children: [
              //       Column(
              //         crossAxisAlignment: CrossAxisAlignment.start,
              //         children: [
              //           Text(
              //             'MSorted',
              //             style: Theme.of(context)
              //                 .textTheme
              //                 .headlineMedium!
              //                 .copyWith(color: ColorPalate.heading),
              //           ),
              //           Text(
              //             'Define, Track, Achieve ',
              //             textAlign: TextAlign.center,
              //             style: Theme.of(context)
              //                 .textTheme
              //                 .titleLarge!
              //                 .copyWith(color: ColorPalate.heading, fontWeight: FontWeight.w400),
              //           ),
              //         ],
              //       ),
              //       Column(
              //         mainAxisAlignment: MainAxisAlignment.center,
              //         crossAxisAlignment: CrossAxisAlignment.center,
              //         children: [
              //           SizedBox(height: 10),
              //           Align(
              //             alignment: Alignment.centerRight,
              //             child: ElevatedButton(
              //               onPressed: () {
              //                 if (isAuthenticated) {
              //                   Navigator.pushNamed(context, '/msorted/home/');
              //                 } else {
              //                   Navigator.pushNamed(context, '/auth/');
              //                 }
              //               },
              //               style: ElevatedButton.styleFrom(
              //                 backgroundColor: ColorPalate.primaryColor,
              //                 padding: EdgeInsets.symmetric(horizontal: 24, vertical: 12),
              //                 shape: RoundedRectangleBorder(
              //                   borderRadius: BorderRadius.circular(8),
              //                 ),
              //               ),
              //               child: Row(
              //                 mainAxisSize: MainAxisSize.min,
              //                 children: [
              //                   Text(
              //                     'Get Started',
              //                     style: Theme.of(context).textTheme.titleLarge!.copyWith(
              //                           color: ColorPalate.whiteBG,
              //                         ),
              //                   ),
              //                   SizedBox(width: 10),
              //                   Icon(
              //                     Icons.arrow_forward,
              //                     color: ColorPalate.whiteBG,
              //                     size: 20,
              //                   ),
              //                 ],
              //               ),
              //             ),
              //           ),
              //         ],
              //       )
              //     ],
              //   ),
              // ),

              SizedBox(
                height: 230,
                child: ListView.builder(
                  scrollDirection: Axis.horizontal,
                  itemCount: mPlatforms.length,
                  itemBuilder: (context, index) {
                    return GestureDetector(
                      onTap: () {
                        if (!isAuthenticated && mPlatforms[index]['route'] == '/msorted/home/') {
                          Navigator.pushNamed(context, '/auth/');
                          return;
                        }
                        Navigator.pushNamed(context, mPlatforms[index]['route']);
                      },
                      child: MPlatformCard(
                          text: mPlatforms[index]['text'],
                          thumb: mPlatforms[index]['thumb'],
                          textColor: mPlatforms[index]['textColor'],
                          bgColor: mPlatforms[index]['bgColor']),
                    );
                  },
                ),
              ),
              SizedBox(height: 20),
              Align(
                alignment: Alignment.centerLeft,
                child: Text(
                  'FEATURED FOR YOU',
                  style: Theme.of(context).textTheme.titleSmall!.copyWith(fontWeight: FontWeight.w300),
                ),
              ),
              SizedBox(height: 10),
              CarouselAds()
            ],
          )),
    );
  }
}
