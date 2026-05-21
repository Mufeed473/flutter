import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '../utils/colors.dart';
import 'home_screen.dart';
import '../utils/page_transition.dart';

class SignupScreen extends StatefulWidget {
  const SignupScreen({super.key});

  @override
  State<SignupScreen> createState() => _SignupScreenState();
}

class _SignupScreenState extends State<SignupScreen> {

  final nameController = TextEditingController();
  final emailController = TextEditingController();
  final passwordController = TextEditingController();
  final confirmPasswordController = TextEditingController();

  bool obscurePassword = true;
  bool obscureConfirmPassword = true;

  @override
  Widget build(BuildContext context) {

    double width = MediaQuery.of(context).size.width;

    return Scaffold(

      backgroundColor: AppColors.background,

      appBar: AppBar(

        backgroundColor: Colors.transparent,
        elevation: 0,

        leading: IconButton(

          icon: const Icon(
            Icons.arrow_back_ios,
            color: Colors.black,
          ),

          onPressed: () {
            Navigator.pop(context);
          },
        ),
      ),

      body: SafeArea(

        child: SingleChildScrollView(

          padding: const EdgeInsets.all(20),

          child: Column(

            crossAxisAlignment: CrossAxisAlignment.start,

            children: [

              const SizedBox(height: 10),

              // =========================
              // TOP ICON
              // =========================

              Center(

                child: Container(

                  height: 110,
                  width: 110,

                  decoration: BoxDecoration(

                    color: Colors.white,

                    borderRadius: BorderRadius.circular(28),

                    boxShadow: [

                      BoxShadow(
                        color: Colors.black.withOpacity(0.08),
                        blurRadius: 20,
                        offset: const Offset(0, 10),
                      ),

                    ],
                  ),

                  child: const Icon(
                    Icons.person_add_alt_1_rounded,
                    size: 65,
                    color: AppColors.primary,
                  ),
                ),
              ),

              const SizedBox(height: 35),

              // =========================
              // TITLE
              // =========================

              Text(

                "Create Account 🚀",

                style: GoogleFonts.poppins(

                  fontSize: width < 400 ? 28 : 34,

                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 10),

              Text(

                "Sign up to continue using Hospital AI",

                style: GoogleFonts.poppins(

                  color: Colors.grey.shade600,

                  fontSize: 16,
                ),
              ),

              const SizedBox(height: 40),

              // =========================
              // FULL NAME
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

                  controller: nameController,

                  decoration: InputDecoration(

                    hintText: "Full Name",

                    hintStyle: GoogleFonts.poppins(),

                    prefixIcon: const Icon(Icons.person_outline),

                    border: InputBorder.none,

                    contentPadding: const EdgeInsets.symmetric(
                      vertical: 20,
                    ),
                  ),
                ),
              ),

              const SizedBox(height: 20),

              // =========================
              // EMAIL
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

                    contentPadding: const EdgeInsets.symmetric(
                      vertical: 20,
                    ),
                  ),
                ),
              ),

              const SizedBox(height: 20),

              // =========================
              // PASSWORD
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

                  obscureText: obscurePassword,

                  decoration: InputDecoration(

                    hintText: "Password",

                    hintStyle: GoogleFonts.poppins(),

                    prefixIcon: const Icon(Icons.lock_outline),

                    suffixIcon: IconButton(

                      icon: Icon(

                        obscurePassword
                            ? Icons.visibility_off
                            : Icons.visibility,
                      ),

                      onPressed: () {

                        setState(() {

                          obscurePassword = !obscurePassword;

                        });
                      },
                    ),

                    border: InputBorder.none,

                    contentPadding: const EdgeInsets.symmetric(
                      vertical: 20,
                    ),
                  ),
                ),
              ),

              const SizedBox(height: 20),

              // =========================
              // CONFIRM PASSWORD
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

                  controller: confirmPasswordController,

                  obscureText: obscureConfirmPassword,

                  decoration: InputDecoration(

                    hintText: "Confirm Password",

                    hintStyle: GoogleFonts.poppins(),

                    prefixIcon: const Icon(Icons.lock_person_outlined),

                    suffixIcon: IconButton(

                      icon: Icon(

                        obscureConfirmPassword
                            ? Icons.visibility_off
                            : Icons.visibility,
                      ),

                      onPressed: () {

                        setState(() {

                          obscureConfirmPassword =
                              !obscureConfirmPassword;

                        });
                      },
                    ),

                    border: InputBorder.none,

                    contentPadding: const EdgeInsets.symmetric(
                      vertical: 20,
                    ),
                  ),
                ),
              ),

              const SizedBox(height: 35),

              // =========================
              // CREATE ACCOUNT BUTTON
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

  PageTransitionAnimation.createRoute(
    const HomeScreen(),
  ),
);
                  },

                  child: Text(

                    "Create Account",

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
              // OR DIVIDER
              // =========================

              Row(

                children: [

                  Expanded(
                    child: Divider(
                      color: Colors.grey.shade300,
                    ),
                  ),

                  Padding(

                    padding: const EdgeInsets.symmetric(horizontal: 10),

                    child: Text(

                      "OR",

                      style: GoogleFonts.poppins(
                        color: Colors.grey,
                      ),
                    ),
                  ),

                  Expanded(
                    child: Divider(
                      color: Colors.grey.shade300,
                    ),
                  ),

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

                  border: Border.all(
                    color: Colors.grey.shade300,
                  ),
                ),

                child: Row(

                  mainAxisAlignment: MainAxisAlignment.center,

                  children: [

                    const Icon(
                      Icons.g_mobiledata,
                      size: 35,
                    ),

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
              // LOGIN OPTION
              // =========================

              Center(

                child: RichText(

                  text: TextSpan(

                    text: "Already have an account? ",

                    style: GoogleFonts.poppins(
                      color: Colors.black,
                    ),

                    children: [

                      TextSpan(

                        text: "Login",

                        style: GoogleFonts.poppins(

                          color: AppColors.primary,

                          fontWeight: FontWeight.bold,
                        ),
                      ),

                    ],
                  ),
                ),
              ),

              const SizedBox(height: 30),

            ],
          ),
        ),
      ),
    );
  }
}