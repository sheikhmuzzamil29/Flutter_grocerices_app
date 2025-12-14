import 'package:SliceCut/provider/cart/cart_provider.dart';
import 'package:SliceCut/utils/route.dart';
import 'package:flutter/material.dart';

import 'package:provider/provider.dart';

class MyCart extends StatefulWidget {
  const MyCart({super.key});

  @override
  State<MyCart> createState() => _MyCartState();
}

class _MyCartState extends State<MyCart> {
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    Provider.of<CartProvider>(context, listen: false).getCartData();
  }

  @override
  Widget build(BuildContext context) {
    //debugPrint(widget.arg_body.toString());
    return SafeArea(
      top: false,
      child: Scaffold(
        appBar: AppBar(
          title: Text("My Cart", style: Theme.of(context).textTheme.titleLarge),
        ),
        body: Center(
          child: Consumer<CartProvider>(
            builder: (context, provider, child) {
              return Column(
                children: [
                  SizedBox(height: 50),

                  Expanded(
                    child: ListView.separated(
                      separatorBuilder: (context, index) => Divider(),
                      itemBuilder: (context, index) {
                        return ListTile(
                          leading: Container(
                            width: 50,
                            height: 50,
                            decoration: BoxDecoration(
                              image: DecorationImage(
                                image: NetworkImage(
                                  provider.listvalues[index].img,
                                ),
                                fit: BoxFit.cover,
                              ),
                            ),
                          ),
                          title: Text(provider.listvalues[index].title),
                          subtitle: Text(
                            provider.listvalues[index].price,
                            style: TextStyle(
                              color: Colors.red,
                              fontWeight: FontWeight.bold,
                              fontSize: 16,
                            ),
                          ),
                          trailing: IconButton(
                            onPressed: () {
                              showdialog(context, provider.listvalues[index]);
                            },
                            icon: Icon(Icons.delete),
                          ),
                        );
                        // return Row(
                        //   spacing: 50,
                        //   children: [
                        //     Container(
                        //       width: 100,
                        //       height: 100,
                        //       decoration: BoxDecoration(
                        //         image: DecorationImage(
                        //           image: AssetImage(Assets.tomatoimg),
                        //           fit: BoxFit.cover,
                        //         ),
                        //       ),
                        //     ),
                        //     Container(
                        //       child: Column(
                        //         children: [
                        //           Text(
                        //             widget.arg_body['title'],
                        //             style: TextStyle(
                        //               fontSize: 16,
                        //               fontWeight: FontWeight.bold,
                        //             ),
                        //           ),
                        //           Row(
                        //             children: [
                        //               IconButton.outlined(
                        //                 color: Colors.grey,
                        //                 onPressed: () {},
                        //                 icon: Icon(Icons.remove),
                        //               ),
                        //               Container(
                        //                 margin: EdgeInsets.all(10),
                        //                 child: Text(
                        //                   "1",
                        //                   style: TextStyle(
                        //                     fontSize: 16,
                        //                     fontWeight: FontWeight.bold,
                        //                   ),
                        //                 ),
                        //               ),
                        //               IconButton.outlined(
                        //                 color: Colors.green,
                        //                 onPressed: () {},
                        //                 icon: Icon(Icons.add),
                        //               ),
                        //             ],
                        //           ),
                        //         ],
                        //       ),

                        //       // margin: EdgeInsets.all(20),
                        //     ),
                        //     Column(
                        //       children: [
                        //         Container(
                        //           padding: EdgeInsets.only(bottom: 30),
                        //           child: IconButton(
                        //             onPressed: () {},
                        //             icon: Icon(Icons.close),
                        //           ),
                        //         ),
                        //         Container(
                        //           // margin: EdgeInsets.all(20),
                        //           child: Text(
                        //             "4.00",
                        //             style: TextStyle(
                        //               fontWeight: FontWeight.bold,
                        //               fontSize: 18,
                        //             ),
                        //           ),
                        //         ),
                        //       ],
                        //     ),
                        //   ],
                        // );
                      },
                      itemCount: provider.listvalues.length,
                    ),
                  ),
                  Container(
                    margin: EdgeInsets.all(10),
                    width: double.infinity,
                    child: ElevatedButton(
                      onPressed: provider.listvalues.isEmpty
                          ? null
                          : () {
                              Navigator.pushNamed(
                                context,
                                RouterGenerator.cart_page,
                              );
                            },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.green,
                        foregroundColor: Colors.white,
                      ),
                      child: Text("Buy"),
                    ),
                  ),
                ],
              );
            },
          ),
        ),
      ),
    );
  }

  void showdialog(BuildContext context, final id) {
    debugPrint(id.toString());
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Center(
              child: Text(
                "Confirm to Delete",
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
            ),
          ],
        ),
        actions: [
          Row(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              TextButton(
                onPressed: () {
                  Navigator.pop(context);
                },
                child: Text("Cancel"),
              ),
              TextButton(
                onPressed: () {
                  Provider.of<CartProvider>(
                    context,
                    listen: false,
                  ).removeItem(context, id);
                },
                child: Text("Delete", style: TextStyle(color: Colors.red)),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
