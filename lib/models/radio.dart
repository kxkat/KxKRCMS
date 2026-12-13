import 'zone.dart';
import 'radio_template.dart';

class Radio {
  /// The template/model specific settings for the radio
  RadioTemplate template;
  /// The zones in the radio
  List<Zone> zones;

  /// Constructor
  new({
    required this.template,
    required this.zones
  });
}