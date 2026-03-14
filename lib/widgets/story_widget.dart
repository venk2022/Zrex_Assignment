import 'package:flutter/material.dart';

class StoryWidget extends StatelessWidget {
  const StoryWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 8),
      child: Column(
        children: [

          Container(
            padding: const EdgeInsets.all(3),
            decoration: const BoxDecoration(
              shape: BoxShape.circle,
              gradient: LinearGradient(
                colors: [
                  Colors.pink,
                  Colors.orange,
                ],
              ),
            ),

            child: const CircleAvatar(
              radius: 32,
              backgroundImage: NetworkImage(
                "https://picsum.photos/200",
              ),
            ),
          ),

          const SizedBox(height: 5),

          const Text(
            "username",
            style: TextStyle(fontSize: 12),
          )
        ],
      ),
    );
  }
}