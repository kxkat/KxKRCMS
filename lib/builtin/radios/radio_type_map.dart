
import 'package:kxkrcms/builtin/radios/baofeng_uv5r.dart';
import 'package:kxkrcms/builtin/radios/baofeng_uv5r_mini.dart';
import 'package:kxkrcms/builtin/radios/btech_uv50x2.dart';
import 'package:kxkrcms/models/radio_type.dart';

Map<String, RadioType> radioTypeMap = {
  "BAOFENGUV5R": BaofengUV5R(),
  "BAOFENGUV5RMINI": BaofengUV5RMini(),
  "BTECHUV50X2": BTechUV50X2(),
};