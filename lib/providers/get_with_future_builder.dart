import 'package:dart_practice/Data%20Classes/get_future_model_data.dart';
import 'package:flutter/widgets.dart';
import 'package:http/http.dart';
import 'package:flutter/foundation.dart';

class GetWithFutureBuilderProvider with ChangeNotifier {
  List<GetWithFuture>? _getWithFuture;
  List<GetWithFuture>? get getwithFuture => _getWithFuture;

  Future<List<GetWithFuture>?> getData() async {
    Response response = await get(
      Uri.parse('https://jsonplaceholder.typicode.com/comments?postId=1'),
    );
    try {
      if (response.statusCode == 200) {
        return GetWithFutureFromJson(response.body);
      } else {}
    } catch (e) {
      print('$e');
    }

    return null;
  }
}
