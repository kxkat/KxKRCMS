import '../../models/channel.dart';

import '../../models/radio_template.dart';


/*
JSON for basic Baofeng UV5R

{
  "name": "Baofeng UV5R",
  "numberOfChannels": 128,
  "channelStartsAtZero": true,
  "frequencies": [
    { "low": "136.00000", "high": "174.00000", "modes": ["fm", "nfm"] },
    { "low": "400.00000", "high": "520.00000", "modes": ["fm", "nfm"] }
  ],
  "powerLevels": [
    { "name": "Low", "power": "1.0w" },
    { "name": "High", "power": "5.0w" }
  ],
  "usePowerLevelName": true,
}
*/
final RadioTemplate baofengUV5R = RadioTemplate(
  name: "Baofeng UV5R",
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
  usePowerLevelName: true
);