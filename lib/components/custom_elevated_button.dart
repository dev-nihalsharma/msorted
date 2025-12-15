import 'package:flutter/material.dart';
import 'package:msorted/utils/constants/sizes.dart';
import 'package:msorted/utils/device/device_utilities.dart';

class CustomElevatedButton extends StatefulWidget {
  const CustomElevatedButton({super.key, required this.onPressed, required this.text, this.disabled = false});

  final VoidCallback onPressed;
  final String text;
  final bool disabled;

  @override
  State<CustomElevatedButton> createState() => _CustomElevatedButtonState();
}

class _CustomElevatedButtonState extends State<CustomElevatedButton> {
  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: DeviceUtilities.getScreenWidth(context) - AppSizes.defaultSpace * 2,
      child: ElevatedButton(
        onPressed: widget.disabled ? null : widget.onPressed,
        style: Theme.of(context).elevatedButtonTheme.style,
        child: Text(
          widget.text,
          style: TextStyle(color: Colors.white, fontSize: 16),
        ),
      ),
    );
  }
}
