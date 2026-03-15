import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';

class PinchZoomOverlayImage extends StatefulWidget {
  const PinchZoomOverlayImage({
    super.key,
    required this.imageUrl,
    required this.heroTag,
  });

  final String imageUrl;
  final String heroTag;

  @override
  State<PinchZoomOverlayImage> createState() => _PinchZoomOverlayImageState();
}

class _PinchZoomOverlayImageState extends State<PinchZoomOverlayImage>
    with SingleTickerProviderStateMixin {
  OverlayEntry? _overlayEntry;
  late final AnimationController _controller;
  Animation<double>? _scaleAnimation;
  Animation<Offset>? _offsetAnimation;

  bool _isOverlayVisible = false;
  double _scale = 1;
  Offset _imageOrigin = Offset.zero;
  Offset _overlayOffset = Offset.zero;
  Offset _startFocalPoint = Offset.zero;
  Size _imageSize = Size.zero;

  @override
  void initState() {
    super.initState();
    _controller =
        AnimationController(
            vsync: this,
            duration: const Duration(milliseconds: 220),
          )
          ..addListener(() {
            if (_scaleAnimation != null && _offsetAnimation != null) {
              _scale = _scaleAnimation!.value;
              _overlayOffset = _offsetAnimation!.value;
              _overlayEntry?.markNeedsBuild();
            }
          })
          ..addStatusListener((AnimationStatus status) {
            if (status == AnimationStatus.completed && _overlayEntry != null) {
              _removeOverlay(shouldRebuild: true);
            }
          });
  }

  @override
  void dispose() {
    _removeOverlay(shouldRebuild: false);
    _controller.dispose();
    super.dispose();
  }

  void _createOverlay() {
    if (_overlayEntry != null) {
      return;
    }

    final OverlayState overlayState = Overlay.of(context, rootOverlay: true);
    _overlayEntry = OverlayEntry(
      builder: (BuildContext context) {
        final double dimOpacity = ((_scale - 1) / 2).clamp(0.0, 0.6);
        return Stack(
          children: <Widget>[
            Positioned.fill(
              child: IgnorePointer(
                child: ColoredBox(
                  color: Colors.black.withValues(alpha: dimOpacity),
                ),
              ),
            ),
            Positioned(
              left: _overlayOffset.dx,
              top: _overlayOffset.dy,
              width: _imageSize.width,
              height: _imageSize.height,
              child: Transform.scale(
                scale: _scale,
                alignment: Alignment.center,
                child: _buildImage(),
              ),
            ),
          ],
        );
      },
    );

    overlayState.insert(_overlayEntry!);
    setState(() {
      _isOverlayVisible = true;
    });
  }

  void _removeOverlay({required bool shouldRebuild}) {
    _overlayEntry?.remove();
    _overlayEntry = null;
    if (shouldRebuild && mounted) {
      setState(() {
        _isOverlayVisible = false;
        _scale = 1;
      });
    } else {
      _isOverlayVisible = false;
      _scale = 1;
    }
  }

  Widget _buildImage() {
    return Hero(
      tag: widget.heroTag,
      child: CachedNetworkImage(
        imageUrl: widget.imageUrl,
        fit: BoxFit.cover,
        width: double.infinity,
        height: double.infinity,
        errorWidget: (_, __, ___) => Container(
          color: const Color(0xFF121212),
          child: const Center(
            child: ImageIcon(
              AssetImage('assets/icons/broken_image_placeholder_icon.png'),
              color: Colors.white70,
              size: 28,
            ),
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onScaleStart: (ScaleStartDetails details) {
        _controller.stop();

        final RenderBox renderBox = context.findRenderObject()! as RenderBox;
        _imageOrigin = renderBox.localToGlobal(Offset.zero);
        _imageSize = renderBox.size;
        _overlayOffset = _imageOrigin;
        _startFocalPoint = details.focalPoint;
        _scale = 1;
        _createOverlay();
      },
      onScaleUpdate: (ScaleUpdateDetails details) {
        if (_overlayEntry == null) {
          return;
        }

        final Offset delta = details.focalPoint - _startFocalPoint;
        _scale = details.scale.clamp(1.0, 4.0);
        _overlayOffset = _imageOrigin + delta;
        _overlayEntry?.markNeedsBuild();
      },
      onScaleEnd: (_) {
        if (_overlayEntry == null) {
          return;
        }

        _scaleAnimation = Tween<double>(begin: _scale, end: 1).animate(
          CurvedAnimation(parent: _controller, curve: Curves.easeOutCubic),
        );
        _offsetAnimation =
            Tween<Offset>(begin: _overlayOffset, end: _imageOrigin).animate(
              CurvedAnimation(parent: _controller, curve: Curves.easeOutCubic),
            );

        _controller
          ..reset()
          ..forward();
      },
      child: AnimatedOpacity(
        duration: const Duration(milliseconds: 100),
        opacity: _isOverlayVisible ? 0 : 1,
        child: _buildImage(),
      ),
    );
  }
}
