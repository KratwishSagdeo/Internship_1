import 'package:flutter/material.dart';
import '../widgets/frog_carousel.dart';
import '../widgets/bottom_curve.dart';
import '../animations/slide_fade_route.dart';
import 'home_screen.dart';
import 'language_screen.dart';


class WelcomeScreen extends StatelessWidget {
  const WelcomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;

    return Scaffold(
      body: Stack(
        children: [
          // Background gradient
          Container(
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                colors: [
                  Color(0xFF081C2E),
                  Color(0xFF0B2A44),
                ],
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
              ),
            ),
          ),

          // Main content
          SafeArea(
            child: Column(
              children: [
                const SizedBox(height: 32),

                // Title
                const Text(
                  "AHOY!",
                  style: TextStyle(
                    fontSize: 34,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),

                const SizedBox(height: 6),

                const Text(
                  "Welcome aboard!",
                  style: TextStyle(
                    fontSize: 18,
                    color: Colors.white70,
                  ),
                ),

                const SizedBox(height: 24),

                const Padding(
                  padding: EdgeInsets.symmetric(horizontal: 32),
                  child: Text(
                    "Learn language as you sail\nthrough islands of adventure!",
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 15,
                      height: 1.4,
                      color: Colors.white60,
                    ),
                  ),
                ),

                const SizedBox(height: 30),

                // Frog carousel
                const FrogCarousel(),

                const SizedBox(height: 10),

                const Text(
                  "HOPPIE",
                  style: TextStyle(
                    letterSpacing: 1.5,
                    color: Colors.white70,
                    fontWeight: FontWeight.w600,
                  ),
                ),

                const Spacer(),

                // Bottom curve + button
                SizedBox(
                  height: size.height * 0.22,
                  child: Stack(
                    alignment: Alignment.topCenter,
                    children: [
                      CustomPaint(
                        size: Size(size.width, size.height * 0.22),
                        painter: BottomCurve(),
                      ),

                      Positioned(
                        top: 18,
                        child: GestureDetector(
                          onTap: () {
                            Navigator.of(context).push(
                              SlideFadeRoute(const LanguageScreen()),
                            );
                          },
                          child: Container(
                            width: 56,
                            height: 56,
                            decoration: const BoxDecoration(
                              shape: BoxShape.circle,
                              color: Color(0xFF1E6F3E),
                            ),
                            child: const Icon(
                              Icons.arrow_forward,
                              color: Colors.white,
                            ),
                          ),
                        ),

                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
