import 'package:flutter/material.dart';

import '../../domain/model/post.dart';

class PostCard extends StatelessWidget {
  const PostCard({super.key, required this.post});

  final Post post;

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      child: ListTile(
        title: Text(post.title, style: Theme.of(context).textTheme.titleMedium),
        subtitle: Text(post.body),
      ),
    );
  }
}
