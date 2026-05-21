import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class MessageBubble extends StatelessWidget {

  final bool isUser;
  final String message;

  const MessageBubble({

    super.key,

    required this.isUser,
    required this.message,
  });

  @override
  Widget build(BuildContext context) {

    return Align(

      alignment: isUser
          ? Alignment.centerRight
          : Alignment.centerLeft,

      child: AnimatedContainer(

        duration:
            const Duration(milliseconds: 300),

        margin:
            const EdgeInsets.only(
          bottom: 15,
        ),

        padding:
            const EdgeInsets.all(16),

        constraints: BoxConstraints(

          maxWidth:
              MediaQuery.of(context)
                      .size
                      .width *
                  0.78,
        ),

        decoration: BoxDecoration(

          color: isUser
              ? Colors.deepPurple
              : Colors.white,

          borderRadius:
              BorderRadius.only(

            topLeft:
                const Radius.circular(22),

            topRight:
                const Radius.circular(22),

            bottomLeft:
                Radius.circular(
              isUser ? 22 : 0,
            ),

            bottomRight:
                Radius.circular(
              isUser ? 0 : 22,
            ),
          ),

          boxShadow: [

            BoxShadow(

              color: Colors.black
                  .withOpacity(0.05),

              blurRadius: 10,
            ),
          ],
        ),

        child: Text(

          message,

          style:
              GoogleFonts.poppins(

            color: isUser
                ? Colors.white
                : Colors.black87,

            fontSize: 15,

            height: 1.6,
          ),
        ),
      ),
    );
  }
}