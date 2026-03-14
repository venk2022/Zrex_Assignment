import 'package:flutter/material.dart';
import 'package:shimmer/shimmer.dart';

class FeedLoadingSkeleton extends StatelessWidget {
  const FeedLoadingSkeleton({super.key});

  @override
  Widget build(BuildContext context) {
    final Color baseColor = const Color(0xFF2A2A2A);
    final Color highlightColor = const Color(0xFF3C3C3C);

    Widget shimmerBox({
      required double height,
      required double width,
      BorderRadius? borderRadius,
    }) {
      return Shimmer.fromColors(
        baseColor: baseColor,
        highlightColor: highlightColor,
        child: Container(
          height: height,
          width: width,
          decoration: BoxDecoration(
            color: baseColor,
            borderRadius: borderRadius ?? BorderRadius.circular(8),
          ),
        ),
      );
    }

    return CustomScrollView(
      physics: const AlwaysScrollableScrollPhysics(),
      slivers: <Widget>[
        SliverToBoxAdapter(
          child: SizedBox(
            height: 114,
            child: ListView.separated(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 12),
              itemBuilder: (_, __) => Column(
                children: <Widget>[
                  shimmerBox(
                    height: 72,
                    width: 72,
                    borderRadius: BorderRadius.circular(36),
                  ),
                  const SizedBox(height: 8),
                  shimmerBox(height: 10, width: 52),
                ],
              ),
              separatorBuilder: (_, __) => const SizedBox(width: 12),
              itemCount: 8,
            ),
          ),
        ),
        SliverList.builder(
          itemCount: 2,
          itemBuilder: (BuildContext context, int index) {
            return Padding(
              padding: const EdgeInsets.only(bottom: 18),
              child: Column(
                children: <Widget>[
                  Padding(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 14,
                      vertical: 10,
                    ),
                    child: Row(
                      children: <Widget>[
                        shimmerBox(
                          height: 34,
                          width: 34,
                          borderRadius: BorderRadius.circular(17),
                        ),
                        const SizedBox(width: 10),
                        shimmerBox(height: 10, width: 90),
                        const Spacer(),
                        shimmerBox(height: 10, width: 16),
                      ],
                    ),
                  ),
                  shimmerBox(
                    height: MediaQuery.of(context).size.width,
                    width: double.infinity,
                    borderRadius: BorderRadius.zero,
                  ),
                  const SizedBox(height: 12),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 14),
                    child: Row(
                      children: <Widget>[
                        shimmerBox(
                          height: 24,
                          width: 24,
                          borderRadius: BorderRadius.circular(12),
                        ),
                        const SizedBox(width: 14),
                        shimmerBox(
                          height: 24,
                          width: 24,
                          borderRadius: BorderRadius.circular(12),
                        ),
                        const SizedBox(width: 14),
                        shimmerBox(
                          height: 24,
                          width: 24,
                          borderRadius: BorderRadius.circular(12),
                        ),
                        const Spacer(),
                        shimmerBox(
                          height: 24,
                          width: 24,
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            );
          },
        ),
      ],
    );
  }
}
