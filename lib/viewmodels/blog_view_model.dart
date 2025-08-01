import 'package:flutter/foundation.dart';
import '../models/blog_post.dart';

class BlogViewModel extends ChangeNotifier {
  List<BlogPost> _posts = [];
  List<BlogPost> get posts => _posts;

  void addPost(BlogPost post) {
    _posts.add(post);
    notifyListeners();
  }

  void initializeWithSampleData() {
    _posts = [
      BlogPost(
        title: 'First Blog Post',
        content: 'This is my first blog post content.',
        author: 'John Doe',
        datePublished: DateTime.now(),
      ),
      BlogPost(
        title: 'Learning Flutter',
        content: 'Flutter is an amazing framework!',
        author: 'Jane Smith',
        datePublished: DateTime.now(),
      ),
    ];
    notifyListeners();
  }
}
