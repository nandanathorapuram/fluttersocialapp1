import 'package:flutter/material.dart';
import 'package:flutter_socialapp1/view/screens/post_screen.dart';
import 'package:provider/provider.dart';
import 'package:flutter_socialapp1/model/post_model.dart';

class PostCard extends StatelessWidget {
  final PostModel post;

  PostCard({required this.post});

  @override
  Widget build(BuildContext context) {
    final postProvider = Provider.of<PostProvider>(context);

    return Card(
      elevation: 6,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ClipRRect(
            borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
            child: Image.memory(post.imageBytes, width: double.infinity, height: 200, fit: BoxFit.cover),
          ),
          Padding(
            padding: EdgeInsets.all(12),
            child: Text(post.caption, style: TextStyle(fontSize: 16)),
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              IconButton(
                icon: AnimatedSwitcher(
                  duration: Duration(milliseconds: 300),
                  child: Icon(
                    post.isLiked ? Icons.favorite : Icons.favorite_border,
                    key: ValueKey(post.isLiked),
                    color: Colors.red,
                  ),
                ),
                onPressed: () => postProvider.toggleLike(postProvider.posts.indexOf(post)),
              ),
              Text('${post.likes}', style: TextStyle(fontSize: 16)),
              SizedBox(width: 16),
            ],
          ),
        ],
      ),
    );
  }
}
