class CryptoModel {
  int userId;
  int id;
  String title;
  String body;

  CryptoModel({
    required this.userId,
    required this.id,
    required this.title,
    required this.body,
  });

  factory CryptoModel.fromJson(Map<String, dynamic> json) => CryptoModel(
    userId: json["userId"],
    id: json["id"],
    title: json["title"],
    body: json["body"],
  );

  Map<String, dynamic> toJson() => {
    "userId": userId,
    "id": id,
    "title": title,
    "body": body,
  };

  static Map<String, String> paramsEmpty() {
    Map<String, String> params = {};
    return params;
  }

  static Map<String, String> paramsCreate(CryptoModel crypto) {
    Map<String, String> params = {};
    params.addAll({
      "title": crypto.title,
      "body": crypto.body,
      "userId": crypto.userId.toString(),
    });
    return params;
  }

  static Map<String, String> paramsUpdate(CryptoModel crypto) {
    Map<String, String> params = {};
    params.addAll({
      "title": crypto.title,
      "body": crypto.body,
      "userId": crypto.userId.toString(),
      "id": crypto.id.toString()
    });
    return params;
  }
}