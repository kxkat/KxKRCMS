
import 'channel_extension.dart';

/// The mode of the channel
enum ChannelMode {
  fm,
  nfm,
}

enum SqlSignalType {
  ctcss,
  dcs,
  color,
}

class SqlSignal {
  SqlSignalType type;
  String value;

  new({required this.type, required this.value});
}

/// A Channel contains all the data needed for the channel on the radio.
class Channel {
  /// The name/display name of the channel
  String name;
  /// The receive frequency for the channel
  String rxFreq;
  /// The transmit frequency for the channel
  String txFreq;
  /// The mode for the channel
  ChannelMode mode;
  /// Any squelch signal to use for recieving
  SqlSignal? rxSqlSig;
  /// The squeltch signal to transmit
  SqlSignal? txSqlSig;
  /// The power output for the channel
  double power;
  /// Whether transmit is enabled or not
  bool txEnable;
  /// Additional comments
  String comment;
  /// Extensions to be used for DMR, APRS, etc... depending on support
  List<ChannelExtension> extensions;

  /// Constructor
  new({
    required this.name,
    required this.rxFreq,
    required this.txFreq,
    required this.mode,
    required this.rxSqlSig,
    required this.txSqlSig,
    required this.power,
    required this.txEnable,
    required this.comment,
    List<ChannelExtension>? extensions,
  }) : extensions = extensions ?? [];

  /// Returns a json encodable object
  Map<String, dynamic> toJson() {
    return {
      'name': name,
      'rxFreq': rxFreq,
      'txFreq': txFreq,
      'mode': mode.name,
      'rxSqlSig': rxSqlSig,
      'txSqlSig': txSqlSig,
      'power': power,
      'txEnable': txEnable,
      'comment': comment,
      'extensions': [for (var e in extensions) e.toJson()]
    };
  }

  /// Creates a [Channel] instance from a JSON map.
  factory Channel.fromJson(Map<String, dynamic> json) {
    return Channel(
      name: json['name'],
      rxFreq: json['rxFreq'],
      txFreq: json['txFreq'],
      mode: json['mode'],
      rxSqlSig: json['rxSqlSig'],
      txSqlSig: json['txSqlSig'],
      power: json['power'],
      txEnable: json['txEnable'],
      comment: json['comment'],
    );
  }

  @override
  bool operator ==(Object other) {
    if (other.runtimeType != Channel) return false;
    Channel otherChannel = other as Channel;
    return otherChannel.name == name && otherChannel.rxFreq == rxFreq;
  }

  @override
  int get hashCode => (name + rxFreq).hashCode;

}


