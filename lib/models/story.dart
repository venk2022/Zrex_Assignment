class Story {
  const Story({
    required this.id,
    required this.username,
    required this.avatarUrl,
    required this.isOwnStory,
    required this.hasUnreadStory,
  });

  final String id;
  final String username;
  final String avatarUrl;
  final bool isOwnStory;
  final bool hasUnreadStory;
}
