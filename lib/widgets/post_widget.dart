import 'package:flutter/material.dart';

class PostWidget extends StatelessWidget {
  const PostWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        /// POST HEADER
        Padding(
          padding: const EdgeInsets.all(12),
          child: Row(
            children: [
              const CircleAvatar(
                radius: 18,
                backgroundImage: NetworkImage("https://picsum.photos/100"),
              ),

              const SizedBox(width: 10),

              const Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    "username",
                    style: TextStyle(fontWeight: FontWeight.bold),
                  ),

                  Text("Original audio", style: TextStyle(fontSize: 12)),
                ],
              ),

              const Spacer(),

              const Icon(Icons.more_vert),
            ],
          ),
        ),

        /// POST IMAGE
        SizedBox(
          height: MediaQuery.of(context).size.width,
          width: double.infinity,
          child: InteractiveViewer(
            child: Image.network(
              "https://picsum.photos/500",
              fit: BoxFit.cover,
            ),
          ),
        ),

        /// ACTION BUTTONS
        Row(
          children: [
            IconButton(
              icon: const Icon(Icons.favorite_border),
              onPressed: () {},
            ),

            IconButton(
              icon: const ImageIcon(
                AssetImage('assets/icons/comment_round_outline_icon.png'),
                color: Colors.white,
              ),
              onPressed: () {},
            ),

            IconButton(
              icon: const ImageIcon(
                AssetImage('assets/icons/share_icon.png'),
                color: Colors.white,
              ),
              onPressed: () {},
            ),

            const Spacer(),

            IconButton(
              icon: const ImageIcon(
                AssetImage('assets/icons/bookmark_outline_icon.png'),
                color: Colors.white,
              ),
              onPressed: () {},
            ),
          ],
        ),
      ],
    );
  }
}
