import 'package:flutter/material.dart';
import 'screens/categories_page.dart';
import 'screens/product_page.dart';

void main() {
  runApp(const PerfumeShopApp());
}

class PerfumeShopApp extends StatelessWidget {
  const PerfumeShopApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: .fromSeed(
          seedColor: const Color.fromARGB(255, 221, 92, 165),
        ),
        useMaterial3: true,
      ),
      home: ProductPage(),
    );
  }
}
