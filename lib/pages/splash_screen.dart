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
      backgroundColor: Color(0xFFFFFDFF),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Lottie.asset(
              'assets/lottie/automobile.json',
              width: lottieSize,
              height: lottieSize,
              fit: BoxFit.contain,
            ),
            const SizedBox(height: 30),
            DefaultTextStyle(
              style: const TextStyle(
                fontSize: 24.0,
                fontWeight: FontWeight.bold,
                color: Colors.blueGrey,
              ),
              child: AnimatedTextKit(
                animatedTexts: [
                  TyperAnimatedText('Loading...'),
                  TyperAnimatedText('Calculating the fastest route...'),
                  TyperAnimatedText('Almost there...'),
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