
import 'package:kxkrcms/builtin/radios/baofeng_uv5r.dart';
import 'package:kxkrcms/builtin/radios/baofeng_uv5r_mini.dart';
import 'package:kxkrcms/models/radio_type.dart';

Map<String, RadioType> radioTypeMap = {
  "BAOFENGUV5R": BaofengUV5R(),
  "BAOFENGUV5RMINI": BaofengUV5RMini(),
};