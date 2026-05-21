import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '../models/hospital_model.dart';

class HospitalCard extends StatelessWidget {

  final HospitalModel hospital;

  final Color color;

  final VoidCallback onTap;

  const HospitalCard({

    super.key,

    required this.hospital,

    required this.color,

    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {

    return GestureDetector(

      onTap: onTap,

      child: AnimatedContainer(

        duration: const Duration(milliseconds: 300),

        margin: const EdgeInsets.only(bottom: 20),

        padding: const EdgeInsets.all(20),

        decoration: BoxDecoration(

          color: color,

          borderRadius: BorderRadius.circular(25),

          boxShadow: [

            BoxShadow(

              color: color.withOpacity(0.35),

              blurRadius: 15,

              offset: const Offset(0, 8),
            ),
          ],
        ),

        child: Row(

          children: [

            // =========================
            // ICON
            // =========================

            Container(

              padding: const EdgeInsets.all(15),

              decoration: BoxDecoration(

                color: Colors.white.withOpacity(0.2),

                borderRadius: BorderRadius.circular(18),
              ),

              child: const Icon(

                Icons.local_hospital,

                color: Colors.white,

                size: 35,
              ),
            ),

            const SizedBox(width: 20),

            // =========================
            // TEXT
            // =========================

            Expanded(

              child: Column(

                crossAxisAlignment:
                    CrossAxisAlignment.start,

                children: [

                  Text(

                    hospital.name,

                    style: GoogleFonts.poppins(

                      color: Colors.white,

                      fontSize: 20,

                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  const SizedBox(height: 6),

                  Text(

                    "${hospital.tests.length} Tests Available",

                    style: GoogleFonts.poppins(

                      color: Colors.white70,

                      fontSize: 14,
                    ),
                  ),
                ],
              ),
            ),

            // =========================
            // ARROW
            // =========================

            const Icon(

              Icons.arrow_forward_ios,

              color: Colors.white,
            ),
          ],
        ),
      ),
    );
  }
}