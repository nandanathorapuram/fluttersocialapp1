import 'package:flutter/material.dart';
import 'dart:typed_data';
import 'package:flutter_socialapp1/model/post_model.dart';

class PostProvider extends ChangeNotifier {
  List<PostModel> posts = [];

  void addPost(Uint8List imageBytes, String caption) {
    posts.insert(0, PostModel(imageBytes: imageBytes, caption: caption, likes: 0));
    notifyListeners();
  }

  void toggleLike(int index) {
    posts[index].likes += posts[index].isLiked ? -1 : 1;
    posts[index].isLiked = !posts[index].isLiked;
    notifyListeners();
  }
}
