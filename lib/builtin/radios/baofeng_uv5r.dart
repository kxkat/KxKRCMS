import '/builtin/radios/chirp_export_interface.dart';
import '/models/channel.dart';
import '/models/radio.dart';

/// Represents the Baofeng UV5R radio model and its configuration.
///
/// This class implements the [ChirpExportInterface] to define specific
/// hardware characteristics like frequency ranges, power levels, and channel mapping.
class BaofengUV5R extends ChirpExportInterface {
  BaofengUV5R({
    required super.name,
    required super.zones,
  }) : super(
    numOfChannels: 128,
    channelStartsAtZero: true,
    frequencies: [
      RadioTemplateFrequencies(low: "136.00000", high: "174.00000", modes: [ChannelMode.nfm, ChannelMode.fm]),
      RadioTemplateFrequencies(low: "400.00000", high: "520.00000", modes: [ChannelMode.nfm, ChannelMode.fm])
    ],
    powerLevels: [
      RadioTemplatePowerLevel(name: "Low", power: "1.0"),
      RadioTemplatePowerLevel(name: "High", power: "5.0"),
    ],
    usePowerLevelName: true,
  );
}


