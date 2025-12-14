import 'dart:math';

import 'package:SliceCut/pages/login/login_page.dart';
import 'package:SliceCut/provider/home/home_provider.dart';
import 'package:SliceCut/provider/profile/profile_provider.dart';
import 'package:SliceCut/utils/assets.dart';
import 'package:SliceCut/utils/route.dart';
import 'package:carousel_slider/carousel_slider.dart';
import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_launcher_icons/xml_templates.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:provider/provider.dart';

class MyHome extends StatefulWidget {
  const MyHome({super.key});

  @override
  State<MyHome> createState() => _MyHomeState();
}

class _MyHomeState extends State<MyHome> {
  @override
  void initState() {
    // TODO: implement initState
    // Future.delayed(Duration(seconds: 3), () {
    //   //Provider.of<HomeProvider>(context, listen: true).Getproducts;
    // });

    Provider.of<HomeProvider>(context, listen: false).Getproducts();

    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    //Provider.of<HomeProvider>(context, listen: false).Getproducts;
    final List<String> imgList = [
      'https://images.unsplash.com/photo-1520342868574-5fa3804e551c?ixlib=rb-0.3.5&ixid=eyJhcHBfaWQiOjEyMDd9&s=6ff92caffcdd63681a35134a6770ed3b&auto=format&fit=crop&w=1951&q=80',
      'https://images.unsplash.com/photo-1522205408450-add114ad53fe?ixlib=rb-0.3.5&ixid=eyJhcHBfaWQiOjEyMDd9&s=368f45b0888aeb0b7b08e3a1084d3ede&auto=format&fit=crop&w=1950&q=80',
      'https://images.unsplash.com/photo-1519125323398-675f0ddb6308?ixlib=rb-0.3.5&ixid=eyJhcHBfaWQiOjEyMDd9&s=94a1e718d89ca60a6337a6008341ca50&auto=format&fit=crop&w=1950&q=80',
      'https://images.unsplash.com/photo-1523205771623-e0faa4d2813d?ixlib=rb-0.3.5&ixid=eyJhcHBfaWQiOjEyMDd9&s=89719a0d55dd05e2deae4120227e6efc&auto=format&fit=crop&w=1953&q=80',
      'https://images.unsplash.com/photo-1508704019882-f9cf40e475b4?ixlib=rb-0.3.5&ixid=eyJhcHBfaWQiOjEyMDd9&s=8c6e5e3aba713b17aa1fe71ab4f0ae5b&auto=format&fit=crop&w=1352&q=80',
      'https://images.unsplash.com/photo-1519985176271-adb1088fa94c?ixlib=rb-0.3.5&ixid=eyJhcHBfaWQiOjEyMDd9&s=a0c8d632e977f94e5d312d9893258f59&auto=format&fit=crop&w=1355&q=80',
    ];
    debugPrint("build home");
    return SafeArea(
      child: Scaffold(
        appBar: AppBar(),
        drawer: Drawer(
          child: ListView(
            children: [
              DrawerHeader(
                child: null,
                decoration: BoxDecoration(
                  color: Colors.green,
                  image: DecorationImage(
                    image: AssetImage(Assets.logo),
                    fit: BoxFit.cover,
                  ),
                ),
              ),
              ListTile(
                leading: Icon(Icons.logout),
                title: Text("Logout"),
                onTap: () {
                  Navigator.pushReplacement(
                    context,
                    MaterialPageRoute(builder: (context) => LoginPage()),
                  );
                },
              ),
            ],
          ),
        ),

        body: SafeArea(
          child: SingleChildScrollView(
            padding: const EdgeInsets.symmetric(horizontal: 10),
            child: Consumer<HomeProvider>(
              builder: (context, home_p, child) {
                return home_p.isloading
                    ? Center(child: CircularProgressIndicator())
                    : Column(
                        // spacing: 5.r,
                        children: [
                          TextField(
                            decoration: InputDecoration(
                              border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(20),
                              ),

                              hint: Text("Search"),
                              prefixIcon: Icon(Icons.search),
                            ),
                          ),
                          SizedBox(height: 20.r),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Container(
                                margin: REdgeInsets.all(5),
                                child: Text(
                                  "Exclusive Offer",
                                  style: Theme.of(context).textTheme.titleLarge,
                                ),
                              ),
                              Container(
                                margin: REdgeInsets.all(5),
                                child: Text(
                                  "See all",
                                  style: Theme.of(context).textTheme.bodySmall,
                                ),
                              ),
                            ],
                          ),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            spacing: 10,
                            children: [
                              TextButton(
                                onPressed: () {},
                                child: Text("Men"),
                                style: TextButton.styleFrom(
                                  backgroundColor: Colors.green,
                                  foregroundColor: Colors.white,
                                ),
                              ),
                              TextButton(
                                onPressed: () {},
                                child: Text("Women"),
                                style: TextButton.styleFrom(
                                  backgroundColor: Colors.green,
                                  foregroundColor: Colors.white,
                                ),
                              ),
                              TextButton(
                                onPressed: () {},
                                child: Text("Electronics"),
                                style: TextButton.styleFrom(
                                  backgroundColor: Colors.green,
                                  foregroundColor: Colors.white,
                                ),
                              ),
                              TextButton(
                                onPressed: () {},
                                child: Text("Jewelery"),
                                style: TextButton.styleFrom(
                                  backgroundColor: Colors.green,
                                  foregroundColor: Colors.white,
                                ),
                              ),
                            ],
                          ),
                          SizedBox(height: 10.r),
                          SizedBox(
                            width: 300.r,
                            height: 100.r,
                            child: CarouselSlider(
                              options: CarouselOptions(
                                autoPlay: true, // 👈 automatically slide
                                autoPlayInterval: const Duration(
                                  seconds: 3,
                                ), // delay per slide
                                enlargeCenterPage: true,
                                viewportFraction: 0.9,
                              ),
                              items: home_p.product_Title!
                                  .map(
                                    (item) => Container(
                                      width: 300.r,
                                      height: 100.r,
                                      child: Center(
                                        child: Image.network(
                                          item.img,
                                          fit: BoxFit.cover,
                                        ),
                                      ),
                                    ),
                                  )
                                  .toList(),
                            ),
                          ),
                          SizedBox(height: 10.r),

                          SizedBox(height: 20.r),

                          // SizedBox(
                          //   height: 250,
                          //   child: ListView.builder(
                          //     itemCount: home_p.product_Title!.length,
                          //     scrollDirection: Axis.horizontal,
                          //     itemBuilder: (context, index) {
                          //       return Card.outlined(
                          //         margin: EdgeInsets.all(5),

                          //         child: Center(
                          //           child: Column(
                          //             mainAxisAlignment:
                          //                 MainAxisAlignment.center,
                          //             children: [
                          //               Container(
                          //                 alignment: Alignment.center,
                          //                 width: 150,
                          //                 height: 100,
                          //                 // margin: EdgeInsets.all(10.r),
                          //                 decoration: BoxDecoration(
                          //                   image: DecorationImage(
                          //                     image: NetworkImage(
                          //                       home_p
                          //                           .product_Title![index]
                          //                           .img,
                          //                     ),
                          //                     //alignment: AlignmentGeometry.topCenter,
                          //                   ),
                          //                 ),
                          //               ),
                          //               Container(
                          //                 alignment: Alignment.center,
                          //                 margin: EdgeInsets.all(5),
                          //                 //padding: EdgeInsets.all(5),
                          //                 width: 120,
                          //                 child: Text(
                          //                   maxLines: 2,
                          //                   // overflow: TextOverflow.ellipsis,
                          //                   home_p.product_Title![index].title,
                          //                   style: Theme.of(
                          //                     context,
                          //                   ).textTheme.titleLarge,
                          //                 ),
                          //               ),
                          //               Container(
                          //                 // margin: EdgeInsets.all(5),
                          //                 child: Text(
                          //                   home_p
                          //                       .product_Title![index]
                          //                       .category,
                          //                 ),
                          //               ),
                          //               SizedBox(height: 20),
                          //               Row(
                          //                 spacing: 50,
                          //                 children: [
                          //                   Text(
                          //                     home_p
                          //                         .product_Title![index]
                          //                         .price,
                          //                     style: TextStyle(
                          //                       fontWeight: FontWeight.bold,
                          //                       fontSize: 18,
                          //                     ),
                          //                   ),
                          //                   IconButton(
                          //                     onPressed: () async {
                          //                       int id = home_p
                          //                           .product_Title![index]
                          //                           .id;

                          //                       await Navigator.pushNamed(
                          //                         context,
                          //                         RouterGenerator.Intro_Page,
                          //                         arguments: {'id': id},
                          //                       );
                          //                     },
                          //                     icon: Icon(Icons.add),
                          //                     style: IconButton.styleFrom(
                          //                       backgroundColor: Colors.green,
                          //                       foregroundColor: Colors.white,
                          //                     ),
                          //                   ),
                          //                 ],
                          //               ),
                          //             ],
                          //           ),
                          //         ),
                          //       );
                          //     },
                          //   ),
                          // ),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Container(
                                margin: REdgeInsets.all(5.r),
                                child: Text(
                                  "Men Cloth's",
                                  style: Theme.of(context).textTheme.titleLarge,
                                ),
                              ),
                              Container(
                                margin: REdgeInsets.all(5.r),
                                child: Text(
                                  "Category",
                                  style: Theme.of(context).textTheme.bodySmall,
                                ),
                              ),
                            ],
                          ),

                          SizedBox(
                            height: 260.r,

                            child: GridView.builder(
                              gridDelegate:
                                  SliverGridDelegateWithFixedCrossAxisCount(
                                    crossAxisCount: 2,
                                    mainAxisSpacing: 10.r,
                                    crossAxisSpacing: 10.r,
                                    childAspectRatio: 0.7.r,
                                  ),
                              itemCount: home_p.category_item.length,
                              //scrollDirection: Axis.horizontal,
                              itemBuilder: (context, index) {
                                return Card.outlined(
                                  child: Column(
                                    children: [
                                      Container(
                                        width: 150.r,
                                        height: 100.r,
                                        // margin: EdgeInsets.all(10.r),
                                        decoration: BoxDecoration(
                                          image: DecorationImage(
                                            image: NetworkImage(
                                              home_p
                                                  .category_item[index]['man_cloth_img'],
                                            ),
                                            //alignment: AlignmentGeometry.topCenter,
                                          ),
                                        ),
                                      ),
                                      Container(
                                        width: 120.r,
                                        child: Text(
                                          maxLines: 2,
                                          //overflow: TextOverflow.ellipsis,
                                          home_p
                                              .category_item[index]['man_cloth_title'],
                                          style: Theme.of(
                                            context,
                                          ).textTheme.titleLarge,
                                        ),
                                      ),
                                      Container(
                                        margin: REdgeInsets.all(5.r),
                                        child: Text(
                                          home_p
                                              .category_item[index]['man_cloth_category'],
                                        ),
                                      ),
                                      SizedBox(height: 20.r),
                                      Row(
                                        mainAxisAlignment:
                                            MainAxisAlignment.center,
                                        spacing: 40.r,
                                        children: [
                                          Text(
                                            home_p
                                                .category_item[index]["man_cloth_price"],
                                            style: TextStyle(
                                              fontWeight: FontWeight.bold,
                                              fontSize: 18.r,
                                            ),
                                          ),
                                          IconButton(
                                            onPressed: () async {
                                              int id = home_p
                                                  .category_item[index]['man_cloth_id'];

                                              await Navigator.pushNamed(
                                                context,
                                                RouterGenerator.Intro_Page,
                                                arguments: {'id': id},
                                              );
                                            },
                                            icon: Icon(Icons.add),
                                            style: IconButton.styleFrom(
                                              backgroundColor: Colors.green,
                                              foregroundColor: Colors.white,
                                            ),
                                          ),
                                        ],
                                      ),
                                    ],
                                  ),
                                );
                              },
                            ),
                          ),

                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Container(
                                margin: REdgeInsets.all(5.r),
                                child: Text(
                                  "Women Cloth's",
                                  style: Theme.of(context).textTheme.titleLarge,
                                ),
                              ),
                              Container(
                                margin: REdgeInsets.all(5.r),
                                child: Text(
                                  "See all",
                                  style: Theme.of(context).textTheme.bodySmall,
                                ),
                              ),
                            ],
                          ),

