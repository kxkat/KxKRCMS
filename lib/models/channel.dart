import 'channel_extension.dart';

/// The mode of the channel.
enum ChannelMode {
  /// Frequency Modulation.
  fm,
  /// Narrowband Frequency Modulation.
  nfm,
  /// Amplitude Modulation
  am,
  /// Upper Side Band
  usb,
  /// Lower Side Band
  lsb,
}

/// The type of Squelch signal.
enum SqlSignalType {
  /// Continuous Tone-Coded Squelch System.
  ctcss,
  /// Digital Coded Squelch.
  dcs,
  /// Color code.
  color,
}

/// Represents a Squelch signal.
class SqlSignal {
  /// The type of squelch signal.
  SqlSignalType type;
  /// The value of the squelch signal.
  String value;

  SqlSignal({required this.type, required this.value});

  Map<String, String> toJson() {
    return {
      'type': type.name,
      'value': value,
    };
  }

  factory SqlSignal.fromJson(Map<String, dynamic> json) {
    return SqlSignal(
      type: SqlSignalType.values.asNameMap()[json['type']]!,
      value: json['value']
    );
  }

  SqlSignal clone() {
    return SqlSignal(type: type, value: value);
  }
}

/// A [Channel] contains all the data needed for the channel on the radio.
class Channel {
  /// The name/display name of the channel.
  String name;
  /// The receive frequency for the channel.
  String rxFreq;
  /// The transmit frequency for the channel.
  String txFreq;
  /// The mode for the channel.
  ChannelMode mode;
  /// Any squelch signal to use for receiving.
  SqlSignal? rxSqlSig;
  /// The squelch signal to transmit.
  SqlSignal? txSqlSig;
  /// The power output for the channel.
  double power;
  /// Whether transmit is enabled or not.
  bool txEnable;
  /// Additional comments.
  String note;
  /// Extensions to be used for DMR, APRS, etc... depending on support.
  List<ChannelExtension> extensions;

  /// Constructor for a [Channel].
  Channel({
    required this.name,
    required this.rxFreq,
    required this.txFreq,
    required this.mode,
    required this.rxSqlSig,
    required this.txSqlSig,
    required this.power,
    required this.txEnable,
    required this.note,
    List<ChannelExtension>? extensions,
  }) : extensions = extensions ?? [] {
    if (name.length > 7) name = name.substring(0, 8);
  }

  /// Returns a JSON-encodable map of the channel data.
  Map<String, dynamic> toJson() {
    return {
      'name': name,
      'rxFreq': rxFreq,
      'txFreq': txFreq,
      'mode': mode.name,
      'rxSqlSig': rxSqlSig?.toJson(),
      'txSqlSig': txSqlSig?.toJson(),
      'power': power,
      'txEnable': txEnable,
      'note': note,
      'extensions': [for (var e in extensions) e.toJson()]
    };
  }

  /// Creates a [Channel] instance from a JSON map.
  factory Channel.fromJson(Map<String, dynamic> json) {
    return Channel(
      name: json['name'],
      rxFreq: json['rxFreq'],
      txFreq: json['txFreq'],
      mode: ChannelMode.values.asNameMap()[json['mode']]!,
      rxSqlSig: json['rxSqlSig'] == null? null : SqlSignal.fromJson(json['rxSqlSig']),
      txSqlSig: json['txSqlSig'] == null? null : SqlSignal.fromJson(json['txSqlSig']),
      power: json['power'],
      txEnable: json['txEnable'],
      note: json['note'],
    );
  }

  Channel clone() {
    return Channel(
      name: name,
      rxFreq: rxFreq,
      txFreq: txFreq,
      mode: mode,
      rxSqlSig: rxSqlSig?.clone(),
      txSqlSig: txSqlSig?.clone(),
      power: power,
      txEnable: txEnable,
      note: note);
  }

  /// Checks if this channel is equal to another channel based on name and RX frequency.
  @override
  bool operator ==(Object other) {
    if (other.runtimeType != Channel) return false;
    Channel otherChannel = other as Channel;
    return otherChannel.name == name && otherChannel.rxFreq == rxFreq;
  }

  /// Returns the hash code for the channel.
  @override
  int get hashCode => (name + rxFreq).hashCode;

}

