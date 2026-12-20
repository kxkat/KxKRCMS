import 'package:kxkrcms/builtin/radios/test_global_radio_list.dart';
import 'package:kxkrcms/models/radio_unit.dart';

/// A class representing a collection of [Channel] objects.
///
/// This class provides a wrapper around a list of channels, offering
/// methods to manage the collection, such as deleting a channel.
class GlobalRadioList {

  static GlobalRadioList? _globalRadioList;

  static void set(List<RadioUnit> radios) {
    GlobalRadioList.get().radioList = radios;
  }

  static GlobalRadioList get() {
    _globalRadioList ??= GlobalRadioList(radioList: []);
    // _globalRadioList ??= GlobalRadioList(radioList: testGlobalRadioList);
    return _globalRadioList!;
  }

  /// The list of all channels.
  List<RadioUnit> radioList;

  /// Creates a [GlobalRadioList] instance.
  new({required this.radioList});

  bool addRadio(RadioUnit radio) {
    if (containsRadioName(radio.name)) return false;
    radioList.add(radio);
    return true;
  }

  /// Removes a specific [zone] from the list.
  void delete(RadioUnit zone) {
    radioList.remove(zone);
  }


  int getRadioIndex(RadioUnit channel) {
    if (!radioList.contains(channel)) return -1;
    return radioList.indexOf(channel);
  }

  bool containsRadioName(String name) {
    for (RadioUnit r in radioList) {
      if (r.name == name) return true;
    }
    return false;
  }

  /// Factory constructor to create a [GlobalRadioList] from a JSON list.
  factory GlobalRadioList.fromJson(List<dynamic> json) {
    List<RadioUnit> rl = [];
    for (Map<String, dynamic> rm in json) {
      rl.add(RadioUnit.fromJson(rm));
    }
    return GlobalRadioList(radioList: rl);
  }

  /// Converts the list of channels into a JSON-compatible list of maps.
  List<dynamic> toJson() {
    return [ for (RadioUnit r in radioList) r.toJson() ];
  }
}

