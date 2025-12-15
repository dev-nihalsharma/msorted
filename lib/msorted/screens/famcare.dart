import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/svg.dart';
import 'package:msorted/authentication/cubit/user_cubit.dart';
import 'package:msorted/authentication/models/user_model.dart';
import 'package:msorted/landing.dart';
import 'package:msorted/utils/constants/colors.dart';
import 'package:msorted/utils/constants/imagery_strings.dart';
import 'package:msorted/utils/constants/sizes.dart';

class FameCareScreen extends StatefulWidget {
  const FameCareScreen({super.key});

  @override
  State<FameCareScreen> createState() => _FameCareScreenState();
}

class _FameCareScreenState extends State<FameCareScreen> {
  @override
  void initState() {
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: AppSizes.defaultSpace),
      decoration: BoxDecoration(
        gradient: ColorPalate.mSortedBG,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            height: AppSizes.appBarHeight,
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                children: [
                  Image.asset(
                    AppImagery.favicon,
                    width: 50,
                  ),
                  SizedBox(width: 10),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      BlocBuilder<UserCubit, User>(
                        builder: (context, state) {
                          return Text(
                            'Hi, ${state.firstName} ${state.lastName}',
                            style: Theme.of(context).textTheme.bodyLarge,
                          );
                        },
                      ),
                      Text('Welcome To mSorted', style: Theme.of(context).textTheme.labelLarge)
                    ],
                  ),
                ],
              ),
              Row(
                children: [
                  GestureDetector(
                    onTap: () {
                      Navigator.pushNamed(context, LandingScreen.routeName);
                    },
                    child: SvgPicture.asset(AppImagery.dash),
                  ),
                  SizedBox(width: 10),
                  GestureDetector(
                    onTap: () {
                      Navigator.pushNamed(context, '/notification');
                    },
                    child: SvgPicture.asset(AppImagery.bell),
                  ),
                ],
              )
            ],
          ),
          SizedBox(height: 10),
          Text('FamCare', style: Theme.of(context).textTheme.headlineSmall),
        ],
      ),
    );
  }
}
