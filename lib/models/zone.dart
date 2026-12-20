import 'package:kxkrcms/models/global_channel_list.dart';

import 'channel.dart';

/// [Zone] is used to organize [Channel]s into groups.
class Zone {
  /// The maximum number of channels allowed in a zone.
  /// Yes, there is a reason this is set to 24. When exported to a chirp
  /// compatible radio (no actual zones) zones will be 25 channel wide sections
  /// in the radio. The first channel in the section is the name of the zone.
  static int maxSize = 25;
  static int numChannels = 24;

  /// Name of the zone.
  String name;
  /// The list of channels in the zone.
  List<Channel> channels;
  /// Description for the zone
  String note;

  /// Constructor for a [Zone].
  Zone({
    required this.name,
    required this.channels,
    required this.note,
  });

  /// Adds a [Channel] into the zone.
  ///
  /// Returns `true` if the channel was added successfully, `false` if
  /// the zone is full or the channel already exists.
  bool addChannel(Channel channel) {
    if (channels.length > (maxSize -1)) return false;
    if (channels.contains(channel)) return false;
    channels.add(channel);
    return true;
  }

  /// Returns a JSON-encodable map of the zone data.
  Map<String, dynamic> toJson() {
    return {
      'name': name,
      'channels': [ for (Channel c in channels) GlobalChannelList.get().getChannelIndex(c) ],
      'note': note
    };
  }

  /// Creates a [Zone] instance from a JSON map.
  factory Zone.fromJson(Map<String, dynamic> json) {
    return Zone(
      name: json['name'],
      channels: [ for (int c in json['channels']) GlobalChannelList.get().channelList[c] ],
      note: json['note']
    );
  }

  /// Checks if this zone is equal to another zone based on the name.
  @override
  bool operator ==(Object other) {
    if (other.runtimeType != Zone) return false;
    Zone otherZone = other as Zone;
    return otherZone.name == name;
  }

  /// Returns the hash code for the zone based on its name.
  @override
  int get hashCode => (name).hashCode;
}