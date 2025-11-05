import 'package:flutter/material.dart';
import 'package:pl_connect_mobile/features/onboarding/data/models/onboarding_page_model.dart';
import 'package:pl_connect_mobile/features/onboarding/data/onboarding_data.dart';
import 'package:pl_connect_mobile/features/onboarding/presentation/bloc/onboarding_cubit.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class OnboaoardingPageView extends StatelessWidget {
  final OnboardingPageModel page;
  final int currentIndex;
  const OnboaoardingPageView({
    super.key,
    required this.page,
    required this.currentIndex,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Flexible(
          flex: 4,
          child: Image.asset(
            page.imagePath,
            fit: BoxFit.scaleDown,
            height: MediaQuery.of(context).size.height * 0.30,
          ),
        ),
        SizedBox(height: 30.0),
        // ⚪ Scroll Indicator (inside the page, right below image)
        BlocBuilder<OnboardingCubit, int>(
          builder: (context, activeIndex) {
            return Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: List.generate(
                onboardingPages.length,
                (index) => AnimatedContainer(
                  duration: const Duration(milliseconds: 100),
                  margin: const EdgeInsets.symmetric(horizontal: 4),
                  height: 5,
                  width: 50.0,
                  decoration: BoxDecoration(
                    color: activeIndex == index ? Colors.green : Colors.grey,
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
              ),
            );
          },
        ),
        const SizedBox(height: 30),
        Text(
          page.title,
          textAlign: TextAlign.center,
          style: const TextStyle(
            color: Colors.white,
            fontSize: 25.0,
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: 10),
        Text(
          page.subtitle,
          textAlign: TextAlign.center,
          style: const TextStyle(color: Colors.white70, fontSize: 18.0),
        ),
      ],
    );
  }
}
