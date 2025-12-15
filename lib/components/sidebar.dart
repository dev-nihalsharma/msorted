import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:localstorage/localstorage.dart';
import 'package:msorted/authentication/cubit/token_cubit.dart';
import 'package:msorted/authentication/cubit/user_cubit.dart';
import 'package:msorted/authentication/models/user_model.dart';
import 'package:msorted/components/about_us.dart';
import 'package:msorted/components/contact_us.dart';
import 'package:msorted/components/edit_profile.dart';
import 'package:msorted/components/help.dart';
import 'package:msorted/components/partner_up_form.dart';
import 'package:msorted/components/privacy_policy.dart';
import 'package:msorted/components/terms_condition.dart';
import 'package:msorted/utils/constants/colors.dart';
import 'package:msorted/utils/error_handling/toaster.dart';

class SideBar extends StatelessWidget {
  const SideBar({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Drawer(
      child: Container(
        color: ColorPalate.whiteBG,
        child: ListView(
          padding: EdgeInsets.zero,
          children: [
            BlocBuilder<UserCubit, User>(
              builder: (context, state) {
                return UserAccountsDrawerHeader(
                  decoration: BoxDecoration(
                    color: ColorPalate.primaryColor,
                  ),
                  accountName: Text(
                    "${state.firstName} ${state.lastName}",
                    style: TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  accountEmail: Text(
                    state.email,
                    style: TextStyle(color: Colors.white),
                  ),
                  currentAccountPicture: CircleAvatar(
                    backgroundColor: Colors.white,
                    child: Text(
                      state.firstName.isNotEmpty ? state.firstName[0].toUpperCase() : "",
                      style: TextStyle(
                        fontSize: 24.0,
                        color: ColorPalate.primaryColor,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                );
              },
            ),
            ListTile(
              leading: Icon(Icons.person),
              title: Text('Edit Profile'),
              onTap: () {
                Navigator.pushNamed(context, EditProfilePage.routeName);
              },
            ),
            ListTile(
              leading: Icon(Icons.handshake),
              title: Text('Partner with us'),
              onTap: () {
                Navigator.pushNamed(context, PartnerUpForm.routeName);
              },
            ),
            ListTile(
              leading: Icon(Icons.contact_mail_outlined),
              title: Text('Contact us'),
              onTap: () {
                Navigator.pushNamed(context, ContactUs.routeName);
              },
            ),
            ListTile(
              leading: Icon(Icons.people_alt_outlined),
              title: Text('About Us'),
              onTap: () {
                Navigator.pushNamed(context, AboutUsScreen.routeName);
              },
            ),
            ListTile(
              leading: Icon(Icons.book_outlined),
              title: Text('Terms & Conditions'),
              onTap: () {
                Navigator.pushNamed(context, TermsAndConditionsPage.routeName);
              },
            ),
            ListTile(
              leading: Icon(Icons.privacy_tip_outlined),
              title: Text('Privacy Policy'),
              onTap: () {
                Navigator.pushNamed(context, PrivacyPolicyPage.routeName);
              },
            ),
            ListTile(
              leading: Icon(Icons.help_outline),
              title: Text('Help'),
              onTap: () {
                Navigator.pushNamed(context, HelpScreen.routeName);
              },
            ),
            Divider(),
            ListTile(
              leading: Icon(Icons.logout, color: Colors.red),
              title: Text('Logout', style: TextStyle(color: Colors.red)),
              onTap: () {
                localStorage.removeItem('user');
                localStorage.removeItem('token');
                context.read<UserCubit>().clearUser();
                context.read<TokenCubit>().clearToken();

                Navigator.pushNamedAndRemoveUntil(
                  context,
                  '/',
                  (route) => false,
                );

                Toaster.success('Logged-out successfully');
              },
            ),
          ],
        ),
      ),
    );
  }
}
