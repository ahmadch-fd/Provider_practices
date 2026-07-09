import 'package:dart_practice/Data%20Classes/post_apis_json_model_data.dart';
import 'package:flutter/widgets.dart';
import 'package:http/http.dart';

class PostApisProviderJson with ChangeNotifier {
  List<Posts>? _postIt;
  List<Posts>? get postIt => _postIt;

  void setPost(List<Posts>? newPostIt) {
    _postIt = newPostIt;
    notifyListeners();
  }

  Future<List<Posts>?> postData() async {
    Response response = await get(
      Uri.parse('https://api.restful-api.dev/collections/products/objects'),
    );
    try {
      if (response.statusCode == 200) {
        var json = response.body;
        var postData = PostsToJson(json as Posts);
        setPost(postData as List<Posts>?);
      } else {}
    } catch (e) {
      print('$e');
    }
  }
}
