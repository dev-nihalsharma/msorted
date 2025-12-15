import 'package:flutter/material.dart';
import 'package:msorted/utils/constants/sizes.dart';
import 'package:msorted/utils/device/device_utilities.dart';
import 'package:msorted/utils/helpers/validation_helpers.dart';

class EnterDetailsPanel extends StatefulWidget {
  const EnterDetailsPanel({
    super.key,
    required TextEditingController mobileNumberController,
    required TextEditingController emailController,
    required TextEditingController firstNameController,
    required TextEditingController lastNameController,
    required bool isLogin,
    required Key formKey,
    required void Function() toggleIsLogin,
  })  : _mobileNumberController = mobileNumberController,
        _emailController = emailController,
        _firstNameController = firstNameController,
        _lastNameController = lastNameController,
        _isLogin = isLogin,
        _toggleIsLogin = toggleIsLogin,
        _formKey = formKey;

  final TextEditingController _mobileNumberController;
  final TextEditingController _emailController;
  final TextEditingController _firstNameController;
  final TextEditingController _lastNameController;
  final void Function() _toggleIsLogin;
  final bool _isLogin;
  final Key _formKey;

  @override
  State<EnterDetailsPanel> createState() => _EnterDetailsPanelState();
}

class _EnterDetailsPanelState extends State<EnterDetailsPanel> {
  @override
  Widget build(BuildContext context) {
    return // Enter Details
        Container(
      padding: EdgeInsets.symmetric(horizontal: AppSizes.defaultSpace),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.start,
        children: [
          // SvgPicture.asset(
          //   AppImagery.onboarding3,
          //   width: 300,
          // ),
          SizedBox(
            height: AppSizes.appBarHeight,
          ),
          Form(
              key: widget._formKey,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Enter your mobile number to send OTP to',
                    style: Theme.of(context).textTheme.bodyMedium,
                  ),
                  SizedBox(height: 8),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    // spacing: AppSizes.spaceBtwInputFields,
                    children: [
                      SizedBox(
                        width: DeviceUtilities.getScreenWidth(context) * 0.17,
                        child: TextFormField(
                          initialValue: '+91',
                          decoration: InputDecoration(
                            contentPadding: EdgeInsets.all(20),
                          ),
                          enabled: false,
                        ),
                      ),
                      SizedBox(
                        width: DeviceUtilities.getScreenWidth(context) * 0.7,
                        child: TextFormField(
                            decoration: InputDecoration(
                              contentPadding: EdgeInsets.all(20),
                              labelText: 'Mobile Number',
                            ),
                            keyboardType: TextInputType.phone,
                            controller: widget._mobileNumberController,
                            validator: AppValidators.validatePhoneNumber),
                      ),
                    ],
                  ),
                  if (!widget._isLogin)
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        SizedBox(height: 20),
                        Text(
                          'Enter your name',
                          style: Theme.of(context).textTheme.bodyMedium,
                        ),
                        SizedBox(height: 8),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          // spacing: AppSizes.spaceBtwInputFields,
                          children: [
                            SizedBox(
                              width: DeviceUtilities.getScreenWidth(context) * 0.43,
                              child: TextFormField(
                                decoration: InputDecoration(
                                  labelText: 'First Name',
                                  contentPadding: EdgeInsets.all(20),
                                ),
                                controller: widget._firstNameController,
                                validator: AppValidators.validateName,
                              ),
                            ),
                            SizedBox(
                              width: DeviceUtilities.getScreenWidth(context) * 0.43,
                              child: TextFormField(
                                  decoration: InputDecoration(
                                    contentPadding: EdgeInsets.all(20),
                                    labelText: 'Last Name',
                                  ),
                                  keyboardType: TextInputType.phone,
                                  controller: widget._lastNameController,
                                  validator: AppValidators.validateName),
                            ),
                          ],
                        ),
                        SizedBox(height: 20),
                        Text(
                          'Enter your email',
                          style: Theme.of(context).textTheme.bodyMedium,
                        ),
                        SizedBox(height: 8),
                        TextFormField(
                          decoration: InputDecoration(
                            labelText: 'yourmail@domain.com',
                            contentPadding: EdgeInsets.all(20),
                          ),
                          controller: widget._emailController,
                          validator: AppValidators.validateEmail,
                        ),
                      ],
                    ),
                  SizedBox(height: 20),
                  GestureDetector(
                    onTap: widget._toggleIsLogin,
                    child: Text(
                      widget._isLogin ? 'Dont have an account? Register' : 'Already have an account? Login',
                      style: Theme.of(context)
                          .textTheme
                          .labelLarge!
                          .copyWith(color: const Color.fromARGB(255, 15, 50, 189)),
                    ),
                  )
                ],
              )),
        ],
      ),
    );
  }
}
