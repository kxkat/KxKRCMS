import 'package:kxkrcms/builtin/channels/test_global_channel_list.dart';
import 'package:kxkrcms/models/global_zone_list.dart';
import 'package:kxkrcms/models/zone.dart';

import 'channel.dart';

/// A class representing a collection of [Channel] objects.
///
/// This class provides a wrapper around a list of channels, offering
/// methods to manage the collection, such as deleting a channel.
class GlobalChannelList {

  static GlobalChannelList? _globalChannelList;

  static void set(List<Channel> channels) {
    GlobalChannelList.get().channelList = channels;
  }

  static GlobalChannelList get() {
    // _globalChannelList ??= GlobalChannelList(channelList: []);
    _globalChannelList ??= GlobalChannelList(channelList: testGlobalChannelList);
    return _globalChannelList!;
  }

  /// The list of all channels.
  List<Channel> channelList;

  /// Creates a [GlobalChannelList] instance.
  new({required this.channelList});

  bool addChannel(Channel channel) {
    if (getChannelByName(channel.name) != null) return false;
    channelList.add(channel);
    return true;
  }

  /// Removes a specific [channel] from the list.
  void delete(Channel channel) {
    channelList.remove(channel);
    for (Zone z in GlobalZoneList.get().zoneList) {
      while (z.channels.contains(channel)) {
        z.channels.remove(channel);
      }
    }
  }

  int getChannelIndex(Channel channel) {
    if (!channelList.contains(channel)) return -1;
    return channelList.indexOf(channel);
  }

  Channel? getChannelByName(String name) {
    for (Channel c in channelList) {
      if (c.name == name) return c;
    }
    return null;
  }

  /// Factory constructor to create a [GlobalChannelList] from a JSON list.
  factory GlobalChannelList.fromJson(List<dynamic> json) {
    List<Channel> cl = [];
    for (Map<String, dynamic> cm in json) {
      cl.add(Channel.fromJson(cm));
    }
    return GlobalChannelList(channelList: cl);
  }

  /// Converts the list of channels into a JSON-compatible list of maps.
  List<dynamic> toJson() {
    return [ for (Channel c in channelList) c.toJson() ];
  }
}

