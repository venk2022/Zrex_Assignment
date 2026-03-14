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
        theme: ThemeData(
          brightness: Brightness.dark,
          scaffoldBackgroundColor: Colors.black,
          appBarTheme: const AppBarTheme(
            backgroundColor: Colors.black,
            foregroundColor: Colors.white,
            elevation: 0,
          ),
        ),
        home: const HomeFeedScreen(),
      ),
    );
  }
}
