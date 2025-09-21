import 'package:flutter/material.dart';
import 'package:flutter_socialapp1/view/screens/post_screen.dart';
import 'package:provider/provider.dart';
import 'package:flutter_socialapp1/view/screens/add_post_screen.dart';
import 'package:flutter_socialapp1/view/card/post_card.dart';

class FeedScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final postProvider = Provider.of<PostProvider>(context);

    return Scaffold(
      backgroundColor: Color.fromARGB(255, 215, 108, 241),
      appBar: AppBar(
        
        elevation: 0,
        backgroundColor: Colors.white,
        leading: CircleAvatar(backgroundImage: NetworkImage("https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRPlDl4_VIb5z2B1nrsDisDU2ceTMZWKWkn9A&s"),),
        title: Text(
          'InstaVibe',
          style: TextStyle(
            fontFamily: 'Billabong',
            fontSize: 32,
            color: Colors.deepPurple,
            fontWeight: FontWeight.bold,
          ),
        ),
        centerTitle: true,
        actions: [
          IconButton(icon: Icon(Icons.favorite_border, color: Colors.pinkAccent), onPressed: () {}),
          IconButton(icon: Icon(Icons.send, color: Colors.deepPurple), onPressed: () {}),
        ],
      ),
      body: postProvider.posts.isEmpty
          ? Center(child: Text('No posts yet. Add one!', style: TextStyle(fontSize: 18, color: Colors.white)))
          : ListView.builder(
              padding: EdgeInsets.symmetric(vertical: 8),
              itemCount: postProvider.posts.length,
              itemBuilder: (_, index) => PostCard(post: postProvider.posts[index]),
            ),
      floatingActionButton: FloatingActionButton(
        backgroundColor: Colors.deepPurple,
        child: Icon(Icons.add_a_photo),
        onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (_) => AddPostScreen())),
      ),
    );
  }
}
