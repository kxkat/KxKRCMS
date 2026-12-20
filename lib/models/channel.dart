import 'channel_extension.dart';

/// The mode of the channel.
enum ChannelMode {
  /// Frequency Modulation.
  // ignore: constant_identifier_names
  FM,
  /// Narrowband Frequency Modulation.
  // ignore: constant_identifier_names
  NFM,
  /// Amplitude Modulation
  // ignore: constant_identifier_names
  AM,
  /// Upper Side Band
  // ignore: constant_identifier_names
  USB,
  /// Lower Side Band
  // ignore: constant_identifier_names
  LSB,
}

/// The type of Squelch signal.
enum SqlSignalType {
  /// Continuous Tone-Coded Squelch System.
  // ignore: constant_identifier_names
  CTCSS,
  /// Digital Coded Squelch.
  // ignore: constant_identifier_names
  DCS,
  /// Color code.
  // ignore: constant_identifier_names
  COLOR,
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
  String _name;
  String get name => _name;
  set name(String name) => _name = validateName(name) ?? _name;
  /// The receive frequency for the channel.
  String _rxFreq;
  String get rxFreq => _rxFreq;
  set rxFreq(String freq) => _rxFreq = validateFreq(freq);
  /// The transmit frequency for the channel.
  String _txFreq;
  String get txFreq => _txFreq;
  set txFreq(String freq) => _txFreq = validateFreq(freq);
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

  static String? validateName(String name) {
    String processed = name.toUpperCase().replaceAll(RegExp(r'[^A-Z0-9\- ]'), '');
    if (processed.length > 7) {
      processed = processed.substring(0, 7);
    }
    if (processed.isNotEmpty) return processed;
    return null;
  }

  static String validateFreq(String freq) {
    double? value = double.tryParse(freq);
    if (value == null || value < 0) {
      return "0.00000";
    }
    return value.toStringAsFixed(5);
  }

  static double validatePower(String power) {
    power = power.toUpperCase().replaceAll('w', '');
    double? value = double.tryParse(power);
    if (value == null || value < 0) {
      return 0.0;
    }
    return double.parse(value.toStringAsFixed(1));
  }

  /// Constructor for a [Channel].
  Channel({
    required String name,
    required String rxFreq,
    required String txFreq,
    required this.mode,
    required this.rxSqlSig,
    required this.txSqlSig,
    required this.power,
    required this.txEnable,
    required this.note,
    List<ChannelExtension>? extensions,
  }) :
    extensions = extensions ?? [],
    _name = validateName(name)??'',
    _rxFreq = validateFreq(rxFreq),
    _txFreq = validateFreq(txFreq)
  {
    _rxFreq = validateFreq(_rxFreq);
  }

  /// Returns a JSON-encodable map of the channel data.
  Map<String, dynamic> toJson() {
    return {
      'name': _name,
      'rxFreq': _rxFreq,
      'txFreq': _txFreq,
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
      extensions: [ for (var e in json['extensions']) ChannelExtension.fromJson(e) ],
    );
  }

  Channel clone() {
    return Channel(
      name: _name,
      rxFreq: _rxFreq,
      txFreq: _txFreq,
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
    return otherChannel._name == _name && otherChannel._rxFreq == _rxFreq;
  }

  /// Returns the hash code for the channel.
  @override
  int get hashCode => (_name + _rxFreq).hashCode;

}

