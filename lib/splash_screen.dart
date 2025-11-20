import 'package:flame2/main_game.dart';
import 'package:flame_splash_screen/flame_splash_screen.dart';
import 'package:flutter/material.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  late final FlameSplashController _controller;

  @override
  void initState() {
    super.initState();

    _controller = FlameSplashController(
      fadeInDuration: const Duration(milliseconds: 800),
      fadeOutDuration: const Duration(milliseconds: 600),
      waitDuration: const Duration(seconds: 2),
      autoStart: true,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: FlameSplashScreen(
        controller: _controller,
        theme: FlameSplashTheme.white,
        showBefore: (context) => SizedBox(
          width: double.infinity,
          height: double.infinity,
          child: Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                // SIMPLE FADE–IN LOGO
                TweenAnimationBuilder<double>(
                  tween: Tween(begin: 0.0, end: 1.0),
                  duration: const Duration(milliseconds: 800),
                  builder: (context, opacity, child) {
                    return Opacity(opacity: opacity, child: child);
                  },
                  child: Container(
                    width: 120,
                    height: 120,
                    decoration: BoxDecoration(
                     
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: const Center(
                      child: Text("🐦", style: TextStyle(fontSize: 70)),
                    ),
                  ),
                ),

                const SizedBox(height: 20),

                // GAME NAME
                const Text(
                  "FLAPPY",
                  style: TextStyle(
                    
                    fontSize: 32,
                    fontWeight: FontWeight.bold,
                    letterSpacing: 2,
                  ),
                ),

                const SizedBox(height: 12),

                Text(
                  "by Nishan Pradhan",
                  style: TextStyle(
                   
                    fontSize: 14,
                  ),
                ),
              ],
            ),
          ),
        ),

        // SIMPLE PUBG-STYLE LOADING SCREEN
        showAfter: (context) => SizedBox(
          width: double.infinity,
          height: double.infinity,
     
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const SizedBox(
                width: 45,
                height: 45,
                child: CircularProgressIndicator(
                  strokeWidth: 3,
          
                ),
              ),
              const SizedBox(height: 20),
              Text(
                "LOADING...",
                style: TextStyle(
                 
                  letterSpacing: 2,
                  fontSize: 14,
                ),
              ),
            ],
          ),
        ),

        onFinish: (context) {
          Navigator.pushReplacement(
            context,
            PageRouteBuilder(
              transitionDuration: const Duration(milliseconds: 600),
              pageBuilder: (_, a, __) =>
                  FadeTransition(opacity: a, child: const MainGame()),
            ),
          );
        },
      ),
    );
  }
}
