import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class AuthField extends StatelessWidget {
  final String hintText;
  final bool isObscureText;
  final Widget prefixIcon;
  final TextInputType keyboardType;
  const AuthField({
    super.key,
    required this.hintText,
    required this.prefixIcon,
    this.isObscureText = false,
    this.keyboardType = TextInputType.text,
  });

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      // validator: (value) {},
      keyboardType: keyboardType,

      obscureText: isObscureText,
      decoration: InputDecoration(prefixIcon: prefixIcon, hintText: hintText),
    );
  }
}
