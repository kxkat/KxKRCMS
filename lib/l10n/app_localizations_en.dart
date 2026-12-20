// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get title => 'KxKRCMS';

  @override
  String get btnCancel => 'Cancel';

  @override
  String get btnSave => 'Save';

  @override
  String get btnConfirm => 'Confirm';

  @override
  String get btnPptClick => '[CLICK]';

  @override
  String get btnManageView => 'Manage System';

  @override
  String get btnSaveToFile => 'Save to File';

  @override
  String get btnLoadFromFile => 'Load from File';

  @override
  String get btnManageChannels => 'Manage Channels';

  @override
  String get btnManageZones => 'Manage Zones';

  @override
  String get btnManageRadios => 'Manage Radios';

  @override
  String get pptNone => 'NONE';

  @override
  String get pptSetChannelName => 'Set Channel Name';

  @override
  String get pptSetChannelRxFreq => 'Set Channel Rx Freq';

  @override
  String get pptSetChannelTxFreq => 'Set Channel Tx Freq';

  @override
  String get pptSetChannelMode => 'Set Channel Mode';

  @override
  String get pptSetChannelPower => 'Set Channel Power';

  @override
  String get pptSetChannelTxEnable => 'Set Channel Tx Exabled';

  @override
  String get pptSetChannelComment => 'Set Channel Comment';

  @override
  String get pptChannelConfirmDelete => 'Delete Channel';

  @override
  String get pptSetZoneName => 'Set Zone Name';

  @override
  String get pptZoneConfirmDelete => 'Delete Zone';

  @override
  String get pptSetRadioName => 'Set Radio Name';

  @override
  String get pptRadioConfirmDelete => 'Delete Radio';

  @override
  String get helloWorld => 'Hello World!';
}
