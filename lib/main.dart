// Made By Mahdi Yaqubi at 21.Dec.2026


import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:suchi_shop_ui/model/shop.dart';
import 'package:suchi_shop_ui/pages/cart_page.dart';
import 'package:suchi_shop_ui/pages/intro_page.dart';
import 'package:suchi_shop_ui/pages/menu_page.dart';

void main() {
  runApp(
    ChangeNotifierProvider(
      create: (context) => Shop(),
      child: const MyApp(),
    )
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: IntroPage(),
      routes: {
        '/intropage': (context)=> const IntroPage(), 
        '/menupage': (context)=> const MenuPage(), 
        '/cartpage': (context)=> const CartPage(), 
      },
    );
  }
}