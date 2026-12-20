import 'package:kxkrcms/builtin/zones/test_global_zone_list.dart';
import 'package:kxkrcms/models/global_radio_list.dart';
import 'package:kxkrcms/models/radio_unit.dart';

import '/models/zone.dart';

/// A class representing a collection of [Channel] objects.
///
/// This class provides a wrapper around a list of channels, offering
/// methods to manage the collection, such as deleting a channel.
class GlobalZoneList {

  static GlobalZoneList? _globalZoneList;

  static void set(List<Zone> zones) {
    GlobalZoneList.get().zoneList = zones;
  }

  static GlobalZoneList get() {
    // _globalZoneList ??= GlobalZoneList(zoneList: []);
    _globalZoneList ??= GlobalZoneList(zoneList: testGlobalZoneList);
    return _globalZoneList!;
  }

  /// The list of all channels.
  List<Zone> zoneList;

  /// Creates a [GlobalZoneList] instance.
  new({required this.zoneList});

  bool addZone(Zone zone) {
    if (containsZoneName(zone.name)) return false;
    zoneList.add(zone);
    return true;
  }
  /// Removes a specific [zone] from the list.
  void delete(Zone zone) {
    zoneList.remove(zone);
    for (RadioUnit r in GlobalRadioList.get().radioList) {
      while (r.zones.contains(zone)) {
        r.zones.remove(zone);
      }
    }
  }


  int getZoneIndex(Zone channel) {
    if (!zoneList.contains(channel)) return -1;
    return zoneList.indexOf(channel);
  }

  bool containsZoneName(String name) {
    for (Zone r in zoneList) {
      if (r.name == name) return true;
    }
    return false;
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

