import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';

import '../../models/story.dart';

class StoriesTray extends StatelessWidget {
  const StoriesTray({super.key, required this.stories});

  final List<Story> stories;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 116,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
        itemCount: stories.length,
        separatorBuilder: (_, __) => const SizedBox(width: 10),
        itemBuilder: (BuildContext context, int index) {
          final Story story = stories[index];
          return SizedBox(
            width: 82,
            child: Column(
              children: <Widget>[
                _StoryAvatar(story: story),
                const SizedBox(height: 4),
                Text(
                  story.username,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 11,
                    height: 1,
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}

class _StoryAvatar extends StatelessWidget {
  const _StoryAvatar({required this.story});

  final Story story;

  @override
  Widget build(BuildContext context) {
    final Widget avatar = ClipOval(
      child: CachedNetworkImage(
        imageUrl: story.avatarUrl,
        width: 60,
        height: 60,
        fit: BoxFit.cover,
        errorWidget: (_, __, ___) => Container(
          width: 60,
          height: 60,
          color: const Color(0xFF1A1A1A),
          child: const Icon(Icons.person, color: Colors.white70),
        ),
      ),
    );

    return Stack(
      clipBehavior: Clip.none,
      children: <Widget>[
        Container(
          padding: const EdgeInsets.all(2.5),
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            gradient: story.hasUnreadStory
                ? const LinearGradient(
                    colors: <Color>[
                      Color(0xFFFEDA75),
                      Color(0xFFFA7E1E),
                      Color(0xFFD62976),
                    ],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  )
                : null,
            border: story.hasUnreadStory
                ? null
                : Border.all(color: const Color(0xFF4A4A4A), width: 2),
          ),
          child: Container(
            padding: const EdgeInsets.all(2),
            decoration: const BoxDecoration(
              shape: BoxShape.circle,
              color: Colors.black,
            ),
            child: avatar,
          ),
        ),
        if (story.isOwnStory)
          Positioned(
            right: -1,
            bottom: 2,
            child: Container(
              height: 22,
              width: 22,
              decoration: BoxDecoration(
                color: const Color(0xFF0095F6),
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: Colors.black, width: 2),
              ),
              child: const Icon(Icons.add, size: 14, color: Colors.white),
            ),
          ),
      ],
    );
  }
}
