import 'package:kxkrcms/utility/save_load.dart';
import 'channel.dart';
import 'zone.dart';

/// Represents a frequency range and associated channel modes for a radio.
class RadioTemplateFrequencies {
  /// The lower frequency bound.
  String low;
  /// The upper frequency bound.
  String high;
  /// The list of available modes for these frequencies.
  List<ChannelMode> modes;

  new({
    required this.low,
    required this.high,
    required this.modes
  });
}

/// Represents a power level setting for a radio.
class RadioTemplatePowerLevel {
  /// The display name of the power level (e.g., "High", "Low").
  String name;
  /// The actual power value.
  String power;

  new ({
    required this.name,
    required this.power
  });
}

/// A template holding settings for specific models of radios
abstract class RadioType {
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
  /// An empty invalid channel
  Channel emptyChannel;

  /// Constructor
  RadioType({
    required this.name,
    required this.numOfChannels,
    required this.channelStartsAtZero,
    required this.frequencies,
    required this.powerLevels,
    required this.usePowerLevelName,
    required this.emptyChannel,
  });

  List<ExportableContent> exportFiles(List<Zone> zones){ return []; }

  Channel? validateChannel(Channel c) { return null; }
}

