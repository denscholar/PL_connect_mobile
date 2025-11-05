import 'package:flutter/material.dart';
import 'package:pl_connect_mobile/core/buttons/buttons.dart';
import 'package:pl_connect_mobile/core/theme/color_pallete.dart';
import 'package:pl_connect_mobile/features/auth/presentation/pages/login_screen.dart';
import 'package:pl_connect_mobile/features/onboarding/data/onboarding_data.dart';
import 'package:pl_connect_mobile/features/onboarding/presentation/widgets/onboarding_page_view.dart';
import '../bloc/onboarding_cubit.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
// import '../widgets/onboarding_page_view.dart';
// import '../../data/onboarding_data.dart';
// import '../../data/models/onboarding_page_model.dart'

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  final PageController _controller = PageController();

  @override
  void initState() {
    super.initState();
    _controller;
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => OnboardingCubit(),
      child: Builder(
        builder: (context) {
          final cubit = context.read<OnboardingCubit>();
          return Scaffold(
            backgroundColor: const Color(0xFF101020),
            body: SafeArea(
              child: Padding(
                padding: const EdgeInsets.all(35.0),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Expanded(
                      flex: 6,
                      child: PageView.builder(
                        controller: _controller,
                        onPageChanged: (index) => cubit.nextPage(index),
                        itemCount: onboardingPages.length,
                        itemBuilder: (context, index) {
                          final page = onboardingPages[index];
                          return OnboaoardingPageView(
                            page: page,
                            currentIndex: index,
                          );
                        },
                      ),
                    ),
                    Button(
                      backgroundColor: AppColorPallet.greenColor,
                      onPress: () => {
                        if (_controller.page!.round() ==
                            onboardingPages.length - 1)
                          {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) => LoginScreen(),
                              ),
                            ),
                          }
                        else
                          {
                            _controller.nextPage(
                              duration: const Duration(milliseconds: 300),
                              curve: Curves.easeIn,
                            ),
                          },
                      },
                      buttonText: "Next",
                    ),
                    SizedBox(height: 20.0),
                    Button(
                      backgroundColor: AppColorPallet.redColor,
                      onPress: () => {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => LoginScreen(),
                          ),
                        ),
                      },
                      buttonText: "Skip",
                    ),
                    SizedBox(height: 40.0),
                  ],
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
