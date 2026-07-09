import 'package:dart_practice/UI/signup_post.dart';
import 'package:flutter/material.dart';
import 'package:http/http.dart';

class SignupProvider with ChangeNotifier {
  Future<void> signup(String email, String password) async {
    Response response = await post(Uri.parse(''));
    body:
    {
      // 'email': email;
      // 'password': password;
    }
  }
}
