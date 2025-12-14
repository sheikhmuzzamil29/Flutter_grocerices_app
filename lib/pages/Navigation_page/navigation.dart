import 'package:SliceCut/pages/cart_page/cart.dart';
import 'package:SliceCut/pages/favourite/favourite_page.dart';
import 'package:SliceCut/pages/home_page/home.dart';
import 'package:SliceCut/pages/profile/profile_screen.dart';
import 'package:SliceCut/provider/navigation/navigat_provider.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class NavigationPage extends StatefulWidget {
  const NavigationPage({super.key});

  @override
  State<NavigationPage> createState() => _NavigationPageState();
}

class _NavigationPageState extends State<NavigationPage> {
  // int _selectedIndex = 0;
  @override
  void initState() {
    // TODO: implement initState

    super.initState();
    Future.delayed(Duration(seconds: 3), () {
      const CircularProgressIndicator();
    });
  }

  @override
  Widget build(BuildContext context) {
    debugPrint("Build");
    final List<Widget> _pages = [
      MyHome(),
      MyCart(),
      //ExplorePage(),
      FavouritePage(),
      ProfileScreen(),
    ];
    return SafeArea(
      top: false,
      child: Scaffold(
        bottomNavigationBar: Consumer<NavigationProvider>(
          builder: (context, provider, child) {
            return BottomNavigationBar(
              selectedItemColor: Colors.green,
              type: BottomNavigationBarType.fixed,
              items: [
                BottomNavigationBarItem(icon: Icon(Icons.home), label: "Home"),
                BottomNavigationBarItem(icon: Icon(Icons.shop), label: "Cart"),

                BottomNavigationBarItem(
                  icon: Icon(Icons.favorite_outline),
                  label: "Favourite",
                ),
                BottomNavigationBarItem(
                  icon: Icon(Icons.person_2_outlined),
                  label: "Profile",
                ),
              ],
              currentIndex: provider.selectedIndex,
              onTap: Provider.of<NavigationProvider>(
                context,
                listen: false,
              ).onchangeTap,
            );
          },
        ),
        body: Consumer<NavigationProvider>(
          builder: (context, pro, child) {
            return IndexedStack(index: pro.selectedIndex, children: _pages);
          },
        ),
      ),
    );
  }
}