                          SizedBox(
                            height: 250.r,

                            child: GridView.builder(
                              gridDelegate:
                                  SliverGridDelegateWithFixedCrossAxisCount(
                                    crossAxisCount: 2,
                                    mainAxisSpacing: 10.r,
                                    crossAxisSpacing: 10.r,
                                    childAspectRatio: 0.7.r,
                                  ),
                              itemCount: home_p.women_category_item.length,

                              itemBuilder: (context, index) {
                                return Card.outlined(
                                  child: Column(
                                    children: [
                                      Container(
                                        width: 150.r,
                                        height: 100.r,
                                        // margin: EdgeInsets.all(10.r),
                                        decoration: BoxDecoration(
                                          image: DecorationImage(
                                            image: NetworkImage(
                                              home_p
                                                  .women_category_item[index]['women_cloth_img'],
                                            ),
                                            //alignment: AlignmentGeometry.topCenter,
                                          ),
                                        ),
                                      ),
                                      Container(
                                        width: 120.r,
                                        child: Text(
                                          maxLines: 2,
                                          //overflow: TextOverflow.ellipsis,
                                          home_p
                                              .women_category_item[index]['women_cloth_title'],
                                          style: Theme.of(
                                            context,
                                          ).textTheme.titleLarge,
                                        ),
                                      ),
                                      Container(
                                        margin: REdgeInsets.all(5),
                                        child: Text(
                                          home_p
                                              .women_category_item[index]['women_cloth_category'],
                                        ),
                                      ),
                                      SizedBox(height: 20.r),
                                      Row(
                                        mainAxisAlignment:
                                            MainAxisAlignment.center,
                                        spacing: 40,
                                        children: [
                                          Text(
                                            home_p
                                                .women_category_item[index]["women_cloth_price"],
                                            style: TextStyle(
                                              fontWeight: FontWeight.bold,
                                              fontSize: 18.r,
                                            ),
                                          ),
                                          IconButton(
                                            onPressed: () async {
                                              int id = home_p
                                                  .women_category_item[index]['women_cloth_id'];

                                              await Navigator.pushNamed(
                                                context,
                                                RouterGenerator.Intro_Page,
                                                arguments: {'id': id},
                                              );
                                            },
                                            icon: Icon(Icons.add),
                                            style: IconButton.styleFrom(
                                              backgroundColor: Colors.green,
                                              foregroundColor: Colors.white,
                                            ),
                                          ),
                                        ],
                                      ),
                                    ],
                                  ),
                                );
                              },
                            ),
                          ),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Container(
                                margin: REdgeInsets.all(5.r),
                                child: Text(
                                  "Electronics",
                                  style: Theme.of(context).textTheme.titleLarge,
                                ),
                              ),
                              Container(
                                margin: REdgeInsets.all(5.r),
                                child: Text(
                                  "See all",
                                  style: Theme.of(context).textTheme.bodySmall,
                                ),
                              ),
                            ],
                          ),

                          SizedBox(
                            height: 250.r,

                            child: GridView.builder(
                              gridDelegate:
                                  SliverGridDelegateWithFixedCrossAxisCount(
                                    crossAxisCount: 2,
                                    mainAxisSpacing: 10.r,
                                    crossAxisSpacing: 10.r,
                                    childAspectRatio: 0.7.r,
                                  ),
                              itemCount:
                                  home_p.electronics_category_item.length,

                              itemBuilder: (context, index) {
                                return Card.outlined(
                                  child: Column(
                                    children: [
                                      Container(
                                        width: 150.r,
                                        height: 100.r,
                                        // margin: EdgeInsets.all(10.r),
                                        decoration: BoxDecoration(
                                          image: DecorationImage(
                                            image: NetworkImage(
                                              home_p
                                                  .electronics_category_item[index]['electronics_img'],
                                            ),
                                            //alignment: AlignmentGeometry.topCenter,
                                          ),
                                        ),
                                      ),
                                      Container(
                                        width: 120.r,
                                        child: Text(
                                          maxLines: 2,
                                          //overflow: TextOverflow.ellipsis,
                                          home_p
                                              .electronics_category_item[index]['electronics_title'],
                                          style: Theme.of(
                                            context,
                                          ).textTheme.titleLarge,
                                        ),
                                      ),
                                      Container(
                                        margin: EdgeInsets.all(5.r),
                                        child: Text(
                                          home_p
                                              .electronics_category_item[index]['electronics_category'],
                                        ),
                                      ),
                                      SizedBox(height: 20.r),
                                      Row(
                                        mainAxisAlignment:
                                            MainAxisAlignment.center,
                                        spacing: 40.r,
                                        children: [
                                          Text(
                                            home_p
                                                .electronics_category_item[index]["electronics_price"],
                                            style: TextStyle(
                                              fontWeight: FontWeight.bold,
                                              fontSize: 18,
                                            ),
                                          ),
                                          IconButton(
                                            onPressed: () async {
                                              int id = home_p
                                                  .electronics_category_item[index]['electronics_id'];

                                              await Navigator.pushNamed(
                                                context,
                                                RouterGenerator.Intro_Page,
                                                arguments: {'id': id},
                                              );
                                            },
                                            icon: Icon(Icons.add),
                                            style: IconButton.styleFrom(
                                              backgroundColor: Colors.green,
                                              foregroundColor: Colors.white,
                                            ),
                                          ),
                                        ],
                                      ),
                                    ],
                                  ),
                                );
                              },
                            ),
                          ),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Container(
                                margin: REdgeInsets.all(5.r),
                                child: Text(
                                  "Jewelery Items",
                                  style: Theme.of(context).textTheme.titleLarge,
                                ),
                              ),
                              Container(
                                margin: REdgeInsets.all(5.r),
                                child: Text(
                                  "See all",
                                  style: Theme.of(context).textTheme.bodySmall,
                                ),
                              ),
                            ],
                          ),

                          SizedBox(
                            height: 260.r,

                            child: GridView.builder(
                              gridDelegate:
                                  SliverGridDelegateWithFixedCrossAxisCount(
                                    crossAxisCount: 2,
                                    mainAxisSpacing: 10.r,
                                    crossAxisSpacing: 10.r,
                                    childAspectRatio: 0.7.r,
                                  ),
                              itemCount: home_p.jewelery_category_item.length,
                              //scrollDirection: Axis.horizontal,
                              itemBuilder: (context, index) {
                                return Card.outlined(
                                  child: Column(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: [
                                      Container(
                                        width: 100.r,
                                        height: 100.r,
                                        // margin: EdgeInsets.all(10.r),
                                        decoration: BoxDecoration(
                                          image: DecorationImage(
                                            image: NetworkImage(
                                              home_p
                                                  .jewelery_category_item[index]['jewelery_img'],
                                            ),
                                            //alignment: AlignmentGeometry.topCenter,
                                          ),
                                        ),
                                      ),
                                      Container(
                                        width: 150.r,
                                        child: Text(
                                          maxLines: 2,
                                          //overflow: TextOverflow.ellipsis,
                                          home_p
                                              .jewelery_category_item[index]['jewelery_title'],
                                          style: Theme.of(
                                            context,
                                          ).textTheme.titleLarge,
                                        ),
                                      ),
                                      Container(
                                        margin: EdgeInsets.all(5.r),
                                        child: Text(
                                          home_p
                                              .jewelery_category_item[index]['jewelery_category'],
                                        ),
                                      ),
                                      SizedBox(height: 20.r),
                                      Row(
                                        mainAxisAlignment:
                                            MainAxisAlignment.center,
                                        spacing: 40.r,
                                        children: [
                                          Text(
                                            home_p
                                                .jewelery_category_item[index]["jewelery_price"],
                                            style: TextStyle(
                                              fontWeight: FontWeight.bold,
                                              fontSize: 18,
                                            ),
                                          ),
                                          IconButton(
                                            onPressed: () async {
                                              int id = home_p
                                                  .jewelery_category_item[index]['jewelery_id'];

                                              await Navigator.pushNamed(
                                                context,
                                                RouterGenerator.Intro_Page,
                                                arguments: {'id': id},
                                              );
                                            },
                                            icon: Icon(Icons.add),
                                            style: IconButton.styleFrom(
                                              backgroundColor: Colors.green,
                                              foregroundColor: Colors.white,
                                            ),
                                          ),
                                        ],
                                      ),
                                    ],
                                  ),
                                );
                              },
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
