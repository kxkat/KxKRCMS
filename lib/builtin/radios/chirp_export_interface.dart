import 'package:kxkrcms/utility/save_load.dart';
import '/models/channel.dart';
import '../../models/radio_type.dart';
import '/models/zone.dart';

abstract class ChirpExportInterface extends RadioType {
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

    List<Channel?> radioChannels = [];

    // Build the list of channels in the radio
    for (Zone z in zones) {
      /// Zone / group header channel
      // Add a header channel for each zone to represent the group structure
      Channel headerChannel = super.emptyChannel.clone();
      headerChannel.name = z.name;
      radioChannels.add(headerChannel);

      int zChannelCount = 0;
      // Add the actual channels belonging to the zone
      for (Channel c in z.channels) {
        radioChannels.add(c);
        zChannelCount++;
      }
      // Fill remaining slots in the zone to reach maxSize to maintain structure
      while (zChannelCount < Zone.numChannels) {
        radioChannels.add(null);
        zChannelCount++;
      }
    }

    // Convert the list to CSV format
    String out = "Location,Name,Frequency,Duplex,Offset,Tone,rToneFreq,cToneFreq,DtcsCode,DtcsPolarity,RxDtcsCode,CrossMode,Mode,TStep,Skip,Power,Comment,URCALL,RPT1CALL,RPT2CALL,DVCODE\n";

    for (int i = 0; i < radioChannels.length; i++) {
      Channel? c = radioChannels[i];
      if (c == null) {
        continue;
      }

      // Duplex identifier: determines if the radio is Off, Simplex (+), or Duplex (-/+)
      String duplexChar = "";
      if (c.txEnable == false) duplexChar = "off";
      else if (double.parse(c.txFreq) > double.parse(c.rxFreq)) duplexChar = "+";
      else if (double.parse(c.txFreq) < double.parse(c.rxFreq)) duplexChar = "-";
      else duplexChar = "";

      // Calculate the frequency offset between TX and RX
      double offset = double.parse(c.txFreq) - double.parse(c.rxFreq);

      // Default values for tones and signaling
      String tone = "";
      String rToneFreq = "88.5"; // TX
      String cToneFreq = "88.5"; // TX+RX or RX
      String dtcsCode = "23"; // TX+RX or TX
      String dtcsPolarity = "NN";
      String rxDtcsCode = "23"; // RX
      String crossMode = "Tone->Tone";

      // Determine the correct tone/signal type based on the channel's SQL signals
      if (c.txSqlSig != null) {
        SqlSignalType txType = c.txSqlSig!.type;
        if (c.rxSqlSig != null) {
          SqlSignalType rxType = c.rxSqlSig!.type;
          // Handle DTCS (Digital Tone)
          if (txType == SqlSignalType.DCS && rxType == SqlSignalType.DCS) {
            tone = "DTCS";
            dtcsCode = c.txSqlSig!.value;
          }
          // Handle CTSCS (Continuous Tone-Coded Squelch System)
          else if (txType == SqlSignalType.CTCSS && rxType == SqlSignalType.CTCSS) {
            tone = "TSQL";
            cToneFreq = c.txSqlSig!.value;
          }
        }
        // Handle single-sided CTCSS
        else if (txType == SqlSignalType.CTCSS) {
          tone = "Tone";
          rToneFreq = c.txSqlSig!.value;
        }
      }

      String tstep = "5";
      String skip = "";
      String power = "${c.power}W";

      // Append the formatted CSV line for this channel
      out += "${i+1},${c.name},${c.rxFreq},$duplexChar,$offset,$tone,$rToneFreq,$cToneFreq,$dtcsCode,$dtcsPolarity,$rxDtcsCode,$crossMode,${c.mode.name.toUpperCase()},$tstep,$skip,$power,${c.note},,,,\n";
    }

    // Return in a way where the UI can handle the file download
    return [ExportableContent(name: "$name-channels.csv", value: out)];
  }
}

