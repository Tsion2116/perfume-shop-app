import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_en.dart';
import 'app_localizations_fr.dart';
import 'app_localizations_ja.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'l10n/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale)
    : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations? of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations);
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegate, GlobalCupertinoLocalizations.delegate,
  /// and GlobalWidgetsLocalizations.delegate.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
        delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
      ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('en'),
    Locale('fr'),
    Locale('ja'),
  ];

  /// No description provided for @appTitle.
  ///
  /// In en, this message translates to:
  /// **'My App'**
  String get appTitle;

  /// No description provided for @featured.
  ///
  /// In en, this message translates to:
  /// **'Featured'**
  String get featured;

  /// No description provided for @categories.
  ///
  /// In en, this message translates to:
  /// **'Categories'**
  String get categories;

  /// No description provided for @all.
  ///
  /// In en, this message translates to:
  /// **'All'**
  String get all;

  /// No description provided for @missDior.
  ///
  /// In en, this message translates to:
  /// **'Miss Dior'**
  String get missDior;

  /// No description provided for @chanel.
  ///
  /// In en, this message translates to:
  /// **'Chanel'**
  String get chanel;

  /// No description provided for @gucci.
  ///
  /// In en, this message translates to:
  /// **'Gucci'**
  String get gucci;

  /// No description provided for @hermes.
  ///
  /// In en, this message translates to:
  /// **'Hermes'**
  String get hermes;

  /// No description provided for @gucciOne.
  ///
  /// In en, this message translates to:
  /// **'FLORA GARDENIA'**
  String get gucciOne;

  /// No description provided for @gucciOneDesc.
  ///
  /// In en, this message translates to:
  /// **'A luminous floral fragrance with gardenia, jasmine, and pear blossom notes.'**
  String get gucciOneDesc;

  /// No description provided for @gucciOneInfo.
  ///
  /// In en, this message translates to:
  /// **'GUCCI FLORA 100ml'**
  String get gucciOneInfo;

  /// No description provided for @gucciTwo.
  ///
  /// In en, this message translates to:
  /// **'FLORA GORGEOUS'**
  String get gucciTwo;

  /// No description provided for @gucciTwoDesc.
  ///
  /// In en, this message translates to:
  /// **'A vibrant and captivating scent with gardenia, jasmine, and vanilla.'**
  String get gucciTwoDesc;

  /// No description provided for @gucciTwoInfo.
  ///
  /// In en, this message translates to:
  /// **'GUCCI FLORA 100ml'**
  String get gucciTwoInfo;

  /// No description provided for @diorOne.
  ///
  /// In en, this message translates to:
  /// **'BLOOMING BOUQUET'**
  String get diorOne;

  /// No description provided for @diorOneDesc.
  ///
  /// In en, this message translates to:
  /// **'A fresh and romantic bouquet of peony, rose, and white musk.'**
  String get diorOneDesc;

  /// No description provided for @diorOneInfo.
  ///
  /// In en, this message translates to:
  /// **'DIOR BLOOMING 100ml'**
  String get diorOneInfo;

  /// No description provided for @diorTwo.
  ///
  /// In en, this message translates to:
  /// **'J\'ADORE'**
  String get diorTwo;

  /// No description provided for @diorTwoDesc.
  ///
  /// In en, this message translates to:
  /// **'An iconic floral composition of ylang-ylang, rose, and jasmine.'**
  String get diorTwoDesc;

  /// No description provided for @diorTwoInfo.
  ///
  /// In en, this message translates to:
  /// **'DIOR J\'ADORE 100ml'**
  String get diorTwoInfo;

  /// No description provided for @chanelOne.
  ///
  /// In en, this message translates to:
  /// **'CHANEL NO. 5'**
  String get chanelOne;

  /// No description provided for @chanelOneDesc.
  ///
  /// In en, this message translates to:
  /// **'A timeless classic with aldehydes, jasmine, rose, and sandalwood.'**
  String get chanelOneDesc;

  /// No description provided for @chanelOneInfo.
  ///
  /// In en, this message translates to:
  /// **'CHANEL NO.5 100ml'**
  String get chanelOneInfo;

  /// No description provided for @chanelTwo.
  ///
  /// In en, this message translates to:
  /// **'COCO MADEMOISELLE'**
  String get chanelTwo;

  /// No description provided for @chanelTwoDesc.
  ///
  /// In en, this message translates to:
  /// **'A modern oriental fragrance with orange, jasmine, and patchouli.'**
  String get chanelTwoDesc;

  /// No description provided for @chanelTwoInfo.
  ///
  /// In en, this message translates to:
  /// **'CHANEL COCO 100ml'**
  String get chanelTwoInfo;

  /// No description provided for @hermesOne.
  ///
  /// In en, this message translates to:
  /// **'TERRE D\'HERMÈS'**
  String get hermesOne;

  /// No description provided for @hermesOneDesc.
  ///
  /// In en, this message translates to:
  /// **'An earthy and woody scent with orange, grapefruit, and cedar.'**
  String get hermesOneDesc;

  /// No description provided for @hermesOneInfo.
  ///
  /// In en, this message translates to:
  /// **'HERMÈS TERRE 100ml'**
  String get hermesOneInfo;

  /// No description provided for @hermesTwo.
  ///
  /// In en, this message translates to:
  /// **'TWILLY D\'HERMÈS'**
  String get hermesTwo;

  /// No description provided for @hermesTwoDesc.
  ///
  /// In en, this message translates to:
  /// **'A spicy floral fragrance with ginger, tuberose, and sandalwood.'**
  String get hermesTwoDesc;

  /// No description provided for @hermesTwoInfo.
  ///
  /// In en, this message translates to:
  /// **'HERMÈS TWILLY 100ml'**
  String get hermesTwoInfo;
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) =>
      <String>['en', 'fr', 'ja'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'en':
      return AppLocalizationsEn();
    case 'fr':
      return AppLocalizationsFr();
    case 'ja':
      return AppLocalizationsJa();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
