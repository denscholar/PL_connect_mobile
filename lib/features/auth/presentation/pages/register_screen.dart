import 'package:flutter/material.dart';
import 'package:pl_connect_mobile/core/buttons/buttons.dart';
import 'package:pl_connect_mobile/core/theme/color_pallete.dart';
import 'package:pl_connect_mobile/features/auth/presentation/pages/login_screen.dart';
import 'package:pl_connect_mobile/features/auth/presentation/pages/reference_code_screen.dart';
import 'package:pl_connect_mobile/features/auth/presentation/widget/auth_checkedbox.dart';
import 'package:pl_connect_mobile/features/auth/presentation/widget/authfield.dart';

class RegisterScreen extends StatefulWidget {
  const RegisterScreen({super.key});

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(29.0),
          child: Center(
            child: SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Align(
                    alignment: Alignment.centerRight,
                    child: Padding(
                      padding: const EdgeInsets.symmetric(vertical: 50.0),
                      child: Text(
                        "Sign In",
                        style: TextStyle(
                          color: AppColorPallet.redColor,
                          fontSize: 35.0,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ),
                  Text(
                    "Welcome!",
                    style: TextStyle(
                      fontSize: 30.0,
                      color: AppColorPallet.whiteTextColor,
                    ),
                  ),
                  SizedBox(height: 40.0),
                  Text(
                    "Create an account",
                    style: TextStyle(
                      color: AppColorPallet.whiteTextColor,
                      fontSize: 14.0,
                    ),
                  ),
                  SizedBox(height: 16.0),
                  AuthField(
                    keyboardType: TextInputType.number,
                    prefixIcon: Icon(Icons.phone),
                    hintText: "Enter a correct Phone number",
                  ),
                  SizedBox(height: 16.0),
                  AuthField(
                    prefixIcon: Icon(Icons.person),
                    hintText: "Enter a nickname",
                  ),
                  SizedBox(height: 21.0),
                  AuthField(
                    isObscureText: true,
                    prefixIcon: Icon(Icons.lock_outline),
                    hintText: "Enter Password",
                  ),
                  SizedBox(height: 21.0),
                  AuthField(
                    isObscureText: true,
                    prefixIcon: Icon(Icons.lock_outline),
                    hintText: "Confirm Password",
                  ),
                  SizedBox(height: 5.0),
                  CheckedBox(),
                  SizedBox(height: 30.0),
                  Button(
                    onPress: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => ReferenceCodeScreen(),
                        ),
                      );
                    },
                    buttonText: "Next",
                    backgroundColor: AppColorPallet.greenColor,
                  ),
                  SizedBox(height: 9.0),
                  Align(
                    alignment: Alignment.bottomRight,
                    child: GestureDetector(
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => LoginScreen(),
                          ),
                        );
                      },
                      child: RichText(
                        text: TextSpan(
                          text: "Don't have an account?  ",
                          style: TextStyle(
                            fontSize: 14.0,
                            fontWeight: FontWeight.bold,
                            color: AppColorPallet.hintTextColor,
                          ),
                          children: [
                            TextSpan(
                              text: "Login",
                              style: TextStyle(color: AppColorPallet.redColor),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
