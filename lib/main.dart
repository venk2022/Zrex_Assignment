import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'providers/home_feed_provider.dart';
import 'screens/home_feed_screen.dart';
import 'services/post_repository.dart';

void main() {
  runApp(const InstagramClone());
}

class InstagramClone extends StatelessWidget {
  const InstagramClone({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider<HomeFeedProvider>(
      create: (_) =>
          HomeFeedProvider(repository: PostRepository())..initialize(),
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        scrollBehavior: const _AppScrollBehavior(),
        theme: ThemeData(
          brightness: Brightness.dark,
          scaffoldBackgroundColor: const Color(0xFF0B0B0B),
          appBarTheme: const AppBarTheme(
            backgroundColor: Color(0xFF0B0B0B),
            foregroundColor: Colors.white,
            elevation: 0,
          ),
        ),
        home: const HomeFeedScreen(),
      ),
    );
  }
}

class _AppScrollBehavior extends MaterialScrollBehavior {
  const _AppScrollBehavior();

  @override
  ScrollPhysics getScrollPhysics(BuildContext context) {
    return const BouncingScrollPhysics(parent: AlwaysScrollableScrollPhysics());
  }
}
