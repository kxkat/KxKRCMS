import 'package:kxkrcms/utility/save_load.dart';
import '/models/channel.dart';
import '../../models/radio_type.dart';
import '/models/zone.dart';

abstract class Anytone890CPSExportInterface extends RadioType {
  new({
    required super.name,
    required super.numOfChannels,
    required super.channelStartsAtZero,
    required super.frequencies,
    required super.powerLevels,
    required super.usePowerLevelName
  }) : super(
    emptyChannel: Channel(
      name: '',
      rxFreq: frequencies.first.low,
      txFreq: frequencies.first.low,
      mode: frequencies.first.modes.first,
      rxSqlSig: SqlSignal(type: SqlSignalType.DCS, value: "315"),
      txSqlSig: SqlSignal(type: SqlSignalType.DCS, value: "315"),
      power: 0.1,
      txEnable: false,
      note: 'Null channel')
  );

  @override
  List<ExportableContent> exportFiles(String name, List<Zone> zones) {
    // Set up the basic file headers
    String channelFileContent = 'No.,Channel Name,Receive Frequency,Transmit Frequency,Channel Type,Transmit Power,Bandwidth,CTCSS/DCS Decode,CTCSS/DCS Encode,Contact/TG,Contact/TG Call Type,Contact/TG TG/DMR ID,Radio ID,Busy Lock/TX Permit,Squelch Mode,Optional Signal,DTMF ID,2Tone ID,5Tone ID,PTT ID,RX Color Code,Slot,Scan List,Receive Group List,PTT Prohibit,Reverse,Digital Duplex,Slot Suit,AES Encryption Key,Digital Encryption,Call Confirmation,Talk Around(Simplex),Work Alone,Custom CTCSS,2Tone Decode,Ranging,Idle TX,APRS RX,Analog APRS PTT Mode,Digital APRS PTT Mode,APRS Report Type,Digital APRS Report Channel,Correct Frequency[Hz],SMS Confirmation,Exclude channel from roaming,DMR Mode,DataACK Disable,5Tone BOT ID,5Tone EOT ID,Auto Scan,Ana APRS Mute,Send Talker Alias,AnaAprsTxPath,ARC4,ex_emg_kind,Rpga_Mdc,DisturEn,DisturFreq,dmr_crc_ignore,compand,tx_talkalaes,dup_call,tx_int,BtRxState,idle_tx,nxdn_wn,NxdnRpga,nxdnSqCon,NxdnTxBusy,NxDnPttId,EnRan,DeRan,NxdnEncry,NxdnGroupId,NxdnIdNum,NxdnStateNum,txcc\n';
    String zoneFileContent = '"No.","Zone Name","Zone Channel Member","Zone Channel Member RX Frequency","Zone Channel Member TX Frequency","A Channel","A Channel RX Frequency","A Channel TX Frequency","B Channel","B Channel RX Frequency","B Channel TX Frequency","Zone Hide "\n';

    // List of all channels in radio
    List<Channel?> allChannels = [];

    // Build the list
    for (Zone z in zones) {
      int channelCount = 0;
      for (Channel c in z.channels) {
        allChannels.add(c);
        channelCount ++;
      }
      while (channelCount < Zone.numChannels) {
        allChannels.add(null);
        channelCount++;
      }
    }

    for (int i = 0; i < allChannels.length; i++) {
      if (allChannels[i] == null) continue;
      Channel c = allChannels[i]!;
      String chString = '';
      chString += '${i.toString()},';
      chString += '${c.name},';
      chString += '${c.rxFreq},';
      chString += '${c.txFreq},';
      String modeType = '';
      switch (c.mode) {
        case ChannelMode.FM:
        case ChannelMode.NFM:
        case ChannelMode.AM:
        case ChannelMode.USB:
        case ChannelMode.LSB:
          modeType = 'A-Analog';
      }
      chString += '$modeType,';
      String powerName = '';
      for (RadioTemplatePowerLevel pl in super.powerLevels) {
        if (pl.power == c.power) powerName = pl.name;
      }
      chString += '$powerName,';
      chString += '${c.mode == ChannelMode.FM? '25K' : '12.5K'},';
      String rxSqlStr = '';
      if (c.rxSqlSig != null &&
        (c.rxSqlSig!.type == .CTCSS || c.rxSqlSig!.type == .DCS)) {
        rxSqlStr = c.rxSqlSig!.value;
      }
      chString += '$rxSqlStr,';
      String txSqlStr = '';
      if (c.txSqlSig != null &&
        (c.txSqlSig!.type == .CTCSS || c.txSqlSig!.type == .DCS)) {
        txSqlStr = c.txSqlSig!.value;
      }
      chString += '$txSqlStr,';
      chString += ',,,,,Carrier,,,,,,,,,,';
      chString += '${c.txEnable? 'Off' : 'On'},';
      chString += ',,,,,,,,,,,,,,,,,,,,\n'; // last is smsconf
    }

    return [
      ExportableContent(name: "$name-channels.csv", value: channelFileContent),
      ExportableContent(name: "$name-zones.csv", value: zoneFileContent),
    ];
  }
}

