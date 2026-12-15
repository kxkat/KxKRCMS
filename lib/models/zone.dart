
import 'package:kxkrcms/models/global_channel_list.dart';

import 'channel.dart';

/// Zones are used to organize channels into groups
class Zone {
  /// Yes, there is a reason this is set to 24. When exported to a chirp
  /// compatable radio (no actual zones) zones will be 25 channel wide sections
  /// in the radio. The first channel in the section is the name of the zone.
  static int maxSize = 24;

  /// Name of the zone
  String name;
  /// The channels in the zone
  List<Channel> channels;

  /// Constructor
  Zone({
    required this.name,
    required this.channels,
  });

  /// Add a channel into the zone
  bool addChannel(Channel channel) {
    if (channels.length > maxSize) return false;
    if (channels.contains(channel)) return false;
    channels.add(channel);
    return true;
  }

  Map<String, dynamic> toJson() {
    return {
      'name': name,
      'channels': [ for (Channel c in channels) GlobalChannelList.get().getChannelIndex(c) ]
    };
  }

  factory Zone.fromJson(Map<String, dynamic> json) {
    return Zone(
      name: json['name'],
      channels: json['channels'],
    );
  }

  @override
  bool operator ==(Object other) {
    if (other.runtimeType != Zone) return false;
    Zone otherZone = other as Zone;
    return otherZone.name == name;
  }

  @override
  int get hashCode => (name).hashCode;
}