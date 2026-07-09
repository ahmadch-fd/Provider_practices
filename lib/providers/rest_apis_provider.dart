import 'package:flutter/foundation.dart';
import 'package:provider/provider.dart';
import 'package:http/http.dart';

class RestApisProvider with ChangeNotifier {
  void login(String email, String password) async {
    Response response = await post(
      Uri.parse('https://api.restful-api.dev/login'),
      body: {email: email, password: password},
    );

    try {
      if (response.statusCode == 200) {
        print("success");
      }
    } catch (e) {
      print("$e");
    }
  }
}
