import '../../models/channel.dart';

import '../../models/radio.dart';

class BaofengUV5R extends Radio {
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
      RadioTemplatePowerLevel(name: "Low", power: "1.0w"),
      RadioTemplatePowerLevel(name: "High", power: "5.0w"),
    ],
    usePowerLevelName: true,
  );
}
