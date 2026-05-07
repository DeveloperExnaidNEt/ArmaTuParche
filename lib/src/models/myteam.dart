import 'dart:convert';
class Myteam {
  final int myteamId;
  final int postId;
  final int userId;
  final String createdAt;
  final int user_id;
  final String name;
  final String email;
  final String? image;
  final String userCreatedAt;

  Myteam({
    required this.myteamId,
    required this.postId,
    required this.userId,
    required this.createdAt,
    required this.user_id,
    required this.name,
    required this.email,
    this.image,
    required this.userCreatedAt,
  });

  factory Myteam.fromJson(Map<String, dynamic> json) {
    return Myteam(
      myteamId: json['myteam_id'] as int,
      postId: json['postid'] as int,
      userId: json['userid'] as int,
      createdAt: json['createdat'] as String,
      user_id: json['user_id'] as int,
      name: json['name'] as String,
      email: json['email'] as String,
      image: json['image'] as String?,
      userCreatedAt: json['user_created_at'] as String,
    );
  }
}
