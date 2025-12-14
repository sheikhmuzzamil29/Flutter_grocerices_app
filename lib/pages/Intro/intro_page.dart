import 'package:SliceCut/provider/cart/cart_provider.dart';
import 'package:SliceCut/provider/favourite/favourite_provider.dart';
import 'package:SliceCut/provider/intro_page/single_product.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:provider/provider.dart';

class IntroPage extends StatefulWidget {
  const IntroPage({super.key, required this.arg_id});
  final arg_id;

  @override
  State<IntroPage> createState() => _IntroPageState();
}

class _IntroPageState extends State<IntroPage> {
  @override
  void initState() {
    // TODO: implement initState
    // Provider.of<SingleProduct>(
    //   context,
    //   listen: true,
    // ).getsingleproduct(widget.arg_id['id']);
    // debugPrint(widget.arg_id['id'].toString());
    Provider.of<SingleProduct>(
      context,
      listen: false,
    ).getsingleproduct(widget.arg_id['id']);
    super.initState();
  }

  bool iconChange = false;
  @override
  Widget build(BuildContext context) {
    return SafeArea(
      top: false,
      child: Scaffold(
        appBar: AppBar(),
        body: SingleChildScrollView(
          child: Center(
            child: Consumer<SingleProduct>(
              builder: (context, body_provider, child) {
                return body_provider.isloading
                    ? Center(child: CircularProgressIndicator())
                    : Column(
                        children: [
                          Container(
                            width: double.infinity,
                            height: 200,
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.only(
                                bottomLeft: Radius.circular(50),
                                bottomRight: Radius.circular(50),
                              ),
                              //color: Colors.grey,
                              image: DecorationImage(
                                image: NetworkImage(
                                  body_provider.single_product!.img,
                                ),
                                fit: BoxFit.fitHeight,
                              ),
                            ),
                            // child: Text("$arg_id"),
                          ),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Container(
                                width: 300.r,
                                margin: EdgeInsets.only(left: 10, top: 10),
                                child: Text(
                                  maxLines: 5,
                                  overflow: TextOverflow.ellipsis,
                                  body_provider.single_product!.title,
                                  style: TextStyle(
                                    fontSize: 28,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ),
                              Consumer<FavouriteProvider>(
                                builder: (context, FavourProvider, child) {
                                  return IconButton(
                                    onPressed: () {
                                      Provider.of<FavouriteProvider>(
                                        context,
                                        listen: false,
                                      ).favouriteChange(widget.arg_id['id']);
                                      setState(() {
                                        iconChange = true;
                                      });
                                    },
                                    icon: iconChange
                                        ? Icon(
                                            Icons.favorite,
                                            color: Colors.red,
                                          )
                                        : Icon(Icons.favorite_border),
                                  );
                                },
                              ),
                            ],
                          ),

                          Row(
                            children: [
                              IconButton.outlined(
                                onPressed: () {
                                  Provider.of<SingleProduct>(
                                    context,
                                    listen: false,
                                  ).subtractNumber();
                                },
                                icon: Icon(Icons.remove),
                              ),
                              Container(
                                margin: EdgeInsets.all(10),
                                child: Text(
                                  '${body_provider.count}',
                                  style: Theme.of(
                                    context,
                                  ).textTheme.displayMedium,
                                ),
                              ),
                              IconButton.outlined(
                                onPressed: () {
                                  String value =
                                      body_provider.single_product!.price;
                                  Provider.of<SingleProduct>(
                                    context,
                                    listen: false,
                                  ).addNumber(value);
                                },
                                icon: Icon(Icons.add),
                                color: Colors.green,
                              ),
                              Spacer(),

                              Container(
                                margin: EdgeInsets.all(10),
                                child: Text(
                                  body_provider.single_product!.price,
                                  style: Theme.of(
                                    context,
                                  ).textTheme.displaySmall,
                                ),
                              ),
                            ],
                          ),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Container(
                                margin: EdgeInsets.all(10),
                                child: Text(
                                  "Product Detail",
                                  style: Theme.of(context).textTheme.titleLarge,
                                ),
                              ),

                              IconButton(
                                onPressed: () {
                                  //   const t =
                                  //       "Apples are nutritious. Apples may be good for weight loss. apples may be good for your heart. As part of a healtful and varied diet.";
                                },
                                icon: Icon(Icons.arrow_drop_down),
                              ),
                            ],
                          ),
                          Container(
                            margin: EdgeInsets.all(10),
                            child: Text(body_provider.single_product!.desc),
                          ),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Container(
                                margin: EdgeInsets.all(10),
                                child: Text(
                                  "Category",
                                  style: Theme.of(context).textTheme.titleLarge,
                                ),
                              ),

                              TextButton.icon(
                                onPressed: () {},
                                label: Text(
                                  body_provider.single_product!.category,
                                ),
                                icon: Icon(Icons.arrow_forward_ios),
                                iconAlignment: IconAlignment.end,
                              ),
                            ],
                          ),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Container(
                                margin: EdgeInsets.all(10),
                                child: Text(
                                  "Reviews",
                                  style: Theme.of(context).textTheme.titleLarge,
                                ),
                              ),

                              TextButton.icon(
                                onPressed: () {},
                                label: Text("100+"),
                                icon: Icon(Icons.arrow_forward_ios),
                                iconAlignment: IconAlignment.end,
                              ),
                            ],
                          ),
                          SizedBox(height: 150),
                          SizedBox(
                            width: double.infinity,
                            child: ElevatedButton(
                              onPressed: () {
                                // Navigator.pushNamed(
                                //   context,
                                //   RouterGenerator.cart_page,
                                // );
                                Provider.of<CartProvider>(
                                  context,
                                  listen: false,
                                ).AddtoCart(
                                  body_provider.single_product!,
                                  widget.arg_id['id'],
                                  context,
                                );
                              },
                              style: ElevatedButton.styleFrom(
                                backgroundColor: Colors.green,
                                foregroundColor: Colors.white,
                              ),
                              child: Text("ADD TO CART"),
                            ),
                          ),
                        ],
                      );
              },
            ),
          ),
        ),
      ),
    );
  }
}
