// import 'package:flutter/material.dart';
// import '../utils/colors.dart';

// class HomeScreen extends StatelessWidget {
//   const HomeScreen({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: AppColors.background,

//       appBar: AppBar(
//         backgroundColor: AppColors.primary,
//         title: const Text(
//           'Home Screen',
//           style: TextStyle(color: Colors.white),
//         ),
//       ),

//       body: const Center(
//         child: Text(
//           'Welcome to Flutter App ',
//           style: TextStyle(
//             fontSize: 28,
//             fontWeight: FontWeight.bold,
//           ),
//         ),
//       ),
//     );
//   }
// }

import 'package:flutter/material.dart';
import '../widgets/hospital_card.dart';
import '../data/hospital_data.dart';
import '../utils/colors.dart';
import 'package:google_fonts/google_fonts.dart';

import 'hospital_details_screen.dart';
import 'ai_search_screen.dart';
import '../utils/page_transition.dart';

class HomeScreen extends StatelessWidget {

  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {

    List<Color> cardColors = [

      Colors.blue,
      Colors.green,
      Colors.orange,
      Colors.purple,
      Colors.red,

    ];

    return Scaffold(

      backgroundColor: AppColors.background,

      body: SafeArea(

        child: Padding(

          padding: const EdgeInsets.all(20),

          child: Column(

            crossAxisAlignment: CrossAxisAlignment.start,

            children: [

              const SizedBox(height: 10),

              // =========================
              // TITLE
              // =========================

              Text(

                "List of Hospitals We Have 🏥",

                style: GoogleFonts.poppins(

                  fontSize: 28,

                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 10),

              Text(

                "Choose a hospital to view available tests and prices",

                style: GoogleFonts.poppins(

                  color: Colors.grey.shade600,
                  fontSize: 15,
                ),
              ),

              const SizedBox(height: 25),

              // =========================
              // HOSPITAL LIST
              // =========================

             Expanded(

  child: ListView.builder(

    itemCount: hospitals.length,

    itemBuilder: (context, index) {

      final hospital = hospitals[index];

      return HospitalCard(

        hospital: hospital,

        color: cardColors[index],

        onTap: () {

        Navigator.push(

  context,

  PageTransitionAnimation.createRoute(

    HospitalDetailsScreen(
      hospital: hospital,
    ),
  ),
);
        },
      );
    },
  ),
),

              const SizedBox(height: 10),

              // =========================
              // AI SEARCH BUTTON
              // =========================

              SizedBox(

                width: double.infinity,
                height: 65,

                child: ElevatedButton(

                  style: ElevatedButton.styleFrom(

                    backgroundColor: Colors.deepPurple,

                    elevation: 10,

                    shape: RoundedRectangleBorder(

                      borderRadius: BorderRadius.circular(22),
                    ),
                  ),

                  onPressed: () {

                    Navigator.push(

                      context,

                      PageRouteBuilder(

                        transitionDuration:
                            const Duration(milliseconds: 700),

                        pageBuilder:
                            (_, animation, secondaryAnimation) {

                          return FadeTransition(

                            opacity: animation,

                            child: const AISearchScreen(),
                          );
                        },
                      ),
                    );
                  },

                  child: Text(

                    "Search Here 🔍",

                    style: GoogleFonts.poppins(

                      fontSize: 18,

                      fontWeight: FontWeight.bold,

                      color: Colors.white,
                    ),
                  ),
                ),
              ),

            ],
          ),
        ),
      ),
    );
  }
}


