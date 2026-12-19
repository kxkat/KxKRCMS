
import 'package:kxkrcms/builtin/channels/test_global_channel_list.dart';
import 'package:kxkrcms/models/zone.dart';

List<Zone> testGlobalZoneList = [
  Zone(
    name: "Zone1",
    channels: [
      testGlobalChannelList[0],
      testGlobalChannelList[1],
      testGlobalChannelList[2],
    ],
    note: "Test zone"
  ),
  Zone(
    name: "Zone2",
    channels: [
      testGlobalChannelList[1],
      testGlobalChannelList[3],
    ],
    note: "A second test zone?"
  )
];