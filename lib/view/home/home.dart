import 'package:flutter/material.dart';

// A simple data model for a post.
class Post {
  final String id;
  final String author;
  final String content;
  final DateTime timestamp;
  final int likeCount;

  const Post({
    required this.id,
    required this.author,
    required this.content,
    required this.timestamp,
    this.likeCount = 0,
  });
}

class PostsTimelinePage extends StatelessWidget {
  // Sample data for demonstration purposes.
  // In a real app, you would get this list from a state management solution or an API.
  final List<Post> posts = [
    Post(
      id: '1',
      author: 'Flutter Dev',
      content: 'Just built a beautiful timeline with Flutter! #FlutterDev',
      timestamp: DateTime.now().subtract(const Duration(minutes: 15)),
      likeCount: 28,
    ),
    Post(
      id: '2',
      author: 'Dart Enthusiast',
      content: 'Stateless widgets are great for performance and simplicity.',
      timestamp: DateTime.now().subtract(const Duration(hours: 2)),
      likeCount: 45,
    ),
    Post(
      id: '3',
      author: 'UI/UX Designer',
      content:
      'Working on some new design concepts for a social media app. The timeline needs to be clean and intuitive.',
      timestamp: DateTime.now().subtract(const Duration(days: 1)),
      likeCount: 112,
    ),
    Post(
      id: '4',
      author: 'Flutter Dev',
      content:
      'Remember to use ListView.builder for long lists to ensure your app stays performant! Only builds the items that are visible on screen.',
      timestamp: DateTime.now().subtract(const Duration(days: 2)),
      likeCount: 98,
    ),
  ];

  PostsTimelinePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Timeline'),
      ),
      body: ListView.builder(
        itemCount: posts.length,
        itemBuilder: (BuildContext context, int index) {
          final post = posts[index];
          return PostCard(post: post);
        },
      ),
    );
  }
}

/// A widget to display a single post in the timeline.
class PostCard extends StatelessWidget {
  final Post post;

  const PostCard({super.key, required this.post});

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
      elevation: 2.0,
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Post Header: Author and Time
            Text(
              post.author,
              style: Theme.of(context).textTheme.titleMedium?.copyWith(
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 4.0),
            Text(
              // Simple time formatting for demonstration
              '${DateTime.now().difference(post.timestamp).inHours} hours ago',
              style: Theme.of(context).textTheme.bodySmall,
            ),
            const SizedBox(height: 16.0),

            // Post Content
            Text(
              post.content,
              style: Theme.of(context).textTheme.bodyLarge,
            ),
            const SizedBox(height: 16.0),

            // Action Bar: Likes and other actions
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Row(
                  children: [
                    const Icon(Icons.favorite_border,
                        size: 20.0, color: Colors.grey),
                    const SizedBox(width: 4.0),
                    Text('${post.likeCount} likes'),
                  ],
                ),
                const Icon(Icons.comment_outlined,
                    size: 20.0, color: Colors.grey),
                const Icon(Icons.share_outlined,
                    size: 20.0, color: Colors.grey),
              ],
            )
          ],
        ),
      ),
    );
  }
}
