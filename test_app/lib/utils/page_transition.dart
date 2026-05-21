import 'package:flutter/material.dart';

class PageTransitionAnimation {
  static Route createRoute(Widget page) {
    return PageRouteBuilder(
      transitionDuration: const Duration(milliseconds: 500),

      pageBuilder: (context, animation, secondaryAnimation) {
        return page;
      },

      transitionsBuilder: (context, animation, secondaryAnimation, child) {
        // =========================
        // SLIDE ANIMATION
        // =========================

        const begin = Offset(1.0, 0.0);

        const end = Offset.zero;

        const curve = Curves.easeInOut;

        var tween = Tween(
          begin: begin,
          end: end,
        ).chain(CurveTween(curve: curve));

        var offsetAnimation = animation.drive(tween);

        // =========================
        // FADE
        // =========================

        return FadeTransition(
          opacity: animation,

          child: SlideTransition(position: offsetAnimation, child: child),
        );
      },
    );
  }
}
