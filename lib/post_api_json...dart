import 'package:dart_practice/Data%20Classes/rest_apis_json_model_data.dart';
import 'package:dart_practice/providers/get_apis_provider_jsonpl...dart';
import 'package:dart_practice/providers/post_apis_provider_jsonpl.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class PostApiJson extends StatefulWidget {
  const PostApiJson({super.key});

  @override
  State<PostApiJson> createState() => _PostApiJsonState();
}

class _PostApiJsonState extends State<PostApiJson> {
  @override
  void initState() {
    super.initState();
    Provider.of<PostApisProviderJson>(context, listen: false).postData();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Posts')),
      body: Consumer<PostApisProviderJson>(
        builder: (context, value, child) => Column(
          children: [
            Expanded(
              child: ListView.builder(
                itemCount: 20,
                itemBuilder: (context, index) => ListTile(
                  leading: Container(
                    width: 80,
                    height: 200,
                    color: Colors.blue,
                  ),
                  title: Text(
                    value.postIt?[index].name ?? '',
                    style: TextStyle(fontSize: 15, fontWeight: FontWeight.bold),
                  ),
                  subtitle: Text(value.postIt?[index].name ?? ''),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

extension on Future<List<Welcome>?> {
  void operator [](int other) {}
}
