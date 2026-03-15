import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

import '../providers/home_feed_provider.dart';
import '../widgets/common/app_snackbar.dart';
import '../widgets/feed/feed_loading_skeleton.dart';
import '../widgets/feed/load_more_indicator.dart';
import '../widgets/feed/post_card.dart';
import '../widgets/feed/stories_tray.dart';

class HomeFeedScreen extends StatefulWidget {
  const HomeFeedScreen({super.key});

  @override
  State<HomeFeedScreen> createState() => _HomeFeedScreenState();
}

class _HomeFeedScreenState extends State<HomeFeedScreen> {
  late final ScrollController _feedScrollController;

  @override
  void initState() {
    super.initState();
    _feedScrollController = ScrollController();
  }

  @override
  void dispose() {
    _feedScrollController.dispose();
    super.dispose();
  }

  Future<void> _scrollToTop() async {
    if (!_feedScrollController.hasClients) {
      return;
    }

    await _feedScrollController.animateTo(
      0,
      duration: const Duration(milliseconds: 520),
      curve: Curves.easeInOutCubic,
    );
  }

  @override
  Widget build(BuildContext context) {
    final HomeFeedProvider provider = context.watch<HomeFeedProvider>();

    return Scaffold(
      appBar: AppBar(
        toolbarHeight: 54,
        leading: IconButton(
          icon: const Icon(Icons.add, size: 29),
          onPressed: () => showAppSnackbar(
            context,
            'Create is not implemented in this assignment.',
          ),
        ),
        centerTitle: true,
        title: Text(
          'Instagram',
          style: GoogleFonts.grandHotel(
            fontSize: 34,
            fontWeight: FontWeight.w500,
            color: Colors.white,
            height: 0.95,
          ),
        ),
        actions: <Widget>[
          IconButton(
            icon: const Icon(Icons.favorite_border, size: 29),
            onPressed: () => showAppSnackbar(
              context,
              'Notifications are not implemented in this assignment.',
            ),
          ),
          const SizedBox(width: 10),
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
                controller: _feedScrollController,
                physics: const BouncingScrollPhysics(
                  parent: AlwaysScrollableScrollPhysics(),
                ),
                slivers: <Widget>[
                  SliverToBoxAdapter(
                    child: StoriesTray(stories: provider.stories),
                  ),
                  const SliverToBoxAdapter(child: SizedBox(height: 2)),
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
        backgroundColor: const Color(0xFF0B0B0B),
        selectedItemColor: Colors.white,
        unselectedItemColor: Colors.white,
        type: BottomNavigationBarType.fixed,
        iconSize: 26,
        selectedFontSize: 0,
        unselectedFontSize: 0,
        showSelectedLabels: false,
        showUnselectedLabels: false,
        onTap: (int index) async {
          if (index == 0) {
            await _scrollToTop();
          } else {
            showAppSnackbar(
              context,
              'This tab is not implemented in this assignment.',
            );
          }
        },
        items: const <BottomNavigationBarItem>[
          BottomNavigationBarItem(
            icon: _AssetUiIcon(
              assetPath: 'assets/icons/Home_icon.png',
              scale: 0.94,
            ),
            label: '',
          ),
          BottomNavigationBarItem(
            icon: _AssetUiIcon(
              assetPath: 'assets/icons/reel_icon.png',
              scale: 0.98,
            ),
            label: '',
          ),
          BottomNavigationBarItem(
            icon: _AssetUiIcon(
              assetPath: 'assets/icons/share_icon.png',
              scale: 0.92,
            ),
            label: '',
          ),
          BottomNavigationBarItem(
            icon: _AssetUiIcon(
              assetPath: 'assets/icons/Search_icon.png',
              scale: 0.94,
            ),
            label: '',
          ),
          BottomNavigationBarItem(
            icon: _AssetUiIcon(
              assetPath: 'assets/icons/profile_outline_icon.png',
              scale: 0.95,
            ),
            label: '',
          ),
        ],
      ),
    );
  }
}

class _AssetUiIcon extends StatelessWidget {
  const _AssetUiIcon({required this.assetPath, this.scale = 1});

  final String assetPath;
  final double scale;

  @override
  Widget build(BuildContext context) {
    return Transform.scale(
      scale: scale,
      child: SizedBox.square(
        dimension: 24,
        child: Image.asset(
          assetPath,
          color: Colors.white,
          fit: BoxFit.contain,
          filterQuality: FilterQuality.medium,
        ),
      ),
    );
  }
}
