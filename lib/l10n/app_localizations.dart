import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:material_ui/material_ui.dart' show GlobalMaterialLocalizations;
import 'package:intl/intl.dart' as intl;

import 'app_localizations_en.dart';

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
  /// GlobalMaterialLocalizations.delegates.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
        delegate,
        ...GlobalMaterialLocalizations.delegates,
      ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[Locale('en')];

  /// No description provided for @title.
  ///
  /// In en, this message translates to:
  /// **'KxKRCMS'**
  String get title;

  /// No description provided for @btnCancel.
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get btnCancel;

  /// No description provided for @btnSave.
  ///
  /// In en, this message translates to:
  /// **'Save'**
  String get btnSave;

  /// No description provided for @btnConfirm.
  ///
  /// In en, this message translates to:
  /// **'Confirm'**
  String get btnConfirm;

  /// No description provided for @btnPptClick.
  ///
  /// In en, this message translates to:
  /// **'[CLICK]'**
  String get btnPptClick;

  /// No description provided for @btnManageView.
  ///
  /// In en, this message translates to:
  /// **'Manage System'**
  String get btnManageView;

  /// No description provided for @btnSaveToFile.
  ///
  /// In en, this message translates to:
  /// **'Save to File'**
  String get btnSaveToFile;

  /// No description provided for @btnLoadFromFile.
  ///
  /// In en, this message translates to:
  /// **'Load from File'**
  String get btnLoadFromFile;

  /// No description provided for @btnManageChannels.
  ///
  /// In en, this message translates to:
  /// **'Manage Channels'**
  String get btnManageChannels;

  /// No description provided for @btnManageZones.
  ///
  /// In en, this message translates to:
  /// **'Manage Zones'**
  String get btnManageZones;

  /// No description provided for @btnManageRadios.
  ///
  /// In en, this message translates to:
  /// **'Manage Radios'**
  String get btnManageRadios;

  /// No description provided for @pptNone.
  ///
  /// In en, this message translates to:
  /// **'NONE'**
  String get pptNone;

  /// No description provided for @pptSetChannelName.
  ///
  /// In en, this message translates to:
  /// **'Set Channel Name'**
  String get pptSetChannelName;

  /// No description provided for @pptSetChannelRxFreq.
  ///
  /// In en, this message translates to:
  /// **'Set Channel Rx Freq'**
  String get pptSetChannelRxFreq;

  /// No description provided for @pptSetChannelTxFreq.
  ///
  /// In en, this message translates to:
  /// **'Set Channel Tx Freq'**
  String get pptSetChannelTxFreq;

  /// No description provided for @pptSetChannelMode.
  ///
  /// In en, this message translates to:
  /// **'Set Channel Mode'**
  String get pptSetChannelMode;

  /// No description provided for @pptSetChannelPower.
  ///
  /// In en, this message translates to:
  /// **'Set Channel Power'**
  String get pptSetChannelPower;

  /// No description provided for @pptSetChannelTxEnable.
  ///
  /// In en, this message translates to:
  /// **'Set Channel Tx Exabled'**
  String get pptSetChannelTxEnable;

  /// No description provided for @pptSetChannelComment.
  ///
  /// In en, this message translates to:
  /// **'Set Channel Comment'**
  String get pptSetChannelComment;

  /// No description provided for @pptChannelConfirmDelete.
  ///
  /// In en, this message translates to:
  /// **'Delete Channel'**
  String get pptChannelConfirmDelete;

  /// No description provided for @pptSetZoneName.
  ///
  /// In en, this message translates to:
  /// **'Set Zone Name'**
  String get pptSetZoneName;

  /// No description provided for @pptZoneConfirmDelete.
  ///
  /// In en, this message translates to:
  /// **'Delete Zone'**
  String get pptZoneConfirmDelete;

  /// No description provided for @pptSetRadioName.
  ///
  /// In en, this message translates to:
  /// **'Set Radio Name'**
  String get pptSetRadioName;

  /// No description provided for @pptRadioConfirmDelete.
  ///
  /// In en, this message translates to:
  /// **'Delete Radio'**
  String get pptRadioConfirmDelete;

  /// The conventional newborn programmer greeting
  ///
  /// In en, this message translates to:
  /// **'Hello World!'**
  String get helloWorld;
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
      <String>['en'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'en':
      return AppLocalizationsEn();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
