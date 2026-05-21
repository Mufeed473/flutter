import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';

import '../models/chat_message_model.dart';

class ChatStorageService {

  static const String chatKey =
      "saved_chats";

  // =========================
  // SAVE CHATS
  // =========================

  static Future<void> saveChats(

    List<ChatMessageModel> messages,

  ) async {

    final prefs =
        await SharedPreferences.getInstance();

    List<Map<String, dynamic>> jsonData =

        messages.map((message) {

      return {

        "message": message.message,
        "isUser": message.isUser,

      };

    }).toList();

    await prefs.setString(

      chatKey,
      jsonEncode(jsonData),
    );
  }

  // =========================
  // LOAD CHATS
  // =========================

  static Future<List<ChatMessageModel>>
      loadChats() async {

    final prefs =
        await SharedPreferences.getInstance();

    final data =
        prefs.getString(chatKey);

    if (data == null) {

      return [];
    }

    List decoded =
        jsonDecode(data);

    return decoded.map((item) {

      return ChatMessageModel(

        message: item["message"],
        isUser: item["isUser"],
      );

    }).toList();
  }

  // =========================
  // CLEAR CHAT
  // =========================

  static Future<void> clearChats() async {

    final prefs =
        await SharedPreferences.getInstance();

    await prefs.remove(chatKey);
  }
}