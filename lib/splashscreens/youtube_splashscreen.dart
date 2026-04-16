import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';

class YoutubeSplashscreen extends StatefulWidget {
  const YoutubeSplashscreen({super.key});

  @override
  State<YoutubeSplashscreen> createState() => _YoutubeSplashscreenState();
}

class _YoutubeSplashscreenState extends State<YoutubeSplashscreen> {
  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.lightGreen.withValues(alpha: 0.2),
      child: Center(
        child: Lottie.asset(
          'assets/youtube.json',
          height: 200,
          width: 200,
          fit: BoxFit.contain,
          repeat: false,
        ),
      ),
    );
  }
}
