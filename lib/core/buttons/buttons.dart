import 'package:flutter/material.dart';
import 'package:pl_connect_mobile/core/theme/color_pallete.dart';

class Button extends StatelessWidget {
  final VoidCallback onPress;
  final Color backgroundColor;
  final String buttonText;
  // final Widget buttonText;
  const Button({
    super.key,
    required this.onPress,
    required this.buttonText,
    required this.backgroundColor,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      height: 55,
      child: ElevatedButton(
        style: ElevatedButton.styleFrom(
          backgroundColor: backgroundColor,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(10.0),
          ),
        ),
        onPressed: onPress,
        child: Text(
          buttonText,
          style: TextStyle(
            fontSize: 18.0,
            color: AppColorPallet.whiteTextColor,
          ),
        ),
      ),
    );
  }
}
