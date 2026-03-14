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

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
          child: Row(
            children: <Widget>[
              CircleAvatar(
                radius: 16,
                backgroundColor: const Color(0xFF1D1D1D),
                child: ClipOval(
                  child: CachedNetworkImage(
                    imageUrl: widget.post.userAvatarUrl,
                    width: 32,
                    height: 32,
                    fit: BoxFit.cover,
                    errorWidget: (_, __, ___) =>
                        const Icon(Icons.person, color: Colors.white70),
                  ),
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: <Widget>[
                    Text(
                      widget.post.username,
                      style: const TextStyle(
                        fontWeight: FontWeight.w600,
                        fontSize: 13,
                      ),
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
                    if (widget.post.audioLabel.isNotEmpty)
                      Row(
                        children: <Widget>[
                          const Icon(
                            Icons.music_note,
                            size: 10,
                            color: Color(0xFFB5B5B5),
                          ),
                          const SizedBox(width: 2),
                          Expanded(
                            child: Text(
                              widget.post.audioLabel,
                              style: const TextStyle(
                                fontSize: 11,
                                color: Color(0xFFB5B5B5),
                              ),
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                            ),
                          ),
                        ],
                      ),
                  ],
                ),
              ),
              IconButton(
                icon: const Icon(Icons.more_horiz, color: Colors.white),
                onPressed: () => showAppSnackbar(
                  context,
                  'More actions are not implemented yet.',
                ),
              ),
            ],
          ),
        ),
        SizedBox(
          height: MediaQuery.of(context).size.width,
          child: widget.post.imageUrls.length == 1
              ? PinchZoomOverlayImage(
                  imageUrl: widget.post.imageUrls.first,
                  heroTag: '${widget.post.id}_0',
                )
              : Stack(
                  alignment: Alignment.bottomCenter,
                  children: <Widget>[
                    PageView.builder(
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
                    Positioned(
                      bottom: 10,
                      child: AnimatedSmoothIndicator(
                        activeIndex: _currentIndex,
                        count: widget.post.imageUrls.length,
                        effect: WormEffect(
                          dotColor: Colors.white.withValues(alpha: 0.36),
                          activeDotColor: Colors.white,
                          dotHeight: 6,
                          dotWidth: 6,
                        ),
                      ),
                    ),
                  ],
                ),
        ),
        Row(
          children: <Widget>[
            IconButton(
              onPressed: () => provider.toggleLike(widget.post.id),
              icon: Icon(
                isLiked ? Icons.favorite : Icons.favorite_border,
                color: isLiked ? const Color(0xFFED4956) : Colors.white,
              ),
            ),
            IconButton(
              onPressed: () => showAppSnackbar(
                context,
                'Comments are not implemented in this assignment.',
              ),
              icon: const Icon(Icons.chat_bubble_outline),
            ),
            IconButton(
              onPressed: () => showAppSnackbar(
                context,
                'Share is not implemented in this assignment.',
              ),
              icon: const Icon(Icons.send_outlined),
            ),
            const Spacer(),
            IconButton(
              onPressed: () => provider.toggleSave(widget.post.id),
              icon: Icon(isSaved ? Icons.bookmark : Icons.bookmark_border),
            ),
          ],
        ),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 14),
          child: Text(
            '${widget.post.likeCount + (isLiked ? 1 : 0)} likes',
            style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 13),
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
          padding: const EdgeInsets.fromLTRB(14, 2, 14, 2),
          child: Text(
            'View all ${widget.post.commentCount} comments',
            style: const TextStyle(fontSize: 12, color: Color(0xFF9A9A9A)),
          ),
        ),
        Padding(
          padding: const EdgeInsets.fromLTRB(14, 0, 14, 14),
          child: Text(
            widget.post.postedAgo,
            style: const TextStyle(fontSize: 11, color: Color(0xFF9A9A9A)),
          ),
        ),
      ],
    );
  }
}
