import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../providers/home_feed_provider.dart';
import '../widgets/common/app_snackbar.dart';
import '../widgets/feed/feed_loading_skeleton.dart';
import '../widgets/feed/load_more_indicator.dart';
import '../widgets/feed/post_card.dart';
import '../widgets/feed/stories_tray.dart';

class HomeFeedScreen extends StatelessWidget {
  const HomeFeedScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final HomeFeedProvider provider = context.watch<HomeFeedProvider>();

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Instagram',
          style: TextStyle(
            fontSize: 28,
            fontWeight: FontWeight.w500,
            letterSpacing: 0.3,
          ),
        ),
        actions: <Widget>[
          IconButton(
            icon: const Icon(Icons.add_box_outlined),
            onPressed: () => showAppSnackbar(
              context,
              'Create is not implemented in this assignment.',
            ),
          ),
          IconButton(
            icon: const Icon(Icons.favorite_border),
            onPressed: () => showAppSnackbar(
              context,
              'Notifications are not implemented in this assignment.',
            ),
          ),
          IconButton(
            icon: const Icon(Icons.send_outlined),
            onPressed: () => showAppSnackbar(
              context,
              'Messages are not implemented in this assignment.',
            ),
          ),
          const SizedBox(width: 4),
        ],
      ),
      body: provider.isInitialLoading
          ? const FeedLoadingSkeleton()
          : provider.error != null && provider.posts.isEmpty
          ? Center(
              child: Padding(
                padding: const EdgeInsets.all(20),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: <Widget>[
                    Text(
                      provider.error!,
                      textAlign: TextAlign.center,
                      style: const TextStyle(color: Colors.white70),
                    ),
                    const SizedBox(height: 12),
                    ElevatedButton(
                      onPressed: () => provider.initialize(),
                      child: const Text('Retry'),
                    ),
                  ],
                ),
              ),
            )
          : RefreshIndicator(
              color: Colors.white,
              backgroundColor: const Color(0xFF151515),
              onRefresh: provider.refresh,
              child: CustomScrollView(
                physics: const AlwaysScrollableScrollPhysics(),
                slivers: <Widget>[
                  SliverToBoxAdapter(
                    child: StoriesTray(stories: provider.stories),
                  ),
                  const SliverToBoxAdapter(
                    child: Divider(height: 1, color: Color(0xFF1F1F1F)),
                  ),
                  SliverList.builder(
                    itemCount:
                        provider.posts.length +
                        (provider.isLoadingMore ? 1 : 0),
                    itemBuilder: (BuildContext context, int index) {
                      if (index == provider.posts.length) {
                        return const LoadMoreIndicator();
                      }

                      provider.triggerPaginationIfNeeded(index);
                      return PostCard(post: provider.posts[index]);
                    },
                  ),
                ],
              ),
            ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: 0,
        backgroundColor: Colors.black,
        selectedItemColor: Colors.white,
        unselectedItemColor: Colors.white,
        type: BottomNavigationBarType.fixed,
        showSelectedLabels: false,
        showUnselectedLabels: false,
        onTap: (int index) {
          if (index != 0) {
            showAppSnackbar(
              context,
              'This tab is not implemented in this assignment.',
            );
          }
        },
        items: const <BottomNavigationBarItem>[
          BottomNavigationBarItem(icon: Icon(Icons.home), label: ''),
          BottomNavigationBarItem(icon: Icon(Icons.search), label: ''),
          BottomNavigationBarItem(
            icon: Icon(Icons.add_box_outlined),
            label: '',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.video_collection_outlined),
            label: '',
          ),
          BottomNavigationBarItem(icon: Icon(Icons.person_outline), label: ''),
        ],
      ),
    );
  }
}
