import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '../models/hospital_model.dart';

class HospitalDetailsScreen extends StatefulWidget {

  final HospitalModel hospital;

  const HospitalDetailsScreen({
    super.key,
    required this.hospital,
  });

  @override
  State<HospitalDetailsScreen> createState() =>
      _HospitalDetailsScreenState();
}

class _HospitalDetailsScreenState
    extends State<HospitalDetailsScreen> {

  String searchQuery = "";

  @override
  Widget build(BuildContext context) {

    final filteredTests = widget.hospital.tests
        .where((test) {

      return test.testName
          .toLowerCase()
          .contains(searchQuery.toLowerCase());

    }).toList();

    return Scaffold(

      backgroundColor: const Color(0xffF5F7FB),

      body: CustomScrollView(

        slivers: [

          // =========================
          // APP BAR
          // =========================

          SliverAppBar(

            expandedHeight: 220,

            pinned: true,

            backgroundColor: Colors.deepPurple,

            flexibleSpace: FlexibleSpaceBar(

              titlePadding:
                  const EdgeInsets.only(
                left: 20,
                bottom: 18,
              ),

              title: Text(

                widget.hospital.name,

                style: GoogleFonts.poppins(

                  fontWeight: FontWeight.bold,

                  fontSize: 18,
                ),
              ),

              background: Container(

                decoration: const BoxDecoration(

                  gradient: LinearGradient(

                    colors: [

                      Colors.deepPurple,
                      Colors.purple,

                    ],

                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                ),

                child: Center(

                  child: Icon(

                    Icons.local_hospital,

                    size: 90,

                    color: Colors.white.withOpacity(0.2),
                  ),
                ),
              ),
            ),
          ),

          // =========================
          // CONTENT
          // =========================

          SliverToBoxAdapter(

            child: Padding(

              padding: const EdgeInsets.all(20),

              child: Column(

                crossAxisAlignment:
                    CrossAxisAlignment.start,

                children: [

                  // =========================
                  // TOTAL TESTS
                  // =========================

                  Container(

                    padding: const EdgeInsets.all(18),

                    decoration: BoxDecoration(

                      color: Colors.white,

                      borderRadius:
                          BorderRadius.circular(22),

                      boxShadow: [

                        BoxShadow(

                          color:
                              Colors.black.withOpacity(0.05),

                          blurRadius: 10,
                        ),
                      ],
                    ),

                    child: Row(

                      children: [

                        Container(

                          padding:
                              const EdgeInsets.all(14),

                          decoration: BoxDecoration(

                            color: Colors.deepPurple
                                .withOpacity(0.1),

                            borderRadius:
                                BorderRadius.circular(18),
                          ),

                          child: const Icon(

                            Icons.science,

                            color: Colors.deepPurple,
                          ),
                        ),

                        const SizedBox(width: 18),

                        Column(

                          crossAxisAlignment:
                              CrossAxisAlignment.start,

                          children: [

                            Text(

                              "${filteredTests.length} Tests Available",

                              style:
                                  GoogleFonts.poppins(

                                fontSize: 18,

                                fontWeight:
                                    FontWeight.bold,
                              ),
                            ),

                            const SizedBox(height: 4),

                            Text(

                              "Search and explore all tests",

                              style:
                                  GoogleFonts.poppins(

                                color: Colors.grey,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 25),

                  // =========================
                  // SEARCH BAR
                  // =========================

                  Container(

                    padding:
                        const EdgeInsets.symmetric(
                      horizontal: 18,
                    ),

                    decoration: BoxDecoration(

                      color: Colors.white,

                      borderRadius:
                          BorderRadius.circular(22),

                      boxShadow: [

                        BoxShadow(

                          color:
                              Colors.black.withOpacity(0.05),

                          blurRadius: 10,
                        ),
                      ],
                    ),

                    child: TextField(

                      onChanged: (value) {

                        setState(() {

                          searchQuery = value;

                        });
                      },

                      decoration: InputDecoration(

                        border: InputBorder.none,

                        hintText:
                            "Search any test...",

                        hintStyle:
                            GoogleFonts.poppins(),

                        icon: const Icon(
                          Icons.search,
                        ),
                      ),
                    ),
                  ),

                  const SizedBox(height: 25),

                ],
              ),
            ),
          ),

          // =========================
          // TEST LIST
          // =========================

          SliverPadding(

            padding:
                const EdgeInsets.symmetric(
              horizontal: 20,
            ),

            sliver: SliverList(

              delegate:
                  SliverChildBuilderDelegate(

                (context, index) {

                  final test =
                      filteredTests[index];

                  return TweenAnimationBuilder(

                    duration: Duration(
                      milliseconds:
                          300 + (index * 50),
                    ),

                    tween: Tween(
                      begin: 0.0,
                      end: 1.0,
                    ),

                    builder:
                        (context, value, child) {

                      return Transform.translate(

                        offset:
                            Offset(0, 30 * (1 - value)),

                        child: Opacity(

                          opacity: value,

                          child: child,
                        ),
                      );
                    },

                    child: Container(

                      margin:
                          const EdgeInsets.only(
                        bottom: 18,
                      ),

                      padding:
                          const EdgeInsets.all(20),

                      decoration: BoxDecoration(

                        color: Colors.white,

                        borderRadius:
                            BorderRadius.circular(24),

                        boxShadow: [

                          BoxShadow(

                            color: Colors.black
                                .withOpacity(0.04),

                            blurRadius: 10,
                          ),
                        ],
                      ),

                      child: Row(

                        children: [

                          Container(

                            padding:
                                const EdgeInsets.all(14),

                            decoration: BoxDecoration(

                              color: Colors.deepPurple
                                  .withOpacity(0.1),

                              borderRadius:
                                  BorderRadius.circular(
                                      18),
                            ),

                            child: const Icon(

                              Icons.biotech,

                              color:
                                  Colors.deepPurple,
                            ),
                          ),

                          const SizedBox(width: 18),

                          Expanded(

                            child: Column(

                              crossAxisAlignment:
                                  CrossAxisAlignment
                                      .start,

                              children: [

                                Text(

                                  test.testName,

                                  style:
                                      GoogleFonts.poppins(

                                    fontWeight:
                                        FontWeight.bold,

                                    fontSize: 16,
                                  ),
                                ),

                                const SizedBox(
                                    height: 6),

                                Text(

                                  "Laboratory Test",

                                  style:
                                      GoogleFonts.poppins(

                                    color:
                                        Colors.grey,
                                  ),
                                ),
                              ],
                            ),
                          ),

                          Container(

                            padding:
                                const EdgeInsets.symmetric(
                              horizontal: 16,
                              vertical: 10,
                            ),

                            decoration: BoxDecoration(

                              color:
                                  Colors.green.shade50,

                              borderRadius:
                                  BorderRadius.circular(
                                      15),
                            ),

                            child: Text(

                              "Rs ${test.price}",

                              style:
                                  GoogleFonts.poppins(

                                color: Colors.green,

                                fontWeight:
                                    FontWeight.bold,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  );
                },

                childCount:
                    filteredTests.length,
              ),
            ),
          ),

          const SliverToBoxAdapter(
            child: SizedBox(height: 30),
          ),

        ],
      ),
    );
  }
}