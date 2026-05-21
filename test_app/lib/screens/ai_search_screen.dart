import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '../models/chat_message_model.dart';
import '../services/ai_service.dart';
import '../services/chat_storage_service.dart';
import '../widgets/chat_bubble.dart';

class AISearchScreen extends StatefulWidget {
  const AISearchScreen({super.key});

  @override
  State<AISearchScreen> createState() =>
      _AISearchScreenState();
}

class _AISearchScreenState
    extends State<AISearchScreen> {

  final TextEditingController messageController =
      TextEditingController();

  final ScrollController scrollController =
      ScrollController();

  List<ChatMessageModel> messages = [];

  bool isTyping = false;

  String streamedText = "";

  // =========================
  // INIT
  // =========================

  @override
  void initState() {

    super.initState();

    loadChats();
  }

  // =========================
  // LOAD SAVED CHATS
  // =========================

  void loadChats() async {

    messages =
        await ChatStorageService.loadChats();

    setState(() {});
  }

  // =========================
  // SEND MESSAGE
  // =========================

  void sendMessage() async {

    String query =
        messageController.text.trim();

    if (query.isEmpty) return;

    // USER MESSAGE

    setState(() {

      messages.add(

        ChatMessageModel(

          message: query,
          isUser: true,
        ),
      );

      isTyping = true;
    });

    await ChatStorageService.saveChats(
      messages,
    );

    messageController.clear();

    scrollToBottom();

    // =========================
    // AI DELAY
    // =========================

    await Future.delayed(

      const Duration(milliseconds: 1000),
    );

    String aiResponse =
        AIService.getAIResponse(query);

    // EMPTY AI MESSAGE

    setState(() {

      isTyping = false;

      messages.add(

        ChatMessageModel(

          message: "",
          isUser: false,
        ),
      );
    });

    // =========================
    // STREAMING EFFECT
    // =========================

    streamedText = "";

    for (int i = 0;
        i < aiResponse.length;
        i++) {

      await Future.delayed(

        const Duration(milliseconds: 8),
      );

      streamedText += aiResponse[i];

      setState(() {

        messages[messages.length - 1] =

            ChatMessageModel(

          message: streamedText,
          isUser: false,
        );
      });

      scrollToBottom();
    }

    // SAVE FINAL CHAT

    await ChatStorageService.saveChats(
      messages,
    );
  }

  // =========================
  // AUTO SCROLL
  // =========================

  void scrollToBottom() {

    Future.delayed(

      const Duration(milliseconds: 200),

      () {

        if (scrollController.hasClients) {

          scrollController.animateTo(

            scrollController
                .position
                .maxScrollExtent,

            duration:
                const Duration(milliseconds: 400),

            curve: Curves.easeOut,
          );
        }
      },
    );
  }

  // =========================
  // SUGGESTION CHIP
  // =========================

  Widget suggestionChip(String text) {

    return GestureDetector(

      onTap: () {

        messageController.text = text;

        sendMessage();
      },

      child: Container(

        margin: const EdgeInsets.only(
          right: 10,
        ),

        padding:
            const EdgeInsets.symmetric(

          horizontal: 18,
          vertical: 12,
        ),

        decoration: BoxDecoration(

          color: Colors.white,

          borderRadius:
              BorderRadius.circular(30),

          boxShadow: [

            BoxShadow(

              color: Colors.black
                  .withOpacity(0.05),

              blurRadius: 8,
            ),
          ],
        ),

        child: Text(

          text,

          style: GoogleFonts.poppins(

            fontWeight: FontWeight.w500,
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(

      backgroundColor:
          const Color(0xffECEFF3),

      // =========================
      // APP BAR
      // =========================

      appBar: AppBar(

        backgroundColor: Colors.white,

        elevation: 0,

        actions: [

          IconButton(

            onPressed: () async {

              messages.clear();

              await ChatStorageService
                  .clearChats();

              setState(() {});
            },

            icon: const Icon(

              Icons.delete_outline,

              color: Colors.red,
            ),
          ),
        ],

        title: Row(

          children: [

            Container(

              padding:
                  const EdgeInsets.all(10),

              decoration: BoxDecoration(

                color: Colors.deepPurple,

                borderRadius:
                    BorderRadius.circular(15),
              ),

              child: const Icon(

                Icons.auto_awesome,

                color: Colors.white,
              ),
            ),

            const SizedBox(width: 12),

            Column(

              crossAxisAlignment:
                  CrossAxisAlignment.start,

              children: [

                Text(

                  "Hospital AI",

                  style: GoogleFonts.poppins(

                    color: Colors.black,

                    fontWeight:
                        FontWeight.bold,

                    fontSize: 18,
                  ),
                ),

                Text(

                  "AI Assistant",

                  style: GoogleFonts.poppins(

                    color: Colors.green,

                    fontSize: 12,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),

      // =========================
      // BODY
      // =========================

      body: Column(

        children: [

          // =========================
          // SUGGESTIONS
          // =========================

          Container(

            height: 60,

            margin: const EdgeInsets.only(

              top: 10,
              left: 10,
            ),

            child: ListView(

              scrollDirection:
                  Axis.horizontal,

              children: [

                suggestionChip(
                  "CBC price",
                ),

                suggestionChip(
                  "Kidney test",
                ),

                suggestionChip(
                  "Sugar test",
                ),

                suggestionChip(
                  "Thyroid test",
                ),

                suggestionChip(
                  "Cheap liver test",
                ),
              ],
            ),
          ),

          // =========================
          // CHAT LIST
          // =========================

          Expanded(

            child: ListView.builder(

              controller: scrollController,

              padding:
                  const EdgeInsets.all(16),

              itemCount:
                  messages.length +
                      (isTyping ? 1 : 0),

              itemBuilder:
                  (context, index) {

                // =========================
                // TYPING INDICATOR
                // =========================

                if (isTyping &&
                    index == messages.length) {

                  return Align(

                    alignment:
                        Alignment.centerLeft,

                    child: Container(

                      margin:
                          const EdgeInsets.only(
                        bottom: 15,
                      ),

                      padding:
                          const EdgeInsets.all(16),

                      decoration: BoxDecoration(

                        color: Colors.white,

                        borderRadius:
                            BorderRadius.circular(
                          22,
                        ),

                        boxShadow: [

                          BoxShadow(

                            color: Colors.black
                                .withOpacity(0.05),

                            blurRadius: 10,
                          ),
                        ],
                      ),

                      child: Row(

                        mainAxisSize:
                            MainAxisSize.min,

                        children: [

                          const SizedBox(

                            height: 18,
                            width: 18,

                            child:
                                CircularProgressIndicator(

                              strokeWidth: 2,
                            ),
                          ),

                          const SizedBox(
                            width: 12,
                          ),

                          Text(

                            "Thinking...",

                            style:
                                GoogleFonts.poppins(),
                          ),
                        ],
                      ),
                    ),
                  );
                }

                final message =
                    messages[index];

                bool isUser =
                    message.isUser;

                return MessageBubble(

                  isUser: isUser,

                  message:
                      message.message,
                );
              },
            ),
          ),

          // =========================
          // INPUT AREA
          // =========================

          SafeArea(

            child: Container(

              padding:
                  const EdgeInsets.all(15),

              decoration:
                  const BoxDecoration(

                color: Colors.white,

                boxShadow: [

                  BoxShadow(

                    color: Colors.black12,

                    blurRadius: 10,
                  ),
                ],
              ),

              child: Row(

                children: [

                  Expanded(

                    child: Container(

                      padding:
                          const EdgeInsets.symmetric(
                        horizontal: 18,
                      ),

                      decoration: BoxDecoration(

                        color:
                            const Color(
                          0xffF3F4F8,
                        ),

                        borderRadius:
                            BorderRadius.circular(
                          30,
                        ),
                      ),

                      child: TextField(

                        controller:
                            messageController,

                        minLines: 1,
                        maxLines: 5,

                        onSubmitted: (_) {

                          sendMessage();
                        },

                        decoration:
                            InputDecoration(

                          hintText:
                              "Ask any medical test price...",

                          border:
                              InputBorder.none,

                          hintStyle:
                              GoogleFonts.poppins(),
                        ),
                      ),
                    ),
                  ),

                  const SizedBox(width: 10),

                  GestureDetector(

                    onTap: sendMessage,

                    child: Container(

                      height: 55,
                      width: 55,

                      decoration: BoxDecoration(

                        color: Colors.deepPurple,

                        borderRadius:
                            BorderRadius.circular(
                          18,
                        ),
                      ),

                      child: const Icon(

                        Icons.send,

                        color: Colors.white,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}