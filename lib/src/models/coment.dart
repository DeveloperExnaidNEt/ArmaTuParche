import 'dart:convert';

class Comment {
  String postId;
  String userId;
  String userName;
  String userImage;
  String commentText;
  String createdAt;

  Comment({
    required this.postId,
    required this.userId,
    required this.userName,
    required this.userImage,
    required this.commentText,
    required this.createdAt,
  });

  factory Comment.fromJson(Map<String, dynamic> json) {
    return Comment(
      postId: json['postid'].toString(),
      userId: json['userid'].toString(),
      userName: json['name'] ?? 'Usuario desconocido',
      userImage: json['image'] ?? '',
      commentText: json['commenttext'] ?? '',
      createdAt: json['createdat'] ?? '',
    );
  }
}
