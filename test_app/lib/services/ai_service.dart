import '../data/hospital_data.dart';

class AIService {
  // =========================
  // MEMORY
  // =========================

  static String lastHospital = "";
  static String lastTest = "";

  // =========================
  // LANGUAGE DETECTION
  // =========================

  static String detectLanguage(String text) {
    if (RegExp(r'[\u0600-\u06FF]').hasMatch(text)) {
      return "urdu";
    }

    if (text.contains("price") ||
        text.contains("cheap") ||
        text.contains("expensive") ||
        text.contains("test")) {
      return "english";
    }

    return "roman";
  }

  // =========================
  // SPELLING FIX
  // =========================

  static String normalizeQuery(String text) {
    text = text.toLowerCase();

    Map<String, String> corrections = {
      "blood sugar": "sugar",
      "glucose": "sugar",
      "diabetes": "sugar",

      "kidney function": "kidney",
      "kft": "kidney",

      "lft": "liver",
      "liver function": "liver",

      "thyroid profile": "thyroid",
      "tsh": "thyroid",

      "blood count": "cbc",
      "complete blood count": "cbc",

      "urine": "urine test",
      "pee test": "urine test",
    };

    corrections.forEach((wrong, correct) {
      text = text.replaceAll(wrong, correct);
    });

    return text;
  }

  // =========================
  // HOSPITAL MATCH
  // =========================

  static bool hospitalMatches(String query, String hospitalName) {
    query = query.toLowerCase();
    hospitalName = hospitalName.toLowerCase();

    List<String> words = hospitalName.split(" ");

    for (var word in words) {
      if (query.contains(word)) {
        return true;
      }
    }

    return false;
  }

  // =========================
  // MAIN AI FUNCTION
  // =========================

