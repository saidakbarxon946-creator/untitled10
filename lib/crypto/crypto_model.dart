import 'dart:convert';

Gamemodel gamemodelFromJson(String str) => Gamemodel.fromJson(json.decode(str));

String gamemodelToJson(Gamemodel data) => json.encode(data.toJson());

class Gamemodel {
  List<List<int>> prices;
  List<List<double>> marketCaps;
  List<List<double>> totalVolumes;

  Gamemodel({
    required this.prices,
    required this.marketCaps,
    required this.totalVolumes,
  });

  factory Gamemodel.fromJson(Map<String, dynamic> json) => Gamemodel(
    prices: List<List<int>>.from(json["prices"].map((x) => List<int>.from(x.map((x) => x)))),
    marketCaps: List<List<double>>.from(json["market_caps"].map((x) => List<double>.from(x.map((x) => x?.toDouble())))),
    totalVolumes: List<List<double>>.from(json["total_volumes"].map((x) => List<double>.from(x.map((x) => x?.toDouble())))),
  );

  Map<String, dynamic> toJson() => {
    "prices": List<dynamic>.from(prices.map((x) => List<dynamic>.from(x.map((x) => x)))),
    "market_caps": List<dynamic>.from(marketCaps.map((x) => List<dynamic>.from(x.map((x) => x)))),
    "total_volumes": List<dynamic>.from(totalVolumes.map((x) => List<dynamic>.from(x.map((x) => x)))),
  };
}
