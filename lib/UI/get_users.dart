import 'package:dart_practice/Data%20Classes/users_model.dart';
import 'package:dart_practice/providers/users_providers.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class GetUsers extends StatefulWidget {
  const GetUsers({super.key});

  @override
  State<GetUsers> createState() => _GetUsersState();
}

class _GetUsersState extends State<GetUsers> {
  late Future<List<Users>> my_data;

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    my_data = Provider.of<UsersProviders>(listen: false, context).getUsers();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Users Complex Data')),
      body: FutureBuilder<List<Users>>(
        future: my_data,
        builder: (context, AsyncSnapshot<List<Users>> snapshot) {
          final users = snapshot.data ?? [];
          // if (snapshot.data!.isEmpty) {
          //   return CircularProgressIndicator();
          // } else {
          return ListView.builder(
            itemCount: users.length,
            itemBuilder: (context, index) {
              return Card(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Text('Name'),
                        SizedBox(width: 250),
                        Text(users[index].name),
                      ],
                    ),
                    SizedBox(height: 3),
                    Row(
                      children: [
                        Text('email'),
                        SizedBox(width: 250),
                        Expanded(child: Text(users[index].email)),
                      ],
                    ),
                    SizedBox(height: 3),
                    Row(
                      children: [
                        Text('city'),
                        SizedBox(width: 250),
                        Expanded(child: Text(users[index].address.city)),
                      ],
                    ),
                  ],
                ),
              );
            },
          );
        },
      ),
    );
  }
}
