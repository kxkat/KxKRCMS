
import 'package:kxkrcms/builtin/radios/baofeng_uv5r.dart';
import 'package:kxkrcms/builtin/zones/test_global_zone_list.dart';
import 'package:kxkrcms/models/radio_unit.dart';

List<RadioUnit> testGlobalRadioList = [
  RadioUnit(
    type: BaofengUV5R(),
    name: 'Hostage Response Team (HRT)',
    zones: [testGlobalZoneList.first],
    note: 'Used for the tachical hostage rescue team.'
  ),
  RadioUnit(
    type: BaofengUV5R(),
    name: "Mobile Task Force (MTF)",
    zones: [testGlobalZoneList.last],
    note: "For mobile response teams, often deployed to assist other agencies."
  )
];