import 'package:flutter/material.dart';
import 'package:pl_connect_mobile/core/secrets/supabase_secrets.dart';
import 'package:pl_connect_mobile/core/theme/theme.dart';
import 'package:pl_connect_mobile/features/onboarding/presentation/pages/onboarding_screen.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  final supabase = await Supabase.initialize(
    url: Secrets.supabaseURL,
    anonKey: Secrets.supabaseAnonKey,
  );
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'PL Connect ',
      theme: AppTheme.darkTheme,
      home: OnboardingScreen(),
    );
  }
}
