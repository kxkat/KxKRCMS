
import 'package:kxkrcms/builtin/radios/baofeng_uv5r.dart';
import 'package:kxkrcms/builtin/radios/baofeng_uv5r_mini.dart';
import 'package:kxkrcms/builtin/radios/btech_uv50x2.dart';
import 'package:kxkrcms/builtin/zones/test_global_zone_list.dart';
import 'package:kxkrcms/models/radio_unit.dart';

List<RadioUnit> testGlobalRadioList = [
  RadioUnit(
    type: BaofengUV5R(),
    name: 'HRT (Hostage Rescue Team)',
    zones: [testGlobalZoneList.first],
    note: 'Hostage Rescue Team - rescue the hostage.'
  ),
  RadioUnit(
    type: BaofengUV5RMini(),
    name: "MTF (Mobile Task Force)",
    zones: [testGlobalZoneList.last, testGlobalZoneList.first, testGlobalZoneList.first],
    note: "Mobile Task Force - response to assist other agencies."
  ),
  RadioUnit(
    type: BTechUV50X2(),
    name: "MTF (Mobile Task Force)",
    zones: [testGlobalZoneList.last, testGlobalZoneList.first, testGlobalZoneList.first],
    note: "Mobile Task Force - response to assist other agencies."
  )
];