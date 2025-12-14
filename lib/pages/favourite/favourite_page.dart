import 'package:SliceCut/provider/favourite/favourite_provider.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class FavouritePage extends StatefulWidget {
  const FavouritePage({super.key});

  @override
  State<FavouritePage> createState() => _FavouritePageState();
}

class _FavouritePageState extends State<FavouritePage> {
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    Provider.of<FavouriteProvider>(context, listen: false).getlistFavourite();
  }

  @override
  Widget build(BuildContext context) {
    debugPrint("build favourite");
    return Scaffold(
      body: Consumer<FavouriteProvider>(
        builder: (context, f_provider, child) {
          return Column(
            children: [
              Center(
                child: Container(
                  margin: EdgeInsets.only(top: 50),
                  child: Text(
                    "Favourite",
                    style: Theme.of(context).textTheme.headlineLarge,
                  ),
                ),
              ),
              Expanded(
                child: ListView.separated(
                  scrollDirection: Axis.vertical,
                  separatorBuilder: (context, index) => Divider(),
                  itemCount: f_provider.list_product.length,
                  itemBuilder: (context, index) {
                    return ListTile(
                      leading: Image(
                        image: NetworkImage(f_provider.list_product.first.img),
                      ),
                      title: Text(f_provider.list_product.first.title),
                      subtitle: Text(f_provider.list_product.first.category),
                      trailing: IconButton(
                        onPressed: () {},
                        icon: Icon(Icons.delete),
                      ),
                    );
                  },
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}
