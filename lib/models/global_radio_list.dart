import 'package:kxkrcms/builtin/zones/test_radio_list.dart';

import '/models/zone.dart';

/// A class representing a collection of [Channel] objects.
///
/// This class provides a wrapper around a list of channels, offering
/// methods to manage the collection, such as deleting a channel.
class GlobalRadioList {

  static GlobalRadioList? _globalRadioList;

  static GlobalRadioList get() {
    // _globalRadioList ??= GlobalRadioList(radioList: []);
    _globalRadioList ??= GlobalRadioList(radioList: testGlobalRadioList);
    return _globalRadioList!;
  }

  /// The list of all channels.
  List<Radio> radioList;

  /// Creates a [GlobalRadioList] instance.
  new({required this.radioList});

  /// Removes a specific [zone] from the list.
  void delete(Radio zone) {
    radioList.remove(zone);
  }


  int getRadioIndex(Radio channel) {
    if (!radioList.contains(channel)) return -1;
    return radioList.indexOf(channel);
  }

  /// Factory constructor to create a [GlobalRadioList] from a JSON list.
  factory GlobalRadioList.fromJson(List<dynamic> json) {
    List<Radio> rl = [];
    for (Map<String, dynamic> rm in json) {
      rl.add(Radio.fromJson(rm));
    }
    return GlobalRadioList(radioList: rl);
  }

  /// Converts the list of channels into a JSON-compatible list of maps.
  List<dynamic> toJson() {
    return [ for (Radio r in radioList) r.toJson() ];
  }
}

