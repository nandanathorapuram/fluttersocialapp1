import 'dart:typed_data';

class PostModel {
  Uint8List imageBytes;
  String caption;
  int likes;
  bool isLiked;

  PostModel({
    required this.imageBytes,
    required this.caption,
    required this.likes,
    this.isLiked = false,
  });
}
