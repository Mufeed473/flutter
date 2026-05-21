import 'dart:convert';

import 'package:http/http.dart' as http;

class ApiService {

  // =========================
  // BASE URL
  // =========================

  static const String baseUrl =
      "http://YOUR_IP:5000";

  // =========================
  // SEND MESSAGE TO PYTHON
  // =========================

  static Future<String> askAI(
    String message,
  ) async {

    try {

      final response = await http.post(

        Uri.parse("$baseUrl/chat"),

        headers: {

          "Content-Type":
              "application/json",
        },

        body: jsonEncode({

          "message": message,
        }),
      );

      if (response.statusCode == 200) {

        final data =
            jsonDecode(response.body);

        return data["reply"];
      }

      return "Server error occurred.";

    } catch (e) {

      return "Unable to connect to AI server.";
    }
  }
}