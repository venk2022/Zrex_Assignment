import 'package:flutter/material.dart';

import '../models/post.dart';
import '../models/post_page.dart';
import '../models/story.dart';
import '../services/post_repository.dart';

class HomeFeedProvider extends ChangeNotifier {
  HomeFeedProvider({required PostRepository repository})
    : _repository = repository;

  final PostRepository _repository;

  final List<Story> _stories = <Story>[];
  final List<Post> _posts = <Post>[];
  final Set<String> _likedPostIds = <String>{};
  final Set<String> _savedPostIds = <String>{};

  bool _isInitialLoading = false;
  bool _isLoadingMore = false;
  bool _hasMore = true;
  int _currentPage = -1;
  String? _error;

  List<Story> get stories => _stories;
  List<Post> get posts => _posts;
  bool get isInitialLoading => _isInitialLoading;
  bool get isLoadingMore => _isLoadingMore;
  bool get hasMore => _hasMore;
  String? get error => _error;

  bool isPostLiked(String postId) => _likedPostIds.contains(postId);
  bool isPostSaved(String postId) => _savedPostIds.contains(postId);

  Future<void> initialize() async {
    if (_isInitialLoading || _posts.isNotEmpty) {
      return;
    }

    _isInitialLoading = true;
    _error = null;
    notifyListeners();

    try {
      final List<Object> response = await Future.wait<Object>(<Future<Object>>[
        _repository.fetchStories(),
        _repository.fetchPosts(page: 0),
      ]);

      final List<Story> fetchedStories = response[0] as List<Story>;
      final PostPage firstPage = response[1] as PostPage;

      _stories
        ..clear()
        ..addAll(fetchedStories);

      _posts
        ..clear()
        ..addAll(firstPage.posts);

      _currentPage = 0;
      _hasMore = firstPage.hasMore;
    } catch (_) {
      _error = 'Could not load feed. Pull to retry.';
    } finally {
      _isInitialLoading = false;
      notifyListeners();
    }
  }

  Future<void> refresh() async {
    _currentPage = -1;
    _hasMore = true;
    _error = null;
    _posts.clear();
    _stories.clear();
    notifyListeners();
    await initialize();
  }

  Future<void> fetchNextPage() async {
    if (_isInitialLoading || _isLoadingMore || !_hasMore) {
      return;
    }

    _isLoadingMore = true;
    notifyListeners();

    try {
      final int nextPage = _currentPage + 1;
      final PostPage page = await _repository.fetchPosts(page: nextPage);
      _posts.addAll(page.posts);
      _currentPage = nextPage;
      _hasMore = page.hasMore;
    } catch (_) {
      _error = 'Failed to load more posts.';
    } finally {
      _isLoadingMore = false;
      notifyListeners();
    }
  }

  void triggerPaginationIfNeeded(int postIndex) {
    if (postIndex >= _posts.length - 2) {
      fetchNextPage();
    }
  }

  void toggleLike(String postId) {
    if (_likedPostIds.contains(postId)) {
      _likedPostIds.remove(postId);
    } else {
      _likedPostIds.add(postId);
    }
    notifyListeners();
  }

  void toggleSave(String postId) {
    if (_savedPostIds.contains(postId)) {
      _savedPostIds.remove(postId);
    } else {
      _savedPostIds.add(postId);
    }
    notifyListeners();
  }
}
