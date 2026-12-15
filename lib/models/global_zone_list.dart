import '/models/zone.dart';

/// A class representing a collection of [Channel] objects.
///
/// This class provides a wrapper around a list of channels, offering
/// methods to manage the collection, such as deleting a channel.
class GlobalZoneList {

  static GlobalZoneList? _globalZoneList;

  static GlobalZoneList get() {
    _globalZoneList ??= GlobalZoneList(zoneList: []);
    return _globalZoneList!;
  }

  /// The list of all channels.
  List<Zone> zoneList;

  /// Creates a [GlobalZoneList] instance.
  new({required this.zoneList});

  /// Removes a specific [zone] from the list.
  void delete(Zone zone) {
    zoneList.remove(zone);
  }

  /// Factory constructor to create a [GlobalZoneList] from a JSON list.
  factory GlobalZoneList.fromJson(List<dynamic> json) {
    List<Zone> zl = [];
    for (Map<String, dynamic> zm in json) {
      zl.add(Zone.fromJson(zm));
    }
    return GlobalZoneList(zoneList: zl);
  }

  /// Converts the list of channels into a JSON-compatible list of maps.
  List<dynamic> toJson() {
    return [ for (Zone z in zoneList) z.toJson() ];
  }
}

