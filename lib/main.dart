import "package:SliceCut/app_theme/apptheme.dart";
import "package:SliceCut/network/api_client.dart";
import "package:SliceCut/network/network_client.dart";
import "package:SliceCut/provider/cart/cart_provider.dart";
import "package:SliceCut/provider/favourite/favourite_provider.dart";
import "package:SliceCut/provider/home/home_provider.dart";
import "package:SliceCut/provider/intro_page/single_product.dart";
import "package:SliceCut/provider/login/login_provider.dart";
import "package:SliceCut/provider/main/main_provider.dart";
import "package:SliceCut/provider/navigation/navigat_provider.dart";
import "package:SliceCut/provider/profile/profile_provider.dart";
import "package:SliceCut/utils/route.dart";
import "package:flutter/material.dart";

import 'package:flutter_screenutil/flutter_screenutil.dart';

import "package:provider/provider.dart";

void main() {
  ApiClient apiClient = ApiClient(networkClient: NetworkClient());

  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => MainProvider()),
        ChangeNotifierProvider(create: (_) => NavigationProvider()),
        ChangeNotifierProvider(create: (_) => HomeProvider(api: apiClient)),
        ChangeNotifierProvider(create: (_) => SingleProduct(api: apiClient)),
        ChangeNotifierProvider(create: (_) => LoginProvider(api: apiClient)),
        ChangeNotifierProvider(create: (_) => CartProvider(api: apiClient)),
        ChangeNotifierProvider(
          create: (_) => FavouriteProvider(api: apiClient),
        ),
        ChangeNotifierProvider(create: (_) => ProfileProvider(api: apiClient)),
      ],
      child: MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    final mainProvider = Provider.of<MainProvider>(context);
    return ScreenUtilInit(
      designSize: const Size(360, 690),
      builder: (_, child) {
        return MaterialApp(
          themeMode: mainProvider.isDark ? ThemeMode.dark : ThemeMode.light,
          theme: Apptheme.LightTheme,
          darkTheme: Apptheme.darkTheme,
          initialRoute: RouterGenerator.splashscreen,
          onGenerateRoute: RouterGenerator.routerGenerator,

          //   initialRoute: '/',
          //   routes: {
          //     '/': (context) => SplashScreen(),
          //     '/onboard': (context) => Onboard(),
          //   },
          // );
        );
      },
    );
  }
}
