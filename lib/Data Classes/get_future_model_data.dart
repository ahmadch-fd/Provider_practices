import 'dart:convert';

List<GetWithFuture> GetWithFutureFromJson(String str) =>
    List<GetWithFuture>.from(
      json.decode(str).map((x) => GetWithFuture.fromJson(x)),
    );

String GetWithFutureToJson(List<GetWithFuture> data) =>
    json.encode(List<dynamic>.from(data.map((x) => x.toJson())));

class GetWithFuture {
  int postId;
  int id;
  String name;
  String email;
  String body;

  GetWithFuture({
    required this.postId,
    required this.id,
    required this.name,
    required this.email,
    required this.body,
  });

  factory GetWithFuture.fromJson(Map<String, dynamic> json) => GetWithFuture(
    postId: json["postId"],
    id: json["id"],
    name: json["name"],
    email: json["email"],
    body: json["body"],
  );

  Map<String, dynamic> toJson() => {
    "postId": postId,
    "id": id,
    "name": name,
    "email": email,
    "body": body,
  };
}
