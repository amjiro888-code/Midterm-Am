import 'package:flutter/material.dart';
import 'package:my_app/developer.dart';
import 'package:my_app/home.dart';
import 'package:my_app/product.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'my app',
      debugShowMaterialGrid: false,
        initialRoute: '/',
      routes:{
        '/':(context) => const Home(),
       '/product':(context) => const Product(),
       '/developer':(context)=>const Developer(),
      }
      );
  }
}

