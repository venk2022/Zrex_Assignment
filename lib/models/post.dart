class Post {
  const Post({
    required this.id,
    required this.username,
    required this.isVerified,
    required this.userAvatarUrl,
    required this.location,
    required this.audioLabel,
    required this.imageUrls,
    required this.caption,
    required this.likeCount,
    required this.commentCount,
    required this.postedAgo,
  });

  final String id;
  final String username;
  final bool isVerified;
  final String userAvatarUrl;
  final String location;
  final String audioLabel;
  final List<String> imageUrls;
  final String caption;
  final int likeCount;
  final int commentCount;
  final String postedAgo;
}
