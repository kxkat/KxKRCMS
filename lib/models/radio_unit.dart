
import 'package:kxkrcms/builtin/radios/radio_type_map.dart';
import 'package:kxkrcms/models/channel.dart';
import 'package:kxkrcms/models/radio_type.dart';
import 'package:kxkrcms/models/zone.dart';
import 'package:kxkrcms/utility/save_load.dart';


class RadioUnit {
  RadioType type;
  String name;
  List<Zone> zones;
  String note;

  RadioUnit({required this.type, required this.name, required this.zones, required this.note});

  int get maxZones => (type.numOfChannels / Zone.maxSize).floor();

  List<Zone> validateZones() {
    List<Zone> tmpZones = [];
    for (Zone z in zones) {
      tmpZones.add(Zone(name: z.name, note: '', channels: [ for (Channel c in z.channels) ?(type.validateChannel(c)) ]));
    }
    return tmpZones;
  }

  List<ExportableContent> exportFiles() => type.exportFiles(name, validateZones());

  Map<String, dynamic> toJson() {
    return {
      'type': type.name,
      'name': name,
      'zones': zones.map((z) => z.toJson()).toList(),
      'note': note,
    };
  }

  factory RadioUnit.fromJson(Map<String, dynamic> json) {
    return RadioUnit(
      type: radioTypeMap[json['type']]!,
      name: json['name'] as String,
      zones: (json['zones'] as List).map((z) => Zone.fromJson(z)).toList(),
      note: json['note'] as String,
    );
  }
}