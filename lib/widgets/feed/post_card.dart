import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';

import '../../models/post.dart';
import '../../providers/home_feed_provider.dart';
import '../common/app_snackbar.dart';
import 'pinch_zoom_overlay_image.dart';

class PostCard extends StatefulWidget {
  const PostCard({super.key, required this.post});

  final Post post;

  @override
  State<PostCard> createState() => _PostCardState();
}

class _PostCardState extends State<PostCard> {
  late final PageController _pageController;
  int _currentIndex = 0;

  String _formatCompactCount(int value) {
    if (value >= 1000) {
      final double compact = value / 1000;
      final String formatted = compact >= 10
          ? compact.toStringAsFixed(0)
          : compact.toStringAsFixed(1);
      return '${formatted}K';
    }
    return value.toString();
  }

  @override
  void initState() {
    super.initState();
    _pageController = PageController();
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final HomeFeedProvider provider = context.watch<HomeFeedProvider>();
    final bool isLiked = provider.isPostLiked(widget.post.id);
    final bool isSaved = provider.isPostSaved(widget.post.id);
    final int likeCount = provider.likeTapCountFor(widget.post.id);
    final int commentCount = provider.commentTapCountFor(widget.post.id);
    final int repostCount = provider.repostTapCountFor(widget.post.id);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 9),
          child: Row(
            children: <Widget>[
              CircleAvatar(
                radius: 22,
                backgroundColor: const Color(0xFF1D1D1D),
                child: ClipOval(
                  child: CachedNetworkImage(
                    imageUrl: widget.post.userAvatarUrl,
                    width: 44,
                    height: 44,
                    fit: BoxFit.cover,
                    errorWidget: (_, __, ___) => const _AssetPostIcon(
                      assetPath: 'assets/icons/person_placeholder_icon.png',
                      color: Colors.white70,
                      size: 18,
                      scale: 0.95,
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: <Widget>[
                    Row(
                      children: <Widget>[
                        Flexible(
                          child: Text(
                            widget.post.username,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: const TextStyle(
                              fontWeight: FontWeight.w700,
                              fontSize: 14,
                            ),
                          ),
                        ),
                        if (widget.post.isVerified) ...<Widget>[
                          const SizedBox(width: 1),
                          const _AssetPostIcon(
                            assetPath: 'assets/icons/verification_icon.png',
                            color: Colors.white,
                            size: 16,
                            scale: 0.8,
                          ),
                        ],
                      ],
                    ),
                    const SizedBox(height: 2),
                    Row(
                      children: <Widget>[
                        const _AssetPostIcon(
                          assetPath: 'assets/icons/music_note_icon.png',
                          size: 13,
                          color: Colors.white,
                          scale: 0.92,
                        ),
                        const SizedBox(width: 2),
                        Expanded(
                          child: Text(
                            '${widget.post.username} - ${widget.post.audioLabel}',
                            style: const TextStyle(
                              fontSize: 12,
                              color: Colors.white,
                            ),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                      ],
                    ),
                    if (widget.post.location.isNotEmpty)
                      Text(
                        widget.post.location,
                        style: const TextStyle(
                          fontSize: 11,
                          color: Color(0xFFB5B5B5),
                        ),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                  ],
                ),
              ),
              IconButton(
                icon: const Icon(
                  Icons.more_horiz,
                  color: Colors.white,
                  size: 22,
                ),
                onPressed: () => showAppSnackbar(
                  context,
                  'More actions are not implemented yet.',
                ),
              ),
            ],
          ),
        ),
        SizedBox(
          height: MediaQuery.of(context).size.width * 1.24,
          child: widget.post.imageUrls.length == 1
              ? PinchZoomOverlayImage(
                  imageUrl: widget.post.imageUrls.first,
                  heroTag: '${widget.post.id}_0',
                )
              : PageView.builder(
                  controller: _pageController,
                  onPageChanged: (int index) {
                    setState(() {
                      _currentIndex = index;
                    });
                  },
                  itemCount: widget.post.imageUrls.length,
                  itemBuilder: (BuildContext context, int index) {
                    return PinchZoomOverlayImage(
                      imageUrl: widget.post.imageUrls[index],
                      heroTag: '${widget.post.id}_$index',
                    );
                  },
                ),
        ),
        if (widget.post.imageUrls.length > 1)
          Padding(
            padding: const EdgeInsets.only(top: 8, bottom: 5),
            child: Center(
              child: AnimatedSmoothIndicator(
                activeIndex: _currentIndex,
                count: widget.post.imageUrls.length,
                effect: const SlideEffect(
                  dotColor: Color(0xFF525A67),
                  activeDotColor: Color(0xFF5A74FF),
                  dotHeight: 6,
                  dotWidth: 6,
                  spacing: 3,
                ),
              ),
            ),
          ),
        Padding(
          padding: const EdgeInsets.fromLTRB(12, 2, 12, 8),
          child: Row(
            children: <Widget>[
              InkWell(
                borderRadius: BorderRadius.circular(24),
                onTap: () => provider.incrementLike(widget.post.id),
                child: Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 4,
                    vertical: 6,
                  ),
                  child: Row(
                    children: <Widget>[
                      Icon(
                        isLiked ? Icons.favorite : Icons.favorite_border,
                        size: 22,
                        color: isLiked ? const Color(0xFFED4956) : Colors.white,
                      ),
                      const SizedBox(width: 6),
                      Text(
                        _formatCompactCount(likeCount),
                        style: const TextStyle(
                          fontSize: 19,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(width: 7),
              InkWell(
                borderRadius: BorderRadius.circular(24),
                onTap: () => showAppSnackbar(
                  context,
                  'Comments are not implemented in this assignment.',
                ),
                child: Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 4,
                    vertical: 6,
                  ),
                  child: Row(
                    children: <Widget>[
                      const _AssetPostIcon(
                        assetPath:
                            'assets/icons/comment_round_outline_icon.png',
                        size: 22,
                        color: Colors.white,
                        scale: 0.95,
                      ),
                      const SizedBox(width: 6),
                      Text(
                        _formatCompactCount(commentCount),
                        style: const TextStyle(
                          fontSize: 19,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(width: 7),
              InkWell(
                borderRadius: BorderRadius.circular(24),
                onTap: () => provider.incrementRepost(widget.post.id),
                child: Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 4,
                    vertical: 6,
                  ),
                  child: Row(
                    children: <Widget>[
                      const _AssetPostIcon(
                        assetPath: 'assets/icons/repost_icon.png',
                        size: 22,
                        color: Colors.white,
                        scale: 0.93,
                      ),
                      const SizedBox(width: 6),
                      Text(
                        _formatCompactCount(repostCount),
                        style: const TextStyle(
                          fontSize: 19,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(width: 3),
              IconButton(
                onPressed: () => showAppSnackbar(
                  context,
                  'Share is not implemented in this assignment.',
                ),
                padding: EdgeInsets.zero,
                constraints: const BoxConstraints.tightFor(
                  width: 34,
                  height: 34,
                ),
                icon: const _AssetPostIcon(
                  assetPath: 'assets/icons/share_icon.png',
                  size: 22,
                  color: Colors.white,
                  scale: 0.91,
                ),
              ),
              const Spacer(),
              IconButton(
                onPressed: () => provider.toggleSave(widget.post.id),
                padding: EdgeInsets.zero,
                constraints: const BoxConstraints.tightFor(
                  width: 34,
                  height: 34,
                ),
                icon: _AssetPostIcon(
                  assetPath: isSaved
                      ? 'assets/icons/bookmark_filled_icon.png'
                      : 'assets/icons/bookmark_outline_icon.png',
                  size: 22,
                  color: Colors.white,
                  scale: 0.92,
                ),
              ),
            ],
          ),
        ),
        Padding(
          padding: const EdgeInsets.fromLTRB(14, 5, 14, 3),
          child: RichText(
            text: TextSpan(
              style: const TextStyle(color: Colors.white, fontSize: 13),
              children: <InlineSpan>[
                TextSpan(
                  text: '${widget.post.username} ',
                  style: const TextStyle(fontWeight: FontWeight.w600),
                ),
                TextSpan(text: widget.post.caption),
              ],
            ),
          ),
        ),
        Padding(
          padding: const EdgeInsets.fromLTRB(14, 2, 14, 14),
          child: Text(
            'View all $commentCount comments - ${widget.post.postedAgo}',
            style: const TextStyle(fontSize: 12, color: Color(0xFF9A9A9A)),
          ),
        ),
      ],
    );
  }
}

class _AssetPostIcon extends StatelessWidget {
  const _AssetPostIcon({
    required this.assetPath,
    required this.size,
    this.scale = 1,
    this.color = Colors.white,
  });

  final String assetPath;
  final double size;
  final double scale;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Transform.scale(
      scale: scale,
      child: SizedBox.square(
        dimension: size,
        child: Image.asset(
          assetPath,
          color: color,
          fit: BoxFit.contain,
          filterQuality: FilterQuality.medium,
        ),
      ),
    );
  }
}
