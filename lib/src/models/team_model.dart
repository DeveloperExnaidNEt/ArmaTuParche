import 'dart:convert';
Team TeamFromJson(String str) => Team.fromJson(json.decode(str));

String TeamToJson(Team data) => json.encode(data.toJson());class Team {
  String? id;
  String? name;
  String? image;
  String? description;
  int? membersCount;

  List<Team>? toList = [];

  Team({
    required this.id,
    required this.name,
    required this.image,
    required this.description,
    required this.membersCount,
  });

  factory Team.fromJson(Map<String, dynamic> json) => Team(
    id: json["id"] is int ? json["id"].toString() : json['id'],
    name: json["name"],
    image: json["image"],
    description: json["description"],
    membersCount: json["membersCount"],

  );

  Team.fromJsonList(List<dynamic> jsonList) {
    if (jsonList == null) return;
    jsonList.forEach((item) {
      Team product = Team.fromJson(item);
      toList!.add(product);
    });
  }

  Map<String, dynamic> toJson() => {
    "id": id,
    "name": name,
    "image": image,
    "description": description,
    "membersCount": membersCount,

  };

  static bool isInteger(num value) =>
      value is int || value == value.roundToDouble();
}
