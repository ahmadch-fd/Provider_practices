import 'package:dart_practice/Data%20Classes/get_future_model_data.dart';
import 'package:dart_practice/UI/get_photos.dart';
import 'package:dart_practice/UI/get_users.dart';
import 'package:dart_practice/UI/get_with_future_builder.dart';
import 'package:dart_practice/UI/signup_post.dart';
import 'package:dart_practice/post_api_json...dart';
import 'package:dart_practice/post_apis_jsonplaceholder.dart';
import 'package:dart_practice/providers/counter_providers.dart';
import 'package:dart_practice/providers/favourite.dart';
import 'package:dart_practice/providers/get_apis_provider_jsonpl...dart';
import 'package:dart_practice/providers/get_with_future_builder.dart';
import 'package:dart_practice/providers/post_apis_provider_jsonpl.dart';
import 'package:dart_practice/providers/rest_apis_provider.dart';
import 'package:dart_practice/providers/slider_providers.dart';
import 'package:dart_practice/providers/users_providers.dart';
import 'package:dart_practice/rest_apis.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

void main() {
  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider<MyCounter>(create: (_) => MyCounter()),
        ChangeNotifierProvider<SliderProvider>(create: (_) => SliderProvider()),
        ChangeNotifierProvider<Favourite>(create: (_) => Favourite()),
        ChangeNotifierProvider<RestApisProvider>(
          create: (_) => RestApisProvider(),
        ),
        ChangeNotifierProvider<PostApisProvider>(
          create: (_) => PostApisProvider(),
        ),

        ChangeNotifierProvider<GetWithFutureBuilderProvider>(
          create: (_) => GetWithFutureBuilderProvider(),
        ),
        ChangeNotifierProvider(create: (_) => PostApisProviderJson()),
        ChangeNotifierProvider<UsersProviders>(create: (_) => UsersProviders()),
      ],

      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Flutter Demo',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
      home: SignupPost(),
    );
  }
}
