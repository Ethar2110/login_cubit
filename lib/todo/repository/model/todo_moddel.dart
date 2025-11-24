// To parse this JSON data, do
//
//     final tododata = tododataFromJson(jsonString);

import 'dart:convert';

List<Tododata> tododataFromJson(String str) => List<Tododata>.from(json.decode(str).map((x) => Tododata.fromJson(x)));

String tododataToJson(List<Tododata> data) => json.encode(List<dynamic>.from(data.map((x) => x.toJson())));

class Tododata {
  int userId;
  int id;
  String title;
  bool completed;

  Tododata({
    required this.userId,
    required this.id,
    required this.title,
    required this.completed,
  });

  factory Tododata.fromJson(Map<String, dynamic> json) => Tododata(
    userId: json["userId"],
    id: json["id"],
    title: json["title"],
    completed: json["completed"],
  );

  Map<String, dynamic> toJson() => {
    "userId": userId,
    "id": id,
    "title": title,
    "completed": completed,
  };
}
