import 'package:flutter/material.dart';
import 'package:flutter_otp_text_field/flutter_otp_text_field.dart';
import 'package:msorted/authentication/datasource/auth_remote_datasource.dart';
import 'package:msorted/utils/constants/colors.dart';
import 'package:msorted/utils/constants/sizes.dart';
import 'package:msorted/utils/error_handling/toaster.dart';

class OtpVerificationPanel extends StatefulWidget {
  const OtpVerificationPanel({
    super.key,
    required TextEditingController mobileNumberController,
    required Key formKey,
    required Function(String) onOTPChanged,
  })  : _mobileNumberController = mobileNumberController,
        _formKey = formKey,
        _onOTPChanged = onOTPChanged;

  final TextEditingController _mobileNumberController;

  final Function(String) _onOTPChanged;
  final Key _formKey;

  @override
  State<OtpVerificationPanel> createState() => _OtpVerificationPanelState();
}

class _OtpVerificationPanelState extends State<OtpVerificationPanel> {
  @override
  Widget build(BuildContext context) {
    // String otp = widget.realOTP;

    return Container(
      padding: EdgeInsets.symmetric(horizontal: AppSizes.defaultSpace),
      child: SingleChildScrollView(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // SvgPicture.asset(AppImagery.onboarding4, width: 250, height: 400),
            SizedBox(height: AppSizes.appBarHeight),
            Form(
                key: widget._formKey,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Enter 5 digit OTP sent to +91 ${widget._mobileNumberController.text}',
                        style: Theme.of(context).textTheme.bodyLarge),
                    // SizedBox(height: 4),
                    // Text('OTP: ${otp}', style: Theme.of(context).textTheme.labelMedium),
                    SizedBox(height: 8),
                    OtpTextField(
                      numberOfFields: 5,
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      borderColor: ColorPalate.borderGrey,
                      focusedBorderColor: ColorPalate.borderBlue,
                      showFieldAsBox: true,
                      contentPadding: EdgeInsets.symmetric(vertical: 20),
                      fieldWidth: 55,
                      borderRadius: BorderRadius.all(Radius.circular(AppSizes.borderRadiusLg)),
                      borderWidth: 1.5,
                      onCodeChanged: (String code) {
                        // OTP is changing
                      },
                      onSubmit: widget._onOTPChanged,
                    ),
                    SizedBox(height: 8),
                    GestureDetector(
                      onTap: () async {
                        bool isSuccess =
                            await AuthRemoteDatasourceImpl().resendOTP(widget._mobileNumberController.text);
                        if (isSuccess) {
                          Toaster.success('OTP sent successfully');
                        }
                      },
                      child: Text(
                        "Didn't Received OTP? Resend OTP",
                        style: Theme.of(context)
                            .textTheme
                            .labelLarge!
                            .copyWith(color: const Color.fromARGB(255, 15, 50, 189)),
                      ),
                    ),
                    SizedBox(height: 100)
                  ],
                )),
          ],
        ),
      ),
    );
  }
}
