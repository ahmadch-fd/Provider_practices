import 'package:dart_practice/Data%20Classes/rest_apis_json_model_data.dart';
import 'package:dart_practice/providers/get_apis_provider_jsonpl...dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class PostApisJsonplaceholder extends StatefulWidget {
  const PostApisJsonplaceholder({super.key});

  @override
  State<PostApisJsonplaceholder> createState() =>
      _PostApisJsonplaceholderState();
}

class _PostApisJsonplaceholderState extends State<PostApisJsonplaceholder> {
  @override
  void initState() {
    super.initState();
    Provider.of<PostApisProvider>(context, listen: false).viewPosts();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Posts')),
      body: Consumer<PostApisProvider>(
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
                    value.myposts?[index].title ?? '',
                    style: TextStyle(fontSize: 15, fontWeight: FontWeight.bold),
                  ),
                  subtitle: Text(value.myposts?[index].body ?? ''),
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
