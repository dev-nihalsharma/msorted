import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:msorted/landing.dart';
import 'package:msorted/utils/constants/imagery_strings.dart';
import 'package:msorted/utils/constants/sizes.dart';
import 'package:msorted/utils/helpers/app_helpers.dart';

class ServerErrorScreen extends StatelessWidget {
  const ServerErrorScreen({super.key});

  static const routeName = '/server_error/';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: GestureDetector(
            onTap: () {
              AppHelperFunctions.navigateToScreen(context, LandingScreen());
            },
            child: Icon(Icons.arrow_back_ios_new_rounded)),
      ),
      body: Padding(
        padding: const EdgeInsets.all(AppSizes.defaultSpace),
        child: Column(
          children: [
            SizedBox(height: 20),
            SvgPicture.asset(AppImagery.serverError, height: 250),
            SizedBox(height: 40),
            Text(
              'Uh-oh!',
              style: Theme.of(context).textTheme.headlineLarge,
            ),
            Text('Server Under Maintenance', style: Theme.of(context).textTheme.headlineMedium),
            SizedBox(height: 20),
            Text(
              'sorry, the server is maybe facing too much traffic or is down please try another time',
              style: Theme.of(context).textTheme.bodySmall,
              textAlign: TextAlign.center,
            ),
            SizedBox(height: 20),
            ElevatedButton(
              onPressed: () {
                AppHelperFunctions.navigateToScreen(context, LandingScreen());
              },
              style: Theme.of(context).elevatedButtonTheme.style,
              child: Text(
                'Back To Home',
              ),
            ),
          ],
        ),
      ),
    );
  }
}
