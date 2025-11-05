import 'package:flutter/material.dart';
import 'package:pl_connect_mobile/core/buttons/buttons.dart';
import 'package:pl_connect_mobile/core/theme/color_pallete.dart';
import 'package:pinput/pinput.dart';

class ReferenceCodeScreen extends StatelessWidget {
  const ReferenceCodeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(29.0),
          child: Center(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Align(
                  alignment: Alignment.centerRight,
                  child: Padding(
                    padding: EdgeInsets.symmetric(vertical: 50.0),
                    child: Text(
                      "Verification",
                      style: TextStyle(
                        color: AppColorPallet.redColor,
                        fontSize: 30.0,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),
                const Text(
                  "Enter a valid referral CODE",
                  style: TextStyle(color: Colors.white70, fontSize: 14),
                ),
                SizedBox(height: 12.0),
                // Code Input (Pinput),
                Center(
                  child: Pinput(
                    length: 6,
                    defaultPinTheme: PinTheme(
                      width: 50,
                      height: 55,
                      textStyle: const TextStyle(
                        fontSize: 20,
                        color: Colors.white,
                        fontWeight: FontWeight.w600,
                      ),
                      decoration: BoxDecoration(
                        color: const Color(0xFF2C2C38),
                        borderRadius: BorderRadius.circular(8),
                      ),
                    ),
                    focusedPinTheme: PinTheme(
                      width: 50.0,
                      height: 55.0,
                      textStyle: TextStyle(
                        fontSize: 20.0,
                        color: AppColorPallet.whiteTextColor,
                        fontWeight: FontWeight.bold,
                      ),
                      decoration: BoxDecoration(
                        color: const Color(0xFF2C2C38),
                        borderRadius: BorderRadius.circular(8),
                        border: Border.all(color: Colors.green, width: 2),
                      ),
                    ),
                    showCursor: true,
                    onCompleted: (pin) {
                      // TODO: Handle PIN submit
                      debugPrint("Entered code: $pin");
                    },
                  ),
                ),
                const SizedBox(height: 60),

                // ✅ Verify Button
                SizedBox(
                  width: double.infinity,
                  child: Button(
                    backgroundColor: AppColorPallet.greenColor,
                    onPress: () {},
                    buttonText: "Verify Account",
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
