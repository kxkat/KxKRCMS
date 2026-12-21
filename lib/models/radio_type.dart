import 'package:kxkrcms/utility/save_load.dart';
import 'channel.dart';
import 'zone.dart';

/// Represents a frequency range and associated channel modes for a radio.
class RadioTypeFreqs {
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
  double power;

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
  List<RadioTypeFreqs> frequencies;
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

  List<ExportableContent> exportFiles(String name, List<Zone> zones){ return []; }

  Channel? validateChannel(Channel c) {
    c = c.clone();
    bool isValidTx = false;
    bool isValidRx = false;
    double power = 0;
    double powerLow = powerLevels.first.power;

    for (RadioTypeFreqs rf in frequencies) {
      if (double.parse(c.txFreq) > double.parse(rf.low) && double.parse(c.txFreq) < double.parse(rf.high)) {
        for (ChannelMode m in rf.modes) {
          if (c.mode == m) {
            isValidTx = true;
            for (RadioTemplatePowerLevel p in powerLevels) {
              if (c.power >= p.power && p.power >= power) power = p.power;
              if (p.power < powerLow) powerLow = p.power;
            }
          }
        }
      }
      if (double.parse(c.rxFreq) > double.parse(rf.low) && double.parse(c.rxFreq) < double.parse(rf.high)) {
        for (ChannelMode m in rf.modes) {
          if (c.mode == m) isValidRx = true;
        }
      }
    }
    if (isValidRx && isValidTx) {
      c.power = power;
      if (power == 0) {
        c.power = powerLow;
        c.txEnable = false;
      }
      return c;
    }
    return null;
  }
}

