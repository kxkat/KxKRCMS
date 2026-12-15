import '/utility/export.dart';
import '/models/channel.dart';
import '/models/radio.dart';
import '/models/zone.dart';

abstract class ChirpExportInterface extends Radio {
  new({required super.name, required super.numOfChannels, required super.channelStartsAtZero, required super.frequencies, required super.powerLevels, required super.usePowerLevelName, required super.zones});

  @override
  List<ExportableContent> exportFiles() {

    List<Channel?> radioChannels = [];

    // Build the list of channels in the radio
    for (Zone z in super.zones) {
      /// Zone / group header channel
      // Add a header channel for each zone to represent the group structure
      radioChannels.add(Channel(
        name: z.name,
        rxFreq: super.frequencies[0].low,
        txFreq: super.frequencies[0].low,
        mode: super.frequencies[0].modes[0],
        rxSqlSig: SqlSignal(type: SqlSignalType.dcs, value: "455"),
        txSqlSig: SqlSignal(type: SqlSignalType.dcs, value: "455"),
        power: 0.1,
        txEnable: false,
        comment: z.name
      ));

      int zChannelCount = 0;
      // Add the actual channels belonging to the zone
      for (Channel c in z.channels) {
        radioChannels.add(c);
        zChannelCount++;
      }
      // Fill remaining slots in the zone to reach maxSize to maintain structure
      while (zChannelCount < Zone.maxSize) {
        radioChannels.add(null);
        zChannelCount++;
      }
    }

    // Convert the list to CSV format
    String out = "";

    int channelID = 1;
    for (Channel? c in radioChannels) {
      if (c == null) {
        channelID++;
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
          if (txType == SqlSignalType.dcs && rxType == SqlSignalType.dcs) {
            tone = "DTCS";
            dtcsCode = c.txSqlSig!.value;
          }
          // Handle CTSCS (Continuous Tone-Coded Squelch System)
          else if (txType == SqlSignalType.ctcss && rxType == SqlSignalType.ctcss) {
            tone = "TSQL";
            cToneFreq = c.txSqlSig!.value;
          }
        }
        // Handle single-sided CTCSS
        else if (txType == SqlSignalType.ctcss) {
          tone = "Tone";
          rToneFreq = c.txSqlSig!.value;
        }
      }

      String tstep = "5";
      String skip = "";
      String power = "${c.power}W";

      // Append the formatted CSV line for this channel
      out += "$channelID,${c.name},${c.rxFreq},$duplexChar,$offset,$tone,$rToneFreq,$cToneFreq,$dtcsCode,$dtcsPolarity,$rxDtcsCode,$crossMode,${c.mode.name.toUpperCase()},$tstep,$skip,$power,${c.comment},,,,\n";
    }

    // Return in a way where the UI can handle the file download
    return [ExportableContent(name: "${super.name}-channels.csv", value: out)];
  }
}

