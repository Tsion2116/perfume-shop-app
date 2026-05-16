import 'package:flutter/material.dart';
import '../widgets/category_card.dart';

class CategoriesPage extends StatefulWidget {
  const CategoriesPage({super.key});

  @override
  State<CategoriesPage> createState() => _CategoriesPageState();
}

class _CategoriesPageState extends State<CategoriesPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: BoxDecoration(
          image: DecorationImage(
            image: AssetImage('assets/images/pink_background.jpg'),
            fit: BoxFit.fill,
          ),
        ),
        child: Column(
          children: [
            Text('Featured'),
            Text('Categories'),
            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(children: [

            ],),
            ),
            Expanded(
              child: GridView.count(
                crossAxisCount: 2,
                children: [
                  CategoryCard(
                    name: 'Dior',
                    picture: AssetImage('assets/images/perfume_1.jpg'),
                    description: 'Amazing Smell',
                    price: 'dollar 45',
                    onPressed: () {},
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
