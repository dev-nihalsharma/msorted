import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:msorted/landing.dart';
import 'package:msorted/utils/constants/imagery_strings.dart';
import 'package:msorted/utils/constants/sizes.dart';
import 'package:msorted/utils/helpers/app_helpers.dart';

class NotFoundScreen extends StatelessWidget {
  const NotFoundScreen({super.key});

  static const routeName = '/not_found/';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: GestureDetector(
            onTap: () {
              Navigator.pop(context);
            },
            child: Icon(Icons.arrow_back_ios_new_rounded)),
      ),
      body: Padding(
        padding: const EdgeInsets.all(AppSizes.defaultSpace),
        child: Column(
          children: [
            SizedBox(height: 20),
            SvgPicture.asset(AppImagery.notFound404, height: 300),
            SizedBox(height: 40),
            Text(
              'Oops!',
              style: Theme.of(context).textTheme.headlineLarge,
            ),
            Text('Page Not Found', style: Theme.of(context).textTheme.headlineMedium),
            SizedBox(height: 20),
            Text(
              'sorry, the page you requested could not be found please go back to the home page',
              style: Theme.of(context).textTheme.bodySmall,
              textAlign: TextAlign.center,
            ),
            SizedBox(height: 20),
            ElevatedButton(
              onPressed: () {
                AppHelperFunctions.navigateToScreen(context, LandingScreen());
              },
              style: Theme.of(context).elevatedButtonTheme.style,
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 8),
                child: Text(
                  'Back To Home',
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
