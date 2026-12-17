
import '/models/channel.dart';

List<Channel> testGlobalChannelList = [
  Channel(
    name: "2m Call",
    rxFreq: "146.52000",
    txFreq: "146.52000",
    mode: ChannelMode.fm,
    rxSqlSig: null,
    txSqlSig: null,
    power: 5.0,
    txEnable: true,
    comment: "2m Ham Call",
  ),
  Channel(
    name: "GMRS 16",
    rxFreq: "462.57500",
    txFreq: "462.57500",
    mode: ChannelMode.fm,
    rxSqlSig: null,
    txSqlSig: null,
    power: 5.0,
    txEnable: true,
    comment: "GMRS Channel 16",
  ),
  Channel(
    name: "GMRS 17R",
    rxFreq: "462.60000",
    txFreq: "467.60000",
    mode: ChannelMode.fm,
    rxSqlSig: null,
    txSqlSig: null,
    power: 5.0,
    txEnable: true,
    comment: "Repeater channel for GMRS channel 17",
  ),
  Channel(
    name: "GMRS 18 - LOOOOOOOOOOOOOONG",
    rxFreq: "462.62500",
    txFreq: "462.62500",
    mode: ChannelMode.fm,
    rxSqlSig: null,
    txSqlSig: null,
    power: 5.0,
    txEnable: true,
    comment: "Because LONG!!!",
  ),
];