import 'package:flutter/material.dart';
import 'screens/categories_page.dart';
import 'screens/product_page.dart';
import 'l10n/app_localizations.dart';

void main() {
  runApp(const PerfumeShopApp());
}

class PerfumeShopApp extends StatefulWidget {
  const PerfumeShopApp({super.key});

  @override
  State<PerfumeShopApp> createState() => _PerfumeShopAppState();
}

class _PerfumeShopAppState extends State<PerfumeShopApp> {
  Locale _locale = const Locale('en');

  void changeLanguage(Locale locale) {
    setState(() {
      _locale = locale;
    });
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      locale: _locale,
      debugShowCheckedModeBanner: false,
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      supportedLocales: AppLocalizations.supportedLocales,
      theme: ThemeData(
        colorScheme: .fromSeed(
          seedColor: const Color.fromARGB(255, 221, 92, 165),
        ),
        useMaterial3: true,
      ),
      home: CategoriesPage(
        onLanguageChange: changeLanguage,
        currentLocale: _locale,
      ),
    );
  }
}
