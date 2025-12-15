import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/svg.dart';
import 'package:msorted/authentication/cubit/user_cubit.dart';
import 'package:msorted/authentication/models/user_model.dart';
import 'package:msorted/error_screens/not_found_screen.dart';
import 'package:msorted/landing.dart';
import 'package:msorted/utils/constants/imagery_strings.dart';

class TopBar extends StatelessWidget {
  final String platformName;
  const TopBar({super.key, required this.platformName});

  @override
  Widget build(BuildContext context) {
    return Row(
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
                Text('Welcome To $platformName', style: Theme.of(context).textTheme.labelLarge)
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
                Navigator.pushNamed(context, NotFoundScreen.routeName);
              },
              child: SvgPicture.asset(AppImagery.bell),
            ),
          ],
        )
      ],
    );
  }
}
