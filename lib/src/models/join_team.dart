class JoinTeam {
  int postId;
  int userId;

  JoinTeam({
    required this.postId,
    required this.userId,
  });

  Map<String, dynamic> toJson() => {
    'post_id': postId,
    'user_id': userId,
  };
}