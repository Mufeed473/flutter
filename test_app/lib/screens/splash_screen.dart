import 'dart:async';

import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '../utils/colors.dart';
import 'login_screen.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen>
    with SingleTickerProviderStateMixin {
  late AnimationController controller;

  late Animation<double> scaleAnimation;

  @override
  void initState() {
    super.initState();

    // =========================
    // ANIMATION
    // =========================

    controller = AnimationController(
      vsync: this,

      duration: const Duration(seconds: 2),
    );

    scaleAnimation = Tween<double>(
      begin: 0.6,
      end: 1,
    ).animate(CurvedAnimation(parent: controller, curve: Curves.elasticOut));

    controller.forward();

    // =========================
    // NAVIGATION
    // =========================

    Timer(const Duration(seconds: 3), () {
      Navigator.pushReplacement(
        context,

        MaterialPageRoute(builder: (_) => const LoginScreen()),
      );
    });
  }

  @override
  void dispose() {
    controller.dispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.primary,

      body: Center(
        child: ScaleTransition(
          scale: scaleAnimation,

          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,

            children: [
              // =========================
              // LOGO
              // =========================
              Container(
                padding: const EdgeInsets.all(30),

                decoration: BoxDecoration(
                  color: Colors.white,

                  borderRadius: BorderRadius.circular(30),
                ),

                child: const Icon(
                  Icons.local_hospital,

                  size: 90,

                  color: AppColors.primary,
                ),
              ),

              const SizedBox(height: 30),

              // =========================
              // APP NAME
              // =========================
              Text(
                "Hospital AI",

                style: GoogleFonts.poppins(
                  color: Colors.white,

                  fontSize: 34,

                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 10),

              Text(
                "Smart Medical Test Finder",

                style: GoogleFonts.poppins(color: Colors.white70, fontSize: 16),
              ),

              const SizedBox(height: 40),

              const CircularProgressIndicator(color: Colors.white),
            ],
          ),
        ),
      ),
    );
  }
}
