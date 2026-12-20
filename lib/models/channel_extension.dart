
/// The channel extensions allow for additional details for specific types of
/// channels. For example, the DMR extension adds DMR specific settings to
/// DMR channels.
abstract class ChannelExtension {
  Map<String, dynamic> toJson();
  factory ChannelExtension.fromJson(Map<String, dynamic> json) => throw Error();
}