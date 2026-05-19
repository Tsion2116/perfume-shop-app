import 'package:flutter/material.dart';
import '../widgets/category_card.dart';
import '../widgets/category_chip.dart';

class CategoriesPage extends StatefulWidget {
  const CategoriesPage({super.key});

  @override
  State<CategoriesPage> createState() => _CategoriesPageState();
}

class _CategoriesPageState extends State<CategoriesPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(backgroundColor: Colors.white),
      drawer: Drawer(child: Text('drawer')),
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: BoxDecoration(
          image: DecorationImage(
            image: AssetImage('assets/images/pink_background.jpg'),
            fit: BoxFit.fill,
          ),
        ),
        child: Container(
          child: Column(
            children: [
              Container(
                color: Colors.white,
                width: double.infinity,
                padding: EdgeInsets.only(left: 16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Featured'),
                    Text('Categories'),
                    SizedBox(height: 16),
                    SingleChildScrollView(
                      scrollDirection: Axis.horizontal,
                      child: Wrap(
                        spacing: 8,
                        alignment: WrapAlignment.spaceBetween,

                        children: [
                          CategoryChip(
                            text: 'All',
                            isSelected: false,
                            onSelected: selectChip,
                          ),

                          CategoryChip(
                            text: 'Miss Dior',
                            isSelected: false,
                            onSelected: selectChip,
                          ),

                          CategoryChip(
                            text: 'Chanel',
                            isSelected: false,
                            onSelected: selectChip,
                          ),

                          CategoryChip(
                            text: 'Gucci',
                            isSelected: false,
                            onSelected: selectChip,
                          ),

                          CategoryChip(
                            text: 'Hermes',
                            isSelected: false,
                            onSelected: selectChip,
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              Expanded(
                child: GridView.count(
                  crossAxisCount: 2,
                  childAspectRatio: 0.65,
                  mainAxisSpacing: 8,
                  crossAxisSpacing: 8,
                  padding: EdgeInsets.only(top: 16, left: 8),
                  children: [
                    CategoryCard(
                      name: 'gucci',
                      picture: AssetImage('assets/images/gucci/gucci_1.png'),
                      description: 'Amazing Smell',
                      price: 'dollar 45',
                      onPressed: () {},
                    ),
                    CategoryCard(
                      name: 'Dior',
                      picture: AssetImage('assets/images/dior/dior_6.webp'),
                      description: 'Amazing Smell',
                      price: 'dollar 45',
                      onPressed: () {},
                    ),
                    CategoryCard(
                      name: 'chanel',
                      picture: AssetImage('assets/images/chanel/chanel_4.png'),
                      description: 'Amazing Smell',
                      price: 'dollar 45',
                      onPressed: () {},
                    ),
                    CategoryCard(
                      name: 'chanel',
                      picture: AssetImage('assets/images/chanel/chanel_7.webp'),
                      description: 'Amazing Smell',
                      price: 'dollar 45',
                      onPressed: () {},
                    ),

                    CategoryCard(
                      name: 'Dior',
                      picture: AssetImage('assets/images/dior/dior_3.webp'),
                      description: 'Amazing Smell',
                      price: 'dollar 45',
                      onPressed: () {},
                    ),

                    CategoryCard(
                      name: 'gucci',
                      picture: AssetImage('assets/images/gucci/gucci_2.webp'),
                      description: 'Amazing Smell',
                      price: 'dollar 45',
                      onPressed: () {},
                    ),
                    CategoryCard(
                      name: 'hermes',
                      picture: AssetImage('assets/images/hermes/hermes_1.webp'),
                      description: 'Amazing Smell',
                      price: 'dollar 45',
                      onPressed: () {},
                    ),
                    CategoryCard(
                      name: 'hermes',
                      picture: AssetImage('assets/images/hermes/hermes_3.png'),
                      description: 'Amazing Smell',
                      price: 'dollar 45',
                      onPressed: () {},
                    ),
                    CategoryCard(
                      name: 'Dior',
                      picture: AssetImage('assets/images/dior/dior_8.png'),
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
      ),
    );
  }
}

void selectChip(bool isSelected) {}
