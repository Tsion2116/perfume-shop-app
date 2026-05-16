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
      appBar: AppBar(),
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
                            text: 'J\'Adore',
                            isSelected: false,
                            onSelected: selectChip,
                          ),

                          CategoryChip(
                            text: 'MISS DIOR',
                            isSelected: false,
                            onSelected: selectChip,
                          ),

                          CategoryChip(
                            text: 'POISON',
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
                child: Padding(
                  padding: EdgeInsets.only(right: 16),
                  child: GridView.count(
                    crossAxisCount: 2,
                    childAspectRatio: 0.65,
                    mainAxisSpacing: 8,
                    crossAxisSpacing: 8,
                    children: [
                      CategoryCard(
                        name: 'Dior',
                        picture: AssetImage('assets/images/perfume_1.jpg'),
                        description: 'Amazing Smell',
                        price: 'dollar 45',
                        onPressed: () {},
                      ),
                      CategoryCard(
                        name: 'Dior',
                        picture: AssetImage('assets/images/perfume_1.jpg'),
                        description: 'Amazing Smell',
                        price: 'dollar 45',
                        onPressed: () {},
                      ),
                      CategoryCard(
                        name: 'Dior',
                        picture: AssetImage('assets/images/perfume_1.jpg'),
                        description: 'Amazing Smell',
                        price: 'dollar 45',
                        onPressed: () {},
                      ),
                      CategoryCard(
                        name: 'Dior',
                        picture: AssetImage('assets/images/perfume_1.jpg'),
                        description: 'Amazing Smell',
                        price: 'dollar 45',
                        onPressed: () {},
                      ),
                      CategoryCard(
                        name: 'Dior',
                        picture: AssetImage('assets/images/perfume_1.jpg'),
                        description: 'Amazing Smell',
                        price: 'dollar 45',
                        onPressed: () {},
                      ),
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
              ),
            ],
          ),
        ),
      ),
    );
  }
}

void selectChip(bool isSelected) {}
