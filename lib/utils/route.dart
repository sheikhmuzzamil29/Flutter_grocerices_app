import 'package:SliceCut/pages/Intro/intro_page.dart';
import 'package:SliceCut/pages/Navigation_page/navigation.dart';
import 'package:SliceCut/pages/cart_page/cart.dart';
import 'package:SliceCut/pages/home_page/home.dart';
import 'package:SliceCut/pages/login/login_page.dart';
import 'package:SliceCut/pages/onboard_page/onboard.dart';
import 'package:SliceCut/pages/profile_page/profile.dart';
import 'package:SliceCut/pages/splash_page/splash_screen.dart';
import 'package:flutter/material.dart';

class RouterGenerator {
  static const splashscreen = '/';
  static const Onboardpage = '/onboard';
  static const navigator = '/nav';
  static const Homepage = '/home';
  static const Profile = '/profile';
  static const setting = '/setting';
  static const Intro_Page = '/intro';
  static const cart_page = '/cart';
  static const login_route = '/login';
  static Route<dynamic> routerGenerator(RouteSettings settings) {
    final arg = settings.arguments;
    switch (settings.name) {
      case login_route:
        return MaterialPageRoute(builder: (_) => LoginPage());
      case cart_page:
        return MaterialPageRoute(builder: (_) => MyCart());
      case Intro_Page:
        if (arg is Map<String, dynamic>) {
          return MaterialPageRoute(builder: (_) => IntroPage(arg_id: arg));
        }
        return _errorRoute('Invalid arguments for /details');
      case Onboardpage:
        return MaterialPageRoute(builder: (_) => Onboard());
      case splashscreen:
        return MaterialPageRoute(builder: (_) => SplashScreen());
      case navigator:
        return MaterialPageRoute(builder: (_) => NavigationPage());
      case Homepage:
        return MaterialPageRoute(builder: (_) => MyHome());
      case Profile:
        return MaterialPageRoute(builder: (_) => MyProfile());
      default:
        return MaterialPageRoute(builder: (_) => MyHome());
    }
  }

  static Route<dynamic> _errorRoute(String message) {
    return MaterialPageRoute(
      builder: (_) => Scaffold(
        appBar: AppBar(title: const Text('Error')),
        body: Center(child: Text(message)),
      ),
    );
  }
}
