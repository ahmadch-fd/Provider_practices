import 'package:dart_practice/Data%20Classes/rest_apis_json_model_data.dart';
import 'package:flutter/widgets.dart';
import 'package:http/http.dart';

class PostApisProvider with ChangeNotifier {
  List<Welcome>? _post;
  List<Welcome>? get myposts => _post;

  void setPosts(List<Welcome> newPosts) {
    _post = newPosts;
    notifyListeners();
  }

  Future<List<Welcome>?> viewPosts() async {
    Response response = await get(
      Uri.parse('https://jsonplaceholder.typicode.com/posts'),
    );
    try {
      if (response.statusCode == 200) {
        var json = response.body;
        var posts = welcomeFromJson(json);
        setPosts(posts);
        return posts;
      } else {}
    } catch (e) {
      print("$e");
    }
  }
}
