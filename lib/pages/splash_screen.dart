import 'package:car_route_app/core/constants/app_assets.dart';
import 'package:car_route_app/core/constants/app_colours.dart';
import 'package:car_route_app/core/constants/app_strings.dart';
import 'package:car_route_app/pages/map_screen.dart';
import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';
import 'package:animated_text_kit/animated_text_kit.dart';
import 'dart:async';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    // Navigate to MapScreen
    Timer(const Duration(seconds: 3), () {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (_) => const MapScreen()),
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final lottieSize = size.width * 0.8;

    return Scaffold(
      backgroundColor: AppColours.splashBackground,
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // Logo Animation
            Lottie.asset(
              AppAssets.lottieLogo,
              width: lottieSize,
              height: lottieSize,
              fit: BoxFit.contain,
            ),
            const SizedBox(height: 30),
            // Animated Text
            DefaultTextStyle(
              style: const TextStyle(
                fontSize: 24.0,
                fontWeight: FontWeight.bold,
                color: Colors.blueGrey,
              ),
              child: AnimatedTextKit(
                animatedTexts: [
                  TyperAnimatedText(AppStrings.splashTextOne),
                  TyperAnimatedText(AppStrings.splashTextTwo),
                  TyperAnimatedText(AppStrings.splashTextThree),
                ],
                pause: const Duration(milliseconds: 100),
                isRepeatingAnimation: false,
              ),
            ),
          ],
        ),
      ),
    );
  }
}