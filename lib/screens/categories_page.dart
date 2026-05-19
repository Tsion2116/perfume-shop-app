import 'package:flutter/material.dart';

import '../l10n/app_localizations.dart';
import '../widgets/category_card.dart';
import '../widgets/category_chip.dart';
import '../styles/constants.dart';

class CategoriesPage extends StatefulWidget {
  const CategoriesPage({
    super.key,
    required this.onLanguageChange,
    required this.currentLocale,
  });

  final Function(Locale)? onLanguageChange;
  final Locale currentLocale;

  @override
  State<CategoriesPage> createState() => _CategoriesPageState();
}

class _CategoriesPageState extends State<CategoriesPage> {
  String selectedCategory = 'All';

  void _changeLanguage(Locale locale) {
    if (widget.onLanguageChange != null) {
      widget.onLanguageChange!(locale);
    }
  }

  void selectChip(String category) {
    setState(() {
      selectedCategory = category;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        actions: [
          PopupMenuButton<Locale>(
            icon: Icon(Icons.translate_rounded),
            onSelected: (Locale locale) {
              _changeLanguage(locale);
            },
            itemBuilder: (BuildContext context) => [
              CheckedPopupMenuItem(
                checked: widget.currentLocale == const Locale('en'),
                value: Locale('en'),
                child: Text('English'),
              ),
              PopupMenuDivider(height: 2, indent: 4, endIndent: 4),
              CheckedPopupMenuItem(
                checked: widget.currentLocale == const Locale('ja'),
                value: Locale('ja'),
                child: Text('Japanese(日本語)'),
              ),
              PopupMenuDivider(height: 2, indent: 4, endIndent: 4),
              CheckedPopupMenuItem(
                checked: widget.currentLocale == const Locale('fr'),
                value: Locale('fr'),
                child: Text('Français'),
              ),
            ],
          ),
          const SizedBox(width: 8),
        ],
        backgroundColor: Colors.white,
      ),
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
                    Text(
                      AppLocalizations.of(context)!.featured,
                      style: mediumTextStyle,
                    ),
                    Text(
                      AppLocalizations.of(context)!.categories,
                      style: largeTextStyle,
                    ),
                    SizedBox(height: 16),
                    SingleChildScrollView(
                      scrollDirection: Axis.horizontal,
                      child: Wrap(
                        spacing: 8,
                        alignment: WrapAlignment.spaceBetween,

                        children: [
                          CategoryChip(
                            text: AppLocalizations.of(context)!.all,
                            isSelected: selectedCategory == 'All',
                            onSelected: () => selectChip('All'),
                          ),

                          CategoryChip(
                            text: AppLocalizations.of(context)!.missDior,
                            isSelected: selectedCategory == 'dior',
                            onSelected: () => selectChip('dior'),
                          ),

                          CategoryChip(
                            text: AppLocalizations.of(context)!.chanel,
                            isSelected: selectedCategory == 'chanel',
                            onSelected: () => selectChip('chanel'),
                          ),

                          CategoryChip(
                            text: AppLocalizations.of(context)!.gucci,
                            isSelected: selectedCategory == 'gucci',
                            onSelected: () => selectChip('gucci'),
                          ),

                          CategoryChip(
                            text: AppLocalizations.of(context)!.hermes,
                            isSelected: selectedCategory == 'hermes',
                            onSelected: () => selectChip('hermes'),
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
                      name: AppLocalizations.of(context)!.gucciOne,
                      picture: AssetImage('assets/images/gucci/gucci_1.png'),
                      description: AppLocalizations.of(context)!.gucciOneInfo,
                      price: 'dollar 45',
                      onPressed: () {},
                    ),
                    CategoryCard(
                      name: AppLocalizations.of(context)!.diorOne,
                      picture: AssetImage('assets/images/dior/dior_6.webp'),
                      description: AppLocalizations.of(context)!.diorOneInfo,
                      price: 'dollar 45',
                      onPressed: () {},
                    ),
                    CategoryCard(
                      name: AppLocalizations.of(context)!.chanelOne,
                      picture: AssetImage('assets/images/chanel/chanel_4.png'),
                      description: AppLocalizations.of(context)!.chanelOneInfo,
                      price: 'dollar 45',
                      onPressed: () {},
                    ),
                    CategoryCard(
                      name: AppLocalizations.of(context)!.chanelTwo,
                      picture: AssetImage('assets/images/chanel/chanel_7.webp'),
                      description: AppLocalizations.of(context)!.chanelTwoInfo,
                      price: 'dollar 45',
                      onPressed: () {},
                    ),

                    CategoryCard(
                      name: AppLocalizations.of(context)!.diorTwo,
                      picture: AssetImage('assets/images/dior/dior_3.webp'),
                      description: AppLocalizations.of(context)!.diorTwoInfo,
                      price: 'dollar 45',
                      onPressed: () {},
                    ),

                    CategoryCard(
                      name: AppLocalizations.of(context)!.gucciTwo,
                      picture: AssetImage('assets/images/gucci/gucci_2.webp'),
                      description: AppLocalizations.of(context)!.gucciTwoInfo,
                      price: 'dollar 45',
                      onPressed: () {},
                    ),
                    CategoryCard(
                      name: AppLocalizations.of(context)!.hermesOne,
                      picture: AssetImage('assets/images/hermes/hermes_1.webp'),
                      description: AppLocalizations.of(context)!.hermesOneInfo,
                      price: 'dollar 45',
                      onPressed: () {},
                    ),
                    CategoryCard(
                      name: AppLocalizations.of(context)!.hermesTwo,
                      picture: AssetImage('assets/images/hermes/hermes_3.png'),
                      description: AppLocalizations.of(context)!.hermesTwoInfo,
                      price: 'dollar 45',
                      onPressed: () {},
                    ),
                    CategoryCard(
                      name: AppLocalizations.of(context)!.diorTwo,
                      picture: AssetImage('assets/images/dior/dior_8.png'),
                      description: AppLocalizations.of(context)!.diorTwoInfo,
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
