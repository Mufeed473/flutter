import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '../widgets/custom_button.dart';
import '../widgets/custom_textfield.dart';
import '../utils/colors.dart';

import 'signup_screen.dart';
import 'home_screen.dart';
import '../utils/page_transition.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final emailController = TextEditingController();
  final passwordController = TextEditingController();

  bool obscureText = true;

  @override
  Widget build(BuildContext context) {
    double width = MediaQuery.of(context).size.width;

    return Scaffold(
      backgroundColor: AppColors.background,

      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),

          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,

            children: [
              const SizedBox(height: 40),

              // =========================
              // TOP ICON
              // =========================
              Center(
                child: Container(
                  height: 120,
                  width: 120,

                  decoration: BoxDecoration(
                    color: Colors.white,

                    borderRadius: BorderRadius.circular(30),

                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.08),
                        blurRadius: 20,
                        offset: const Offset(0, 10),
                      ),
                    ],
                  ),

                  child: const Icon(
                    Icons.local_hospital_rounded,
                    size: 70,
                    color: AppColors.primary,
                  ),
                ),
              ),

              const SizedBox(height: 40),

              // =========================
              // WELCOME TEXT
              // =========================
              Text(
                "Welcome Back 👋",

                style: GoogleFonts.poppins(
                  fontSize: width < 400 ? 28 : 34,

                  fontWeight: FontWeight.bold,

                  color: Colors.black,
                ),
              ),

              const SizedBox(height: 10),

              Text(
                "Login to continue using Hospital AI",

                style: GoogleFonts.poppins(
                  color: Colors.grey.shade600,

                  fontSize: 16,
                ),
              ),

              const SizedBox(height: 40),

              // =========================
              // EMAIL FIELD
              // =========================
              Container(
                decoration: BoxDecoration(
                  color: Colors.white,

                  borderRadius: BorderRadius.circular(20),

                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.04),
                      blurRadius: 10,
                    ),
                  ],
                ),

                child: TextField(
                  controller: emailController,

                  decoration: InputDecoration(
                    hintText: "Email",

                    hintStyle: GoogleFonts.poppins(),

                    prefixIcon: const Icon(Icons.email_outlined),

                    border: InputBorder.none,

                    contentPadding: const EdgeInsets.symmetric(vertical: 20),
                  ),
                ),
              ),

              const SizedBox(height: 20),

              // =========================
              // PASSWORD FIELD
              // =========================
              Container(
                decoration: BoxDecoration(
                  color: Colors.white,

                  borderRadius: BorderRadius.circular(20),

                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.04),
                      blurRadius: 10,
                    ),
                  ],
                ),

                child: TextField(
                  controller: passwordController,

                  obscureText: obscureText,

                  decoration: InputDecoration(
                    hintText: "Password",

                    hintStyle: GoogleFonts.poppins(),

                    prefixIcon: const Icon(Icons.lock_outline),

                    suffixIcon: IconButton(
                      icon: Icon(
                        obscureText ? Icons.visibility_off : Icons.visibility,
                      ),

                      onPressed: () {
                        setState(() {
                          obscureText = !obscureText;
                        });
                      },
                    ),

                    border: InputBorder.none,

                    contentPadding: const EdgeInsets.symmetric(vertical: 20),
                  ),
                ),
              ),

              const SizedBox(height: 15),

              // =========================
              // FORGOT PASSWORD
              // =========================
              Align(
                alignment: Alignment.centerRight,

                child: Text(
                  "Forgot Password?",

                  style: GoogleFonts.poppins(
                    color: AppColors.primary,

                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),

              const SizedBox(height: 35),

              // =========================
              // LOGIN BUTTON
              // =========================
              SizedBox(
                width: double.infinity,
                height: 65,

                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.primary,

                    elevation: 10,

                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(22),
                    ),
                  ),

                  onPressed: () {
                    Navigator.pushReplacement(
                      context,

                      PageTransitionAnimation.createRoute(const HomeScreen()),
                    );
                  },

                  child: Text(
                    "Login",

                    style: GoogleFonts.poppins(
                      fontSize: 18,

                      fontWeight: FontWeight.bold,

                      color: Colors.white,
                    ),
                  ),
                ),
              ),

              const SizedBox(height: 30),

              // =========================
              // DIVIDER
              // =========================
              Row(
                children: [
                  Expanded(child: Divider(color: Colors.grey.shade300)),

                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 10),

                    child: Text(
                      "OR",

                      style: GoogleFonts.poppins(color: Colors.grey),
                    ),
                  ),

                  Expanded(child: Divider(color: Colors.grey.shade300)),
                ],
              ),

              const SizedBox(height: 30),

              // =========================
              // GOOGLE BUTTON
              // =========================
              Container(
                width: double.infinity,
                height: 60,

                decoration: BoxDecoration(
                  color: Colors.white,

                  borderRadius: BorderRadius.circular(20),

                  border: Border.all(color: Colors.grey.shade300),
                ),

                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,

                  children: [
                    const Icon(Icons.g_mobiledata, size: 35),

                    const SizedBox(width: 10),

                    Text(
                      "Continue with Google",

                      style: GoogleFonts.poppins(
                        fontSize: 16,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 35),

              // =========================
              // SIGNUP
              // =========================
              Row(
                mainAxisAlignment: MainAxisAlignment.center,

                children: [
                  Text("Don't have an account?", style: GoogleFonts.poppins()),

                  GestureDetector(
                    onTap: () {
                      Navigator.push(
                        context,

                        MaterialPageRoute(builder: (_) => const SignupScreen()),
                      );
                    },

                    child: Text(
                      " Sign Up",

                      style: GoogleFonts.poppins(
                        color: AppColors.primary,

                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 30),
            ],
          ),
        ),
      ),
    );
  }
}
