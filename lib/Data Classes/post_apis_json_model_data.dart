import 'dart:convert';

Posts PostsFromJson(String str) => Posts.fromJson(json.decode(str));

String PostsToJson(Posts data) => json.encode(data.toJson());

class Posts {
  String name;
  Data data;

  Posts({required this.name, required this.data});

  factory Posts.fromJson(Map<String, dynamic> json) =>
      Posts(name: json["name"], data: Data.fromJson(json["data"]));

  Map<String, dynamic> toJson() => {"name": name, "data": data.toJson()};
}

class Data {
  int year;
  double price;
  String cpuModel;
  String hardDiskSize;

  Data({
    required this.year,
    required this.price,
    required this.cpuModel,
    required this.hardDiskSize,
  });

  factory Data.fromJson(Map<String, dynamic> json) => Data(
    year: json["year"],
    price: json["price"]?.toDouble(),
    cpuModel: json["CPU model"],
    hardDiskSize: json["Hard disk size"],
  );

  Map<String, dynamic> toJson() => {
    "year": year,
    "price": price,
    "CPU model": cpuModel,
    "Hard disk size": hardDiskSize,
  };
}
