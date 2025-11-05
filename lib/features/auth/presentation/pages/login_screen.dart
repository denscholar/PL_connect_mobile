import 'package:flutter/material.dart';
import 'package:pl_connect_mobile/core/buttons/buttons.dart';
import 'package:pl_connect_mobile/core/theme/color_pallete.dart';
import 'package:pl_connect_mobile/features/auth/presentation/pages/register_screen.dart';
import 'package:pl_connect_mobile/features/auth/presentation/widget/authfield.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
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
                    "Enter your phone number and password",
                    style: TextStyle(
                      color: AppColorPallet.whiteTextColor,
                      fontSize: 14.0,
                    ),
                  ),
                  SizedBox(height: 16.0),
                  AuthField(
                    keyboardType:TextInputType.number,
                    prefixIcon: Icon(Icons.phone),
                    hintText: "Phone number",
                  ),
                  SizedBox(height: 21.0),
                  AuthField(
                    isObscureText: true,
                    prefixIcon: Icon(Icons.lock_outline),
                    hintText: "Password",
                  ),
                  SizedBox(height: 9.0),
                  Align(
                    alignment: Alignment.bottomRight,
                    child: Text(
                      "Forgot Password?",
                      style: TextStyle(
                        fontSize: 14.0,
                        color: AppColorPallet.hintTextColor,
                      ),
                    ),
                  ),
                  SizedBox(height: 50.0),
                  Button(
                    onPress: () {},
                    buttonText: "Sign In",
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
                            builder: (context) => RegisterScreen(),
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
                              text: "Register",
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
