import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';

class SpotifySplashscreen extends StatefulWidget {
  const SpotifySplashscreen({super.key});

  @override
  State<SpotifySplashscreen> createState() => _SpotifySplashscreenState();
}

class _SpotifySplashscreenState extends State<SpotifySplashscreen> {
  bool _showLottie = true;

  @override
  void initState() {
    super.initState();
    // Start a timer to transition away from Lottie after 3 seconds
    Future.delayed(const Duration(seconds: 4), () {
      if (mounted) {
        setState(() {
          _showLottie = false;
        });
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: AnimatedSwitcher(
        duration: const Duration(milliseconds: 1000),
        transitionBuilder: (Widget child, Animation<double> animation) {
          return FadeTransition(
            opacity: animation,
            child: ScaleTransition(
              scale: Tween<double>(begin: 0.85, end: 1.0).animate(
                CurvedAnimation(parent: animation, curve: Curves.easeOutCubic),
              ),
              child: child,
            ),
          );
        },
        child: _showLottie
            ? Center(
                key: const ValueKey('lottie_animation'),
                child: Lottie.asset(
                  'assets/spotify.json',
                  repeat: false,
                  width: 250,
                  height: 250,
                  fit: BoxFit.contain,
                ),
              )
            : Container(
                key: const ValueKey('main_design'),
                width: double.infinity,
                decoration: const BoxDecoration(
                  image: DecorationImage(
                    image: NetworkImage(
                      'https://images.unsplash.com/photo-1511379938547-c1f69419868d?q=80&w=2000&auto=format&fit=crop',
                    ),
                    fit: BoxFit.cover,
                    colorFilter: ColorFilter.mode(
                      Colors.black87,
                      BlendMode.darken,
                    ),
                  ),
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Image.network(
                      'https://cdn-icons-png.flaticon.com/512/174/174872.png',
                      width: 100,
                      height: 100,
                    ),
                    const SizedBox(height: 16),
                    const Text(
                      'Spotify',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 36,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 8),
                    const Text(
                      'Millions of songs. Free on mobile.',
                      style: TextStyle(color: Colors.white70, fontSize: 16),
                    ),
                  ],
                ),
              ),
      ),
    );
  }
}
