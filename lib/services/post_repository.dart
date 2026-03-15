import 'dart:math';

import '../models/post.dart';
import '../models/post_page.dart';
import '../models/story.dart';

class PostRepository {
  PostRepository();

  static const Duration _latency = Duration(milliseconds: 1500);
  static const int _maxPageIndex = 4;

  final List<String> _usernames = const [
    'saketgokhale',
    'adiiitieess',
    'its_harshuu12_',
    'nikhilramteke',
    'travel.with.ana',
    'streetlens',
    'thefitjournal',
    'ocean.diary',
    'frame.and.light',
    'midnightpixels',
  ];

  final List<String> _captions = const [
    'Night routines are underrated.',
    'Tiny moments become core memories.',
    'Still frames, loud thoughts.',
    'Somewhere between hustle and healing.',
    'POV: you needed this reset.',
    'No filter, just mood.',
    'Weekends look better outdoors.',
    'Saved this memory for later.',
  ];

  final List<String> _audioLabels = const [
    'Original audio',
    'Trending mix',
    'Lo-fi evenings',
    'Ambient city sounds',
  ];

  final List<String> _avatars = const [
    'https://picsum.photos/id/64/200/200',
    'https://picsum.photos/id/65/200/200',
    'https://picsum.photos/id/66/200/200',
    'https://picsum.photos/id/67/200/200',
    'https://picsum.photos/id/68/200/200',
    'https://picsum.photos/id/69/200/200',
    'https://picsum.photos/id/70/200/200',
    'https://picsum.photos/id/71/200/200',
    'https://picsum.photos/id/72/200/200',
    'https://picsum.photos/id/73/200/200',
  ];

  final List<List<String>> _imageSets = const [
    [
      'https://picsum.photos/id/1011/1080/1350',
      'https://picsum.photos/id/1012/1080/1350',
      'https://picsum.photos/id/1013/1080/1350',
    ],
    ['https://picsum.photos/id/1015/1080/1350'],
    [
      'https://picsum.photos/id/1020/1080/1350',
      'https://picsum.photos/id/1024/1080/1350',
    ],
    ['https://picsum.photos/id/1025/1080/1350'],
    [
      'https://picsum.photos/id/1031/1080/1350',
      'https://picsum.photos/id/1033/1080/1350',
      'https://picsum.photos/id/1035/1080/1350',
      'https://picsum.photos/id/1037/1080/1350',
    ],
    ['https://picsum.photos/id/1039/1080/1350'],
  ];

  Future<List<Story>> fetchStories() async {
    await Future<void>.delayed(_latency);

    return List<Story>.generate(
      _usernames.length,
      (int index) => Story(
        id: 'story_$index',
        username: index == 0 ? 'Your story' : _usernames[index],
        avatarUrl: _avatars[index],
        isOwnStory: index == 0,
        hasUnreadStory: index != 0,
      ),
    );
  }

  Future<PostPage> fetchPosts({required int page, int pageSize = 10}) async {
    await Future<void>.delayed(_latency);

    final Random random = Random(page + 11);
    final List<Post> posts = List<Post>.generate(pageSize, (int index) {
      final int offset = page * pageSize + index;
      final int userIndex = offset % _usernames.length;
      final int imageSetIndex = offset % _imageSets.length;

      return Post(
        id: 'post_$offset',
        username: _usernames[userIndex],
        isVerified: userIndex == 0,
        userAvatarUrl: _avatars[userIndex],
        location: random.nextBool() ? 'Mumbai, India' : 'Nagpur, India',
        audioLabel: _audioLabels[offset % _audioLabels.length],
        imageUrls: _imageSets[imageSetIndex],
        caption: _captions[offset % _captions.length],
        likeCount: 400 + random.nextInt(4200),
        commentCount: 10 + random.nextInt(400),
        postedAgo: '${1 + random.nextInt(12)}h',
      );
    });

    return PostPage(posts: posts, hasMore: page < _maxPageIndex);
  }
}
