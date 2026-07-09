import 'package:dart_practice/providers/favourite.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class FavouriteScreen extends StatefulWidget {
  const FavouriteScreen({super.key});

  @override
  State<FavouriteScreen> createState() => _FavouriteScreenState();
}

class _FavouriteScreenState extends State<FavouriteScreen> {
  // List<int> favItems = [];

  @override
  Widget build(BuildContext context) {
    //   print(favItems);

    return SafeArea(
      child: Scaffold(
        appBar: AppBar(
          backgroundColor: Colors.blueAccent,
          title: Center(
            child: Text('Favourites', style: TextStyle(color: Colors.white)),
          ),
        ),
        body: Consumer<Favourite>(
          builder: (BuildContext context, favouriteProvider, child) => Column(
            children: [
              Expanded(
                child: ListView.builder(
                  itemCount: 30,
                  itemBuilder: (context, index) => ListTile(
                    title: Text("Items $index"),
                    trailing: InkWell(
                      onTap: () {
                        if (favouriteProvider.favItems.contains(index)) {
                          favouriteProvider.removeFav(index);
                        } else {
                          favouriteProvider.addFav(index);
                        }
                      },
                      child: Icon(
                        favouriteProvider.favItems.contains(index)
                            ? Icons.favorite
                            : Icons.favorite_border,
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
