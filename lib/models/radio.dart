
import '../utility/export.dart';

import 'channel.dart';
import 'zone.dart';

class RadioTemplateFrequencies {
  String low;
  String high;
  List<ChannelMode> modes;

  new({
    required this.low,
    required this.high,
    required this.modes
  });
}

class RadioTemplatePowerLevel {
  String name;
  String power;

  new ({
    required this.name,
    required this.power
  });
}

/// A template holding settings for specific models of radios
abstract class Radio {
  /// The name of the template/model.
  String name;
  /// The number of channels in the radio
  int numOfChannels;
  /// Whether the index for the first channel is zero
  bool channelStartsAtZero;
  /// Bands
  List<RadioTemplateFrequencies> frequencies;
  /// Power Levels
  List<RadioTemplatePowerLevel> powerLevels;
  /// Whether to use power names or actual power
  bool usePowerLevelName;
  /// Zones
  List<Zone> zones;

  /// Constructor
  new({
    required this.name,
    required this.numOfChannels,
    required this.channelStartsAtZero,
    required this.frequencies,
    required this.powerLevels,
    required this.usePowerLevelName,
    required this.zones,
  });

  List<ExportableContent> exportFiles(){ return []; }
}