  static String getAIResponse(String query) {
    query = normalizeQuery(query);

    if (query == "hi" || query == "hello" || query == "salam") {
      if (detectLanguage(query) == "english") {
        return "Hello 👋\nHow can I help you with medical test prices today?";
      } else {
        return "Salam 👋\nAaj aap kis medical test ki price check karna chahte hain?";
      }
    }

    if (query.contains("thanks") ||
        query.contains("thank you") ||
        query.contains("shukriya")) {
      if (detectLanguage(query) == "english") {
        return "You're welcome 😊";
      } else {
        return "Khushi hui help karke 😊";
      }
    }

    if (query == "bye") {
      if (detectLanguage(query) == "english") {
        return "Goodbye 👋\nTake care!";
      } else {
        return "Allah Hafiz 👋";
      }
    }

    // =========================
    // RESET MEMORY
    // =========================

    if (query.contains("new")) {
      lastHospital = "";
      lastTest = "";
    }

    // =========================
    // SAVE HOSPITAL CONTEXT
    // =========================

    if (query.contains("aga")) {
      lastHospital = "Aga Khan Hospital";
    }

    if (query.contains("indus")) {
      lastHospital = "Indus Hospital";
    }

    if (query.contains("liaquat")) {
      lastHospital = "Liaquat National Hospital";
    }

    if (query.contains("south")) {
      lastHospital = "South City Hospital";
    }

    if (query.contains("ziauddin")) {
      lastHospital = "Ziauddin Hospital";
    }

    String lang = detectLanguage(query);

    bool highToLow =
        query.contains("high to low") ||
        query.contains("mehnga") ||
        query.contains("expensive");

    List<Map<String, dynamic>> results = [];

    // =========================
    // EXTRACT TEST KEYWORD
    // =========================

    List<String> possibleKeywords = [
      "cbc",
      "sugar",
      "glucose",
      "kidney",
      "liver",
      "thyroid",
      "urine",
      "blood",
      "cholesterol",
      "hepatitis",
      "vitamin",
      "calcium",
      "iron",
      "covid",
      "xray",
      "ct",
      "mri",
    ];

    String keyword = "";

    for (var item in possibleKeywords) {
      if (query.contains(item)) {
        keyword = item;
        break;
      }
    }
    // =========================
    // SEARCH LOGIC
    // =========================

    if (query.contains("same hospital")) {
      query += " $lastHospital";
    }

    if (query.contains("same test")) {
      query += " $lastTest";
    }

    if (query.contains("isi hospital")) {
      query += " $lastHospital";
    }

    if (query.contains("isi test")) {
      query += " $lastTest";
    }

    if (query.contains("اسی ہسپتال")) {
      query += " $lastHospital";
    }

    if (query.contains("اسی ٹیسٹ")) {
      query += " $lastTest";
    }

    for (var hospital in hospitals) {
      bool hospitalRequested = hospitalMatches(query, hospital.name);

      for (var test in hospital.tests) {
        String testName = test.testName.toLowerCase();

        if (testName.contains(keyword)) {
          // =========================
          // SAVE TEST MEMORY
          // =========================

          if (lastTest.isEmpty) {
            lastTest = test.testName;
          }

          String cleanPrice =
    test.price.split("-").first;

int price =
    int.tryParse(
      cleanPrice.replaceAll(
        RegExp(r'[^0-9]'),
        '',
      ),
    ) ?? 0;

          // =========================
          // HOSPITAL FILTER
          // =========================

          if (query.contains("aga") ||
              query.contains("liaquat") ||
              query.contains("indus") ||
              query.contains("south") ||
              query.contains("ziauddin")) {
            if (!hospitalRequested) {
              continue;
            }
          }

          results.add({
            "hospital": hospital.name,
            "test": test.testName,
            "price": price,
          });
        }
      }
    }

    // =========================
    // SORTING
    // =========================

    results.sort((a, b) {
      if (highToLow) {
        return b["price"].compareTo(a["price"]);
      }

      return a["price"].compareTo(b["price"]);
    });

    // =========================
    // NO RESULT
    // =========================

    if (results.isEmpty) {
      // =========================
      // HOSPITAL CONTEXT RESPONSE
      // =========================

      if (lastHospital.isNotEmpty) {
        if (lang == "urdu") {
          return "$lastHospital میں یہ ٹیسٹ موجود نہیں ہے۔";
        } else if (lang == "english") {
          return "This test is not available in $lastHospital.";
        } else {
          return "Yeh test $lastHospital me available nahi hai.";
        }
      }

      // =========================
      // GENERAL NO RESULT
      // =========================

      if (lang == "urdu") {
        return "معذرت، مجھے یہ ٹیسٹ نہیں ملا۔";
      } else if (lang == "english") {
        return "Sorry, I could not find this test.";
      } else {
        return "Sorry, mujhe yeh test nahi mila.";
      }
    }

    // =========================
    // RESPONSE START
    // =========================

    String response = "";

    List<String> thinkingEnglish = [
      "Analyzing your request...",
      "Searching hospital databases...",
      "Finding the best matching tests...",
    ];

    List<String> thinkingRoman = [
      "Aap ki request analyze kar raha hoon...",
      "Hospitals me matching tests dhund raha hoon...",
      "Best matching prices find ki ja rahi hain...",
    ];

    List<String> thinkingUrdu = [
      "آپ کی درخواست کا تجزیہ کیا جا رہا ہے۔۔۔",
      "ہسپتالوں میں ٹیسٹ تلاش کیے جا رہے ہیں۔۔۔",
      "بہترین قیمتیں تلاش کی جا رہی ہیں۔۔۔",
    ];

    List<String> englishReplies = [
      "Here are the best matching results:",
      "I found these test prices:",
      "These hospitals offer this test:",
    ];

    List<String> romanReplies = [
      "Yeh rahe best matching results:",
      "Mujhe yeh test mil gaye:",
      "In hospitals me yeh test available hai:",
    ];

    List<String> urduReplies = [
      "یہ رہے سب سے مناسب نتائج:",
      "مجھے یہ ٹیسٹ مل گئے ہیں:",
      "یہ ہسپتال یہ ٹیسٹ فراہم کرتے ہیں:",
    ];

    // =========================
    // RANDOM RESPONSE STYLE
    // =========================

    int randomIndex = DateTime.now().millisecond % 3;
    String thinkingText = "";

    if (lang == "urdu") {
      thinkingText = thinkingUrdu[randomIndex];
    } else if (lang == "english") {
      thinkingText = thinkingEnglish[randomIndex];
    } else {
      thinkingText = thinkingRoman[randomIndex];
    }

    if (lang == "urdu") {
      response =
          "$thinkingText\n\n"
          "${urduReplies[randomIndex]}\n\n";
    } else if (lang == "english") {
      response =
          "$thinkingText\n\n"
          "${englishReplies[randomIndex]}\n\n";
    } else {
      response =
          "$thinkingText\n\n"
          "${romanReplies[randomIndex]}\n\n";
    }

    // =========================
    // BUILD RESPONSE
    // =========================

    for (int i = 0; i < results.length; i++) {
      var item = results[i];

      if (lang == "urdu") {
        response +=
            "${i + 1}. ${item["hospital"]}\n"
            "ٹیسٹ: ${item["test"]}\n"
            "قیمت: Rs ${item["price"]}\n\n";
      } else {
        response +=
            "${i + 1}. ${item["hospital"]}\n"
            "Test: ${item["test"]}\n"
            "Price: Rs ${item["price"]}\n\n";
      }
    }

    return response;
  }
}
