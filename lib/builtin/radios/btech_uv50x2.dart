import '/builtin/radios/chirp_export_interface.dart';
import '/models/channel.dart';
import '../../models/radio_type.dart';

/// Represents the Baofeng UV5R radio model and its configuration.
///
/// This class implements the [ChirpExportInterface] to define specific
/// hardware characteristics like frequency ranges, power levels, and channel mapping.
class BTechUV50X2 extends ChirpExportInterface {
  BTechUV50X2() : super(
    name: "BTECHUV50X2",
    numOfChannels: 200,
    channelStartsAtZero: true,
    frequencies: [
      RadioTypeFreqs(low: "136.00000", high: "174.00000", modes: [ChannelMode.NFM, ChannelMode.FM]),
      RadioTypeFreqs(low: "400.00000", high: "520.00000", modes: [ChannelMode.NFM, ChannelMode.FM])
    ],
    powerLevels: [
      RadioTemplatePowerLevel(name: "Low", power: 10.0),
      RadioTemplatePowerLevel(name: "High", power: 50.0),
    ],
    usePowerLevelName: true,
  );
}


