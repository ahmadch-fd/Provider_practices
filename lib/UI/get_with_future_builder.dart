import 'package:dart_practice/Data%20Classes/get_future_model_data.dart';
import 'package:dart_practice/providers/get_with_future_builder.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class GetWithFutureBuilder extends StatefulWidget {
  const GetWithFutureBuilder({super.key});

  @override
  State<GetWithFutureBuilder> createState() => _GetWithFutureBuilderState();
}

class _GetWithFutureBuilderState extends State<GetWithFutureBuilder> {
  late Future<List<GetWithFuture>?> futureData;

  @override
  void initState() {
    super.initState();

    futureData = Provider.of<GetWithFutureBuilderProvider>(
      context,
      listen: false,
    ).getData();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('GET WITH FUTURE BUILDER')),
      body: FutureBuilder<List<GetWithFuture>?>(
        future: futureData,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return Center(child: CircularProgressIndicator());
          }
          if (snapshot.hasError) {
            return Center(child: Text('Error'));
          }
          final post = snapshot.data ?? [];
          return ListView.builder(
            itemCount: post.length,
            itemBuilder: (context, index) {
              return ListTile(title: Text(post[index].name));
            },
          );
        },
      ),
    );
  }
}
