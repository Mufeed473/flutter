class ChatMessageModel {

  String message;

  final bool isUser;

  ChatMessageModel({

    required this.message,
    required this.isUser,
  });

  // =========================
  // TO MAP
  // =========================

  Map<String, dynamic> toMap() {

    return {

      "message": message,
      "isUser": isUser,
    };
  }

  // =========================
  // FROM MAP
  // =========================

  factory ChatMessageModel.fromMap(

    Map<String, dynamic> map,

  ) {

    return ChatMessageModel(

      message: map["message"],

      isUser: map["isUser"],
    );
  }
}