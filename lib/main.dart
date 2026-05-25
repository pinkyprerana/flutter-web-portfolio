import 'package:flutter/material.dart';
import 'package:flutter_portfolio/core/styles/app_colors.dart';
import 'package:flutter_portfolio/view/splash/splash_view.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_fonts/google_fonts.dart';

void main() {
  runApp(const ProviderScope(child: MyApp()));
}
class MyApp extends StatelessWidget {
  const MyApp({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        scaffoldBackgroundColor: AppColors.bgColor,
        useMaterial3: true,
        textTheme: GoogleFonts.dmSansTextTheme(Theme.of(context).textTheme)
            .apply(bodyColor: Colors.white)
            .copyWith(
          bodyLarge: const TextStyle(color: AppColors.bodyTextColor),
          bodyMedium: const TextStyle(color: AppColors.bodyTextColor),
        ),
      ),

      home: SplashView()
    );
  }
}


