
import 'dart:typed_data';
import 'package:file_picker/file_picker.dart';
import 'package:kxkrcms/models/channel.dart';
import 'package:kxkrcms/models/global_channel_list.dart';
import 'package:kxkrcms/models/global_radio_list.dart';
import 'package:kxkrcms/models/global_zone_list.dart';
import 'package:kxkrcms/models/radio_unit.dart';
import 'package:kxkrcms/models/zone.dart';
import 'package:web/web.dart' as web;
import 'dart:convert';

class ExportableContent {
  String name;
  String value;

  new({required this.name, required this.value});
}

Future<String?> readFile() async {
  FilePickerResult? result = await FilePicker.platform.pickFiles(
    type: FileType.custom,
    allowedExtensions: ['json'],
  );

  String fileString;

  if (result != null) {
    Uint8List fileBytes = result.files.first.bytes!;
    fileString = String.fromCharCodes(fileBytes);
    return fileString;
  } else { return null; }
}

Future<void> saveFile(String content, String name) async {
  // Create a base64-encoded data URL
  final bytes = utf8.encode(content);
  final base64String = base64Encode(bytes);
  final uri = 'data:text/csv;base64,$base64String';

  // Create a download link and trigger it
  web.HTMLAnchorElement()
    ..href = uri
    ..download = name
    ..click();
}

Future<bool> saveToFile() async {
  int version = 1;
  List<dynamic> channelsJson =
    [ for (Channel c in GlobalChannelList.get().channelList) c.toJson() ];
  List<dynamic> zoneList =
    [ for (Zone z in GlobalZoneList.get().zoneList) z.toJson() ];
  List<dynamic> radioList =
    [ for (RadioUnit r in GlobalRadioList.get().radioList) r.toJson() ];
  
  Map<String, dynamic> json = {
    'version': version,
    'channels': channelsJson,
    'zones': zoneList,
    'radios': radioList,
  };
  
  saveFile(jsonEncode(json), 'kxkrcms.json');
  return true;
}

Future<bool> loadFromFile() async {
  String? loadedFile = await readFile();
  if (loadedFile == null) false;

  Map<String, dynamic> jsonObject = jsonDecode(loadedFile!);

  // ignore: unused_local_variable
  int verison = jsonObject['version'];
  List<dynamic> globalChannelsJson = jsonObject['channels'];
  List<dynamic> globalZonesJson = jsonObject['zones'];
  List<dynamic> globalRadiosJson = jsonObject['radios'];
  
  List<Channel> globalChannels =
    [ for (var c in globalChannelsJson) Channel.fromJson(c) ];
  GlobalChannelList.set(globalChannels);

  List<Zone> globalZones =
    [ for (var z in globalZonesJson) Zone.fromJson(z) ];
  GlobalZoneList.set(globalZones);

  List<RadioUnit> globalRadios =
    [ for (var r in globalRadiosJson) RadioUnit.fromJson(r) ];
  GlobalRadioList.set(globalRadios);

  return true;
}
