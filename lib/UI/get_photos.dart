import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:http/http.dart';
import 'package:provider/provider.dart';

class GetPhotos extends StatefulWidget {
  const GetPhotos({super.key});

  @override
  State<GetPhotos> createState() => _GetPhotosState();
}

class _GetPhotosState extends State<GetPhotos> {
  List<Photos> photos = [];

  Future<List<Photos>?> futurePhotos() async {
    Response response = await get(
      Uri.parse('http://jsonplaceholder.typicode.com/photos'),
    );
    try {
      if (response.statusCode == 200) {
        var data = jsonDecode(response.body);

        for (Map i in data) {
          Photos photo = Photos(title: i['title'], url: i['url'], id: i['id']);
          photos.add(photo);
        }
      }
    } catch (e) {
      print(e.toString());
    }
    return photos;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Get Photos')),
      body: FutureBuilder(
        future: futurePhotos(),
        builder: (context, snapshot) =>
            // if (snapshot.connectionState == ConnectionState.waiting) {
            //   return const Center(child: CircularProgressIndicator());
            ListView.builder(
              itemBuilder: (context, index) => ListTile(
                title: Text(snapshot.data![index].title),
                leading: CircleAvatar(
                  child: Text(snapshot.data![index].id.toString()),
                ),
              ),
            ),
      ),
    );
  }
}

class Photos {
  String title;
  String url;
  int id;

  Photos({required this.title, required this.url, required this.id});
}
