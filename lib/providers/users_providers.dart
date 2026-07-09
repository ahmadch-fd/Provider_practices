import 'dart:convert';

import 'package:dart_practice/Data%20Classes/users_model.dart';
import 'package:flutter/material.dart';
import 'package:http/http.dart';

class UsersProviders with ChangeNotifier {
  List<Users> userlist = [];

  Future<List<Users>> getUsers() async {
    Response response = await get(
      Uri.parse('https://jsonplaceholder.typicode.com/users'),
    );
    var data = jsonDecode(response.body);

    if (response.statusCode == 200) {
      for (Map<String, dynamic> i in data) {
        userlist.add(Users.fromJson(i));
      }
    }
    return userlist;
  }
}
